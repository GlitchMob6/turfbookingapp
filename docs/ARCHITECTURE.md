# Bookyourplace (BYT) — Marketplace & Flutter Architecture Specification

> **Product:** **Bookyourplace (BYT)** — Multi-vendor sports-facility booking marketplace  
> **Backend:** Existing **Next.js 16** App Router + Drizzle ORM + PostgreSQL (`btree_gist`) / PGlite + Upstash Redis + Cloudflare OpenNext (`d:\turfbooking`)  
> **Mobile Client:** Flutter Android (`minSdk 24`, `targetSdk 36`, `compileSdk 36`), iOS-portable Dart codebase (`d:\turfbookingapp`)  
> **MVP Sport:** Cricket (extensible to additional sports)

---

## 1. System Topology

```mermaid
flowchart TB
    subgraph Clients["Clients"]
        MOB["Flutter Android App\n(Customer + Venue Staff)"]
        WEB["Next.js Web Portals\n(Guest, Customer, Owner, Manager, Super Admin)"]
    end

    subgraph Backend["Existing Next.js 16 Backend (d:/turfbooking) — Cloudflare OpenNext"]
        API["REST API + RBAC / Tenant Guards"]
        CRON["Cloudflare Cron (* * * * *)\nExpiry, Reminders, Auto-Cancel, Refund Retries"]
        CACHE["Upstash Redis\n(Fixed-Window Rate Limit + Short-TTL Cache)"]
        DB[("PostgreSQL + btree_gist\n(PGlite in local dev)")]
    end

    subgraph External["External Services"]
        CF["Cashfree PG\n(Sessions + Signed Webhooks + Refunds)"]
        SMS["SMS OTP Adapter\n(mock / MSG91 / Twilio)"]
        FCM["Firebase Cloud Messaging\n(HTTP v1)"]
        CRASH["Firebase Crashlytics"]
    end

    MOB -->|HTTPS JSON + Bearer JWT| API
    WEB -->|HTTPS JSON + HttpOnly Cookie| API
    API --> CACHE
    API --> DB
    CRON --> API
    MOB -->|payment_session_id| CF
    CF -->|HMAC Webhook| API
    API --> CF
    API --> SMS
    API --> FCM
    FCM --> MOB
    MOB -.non-PII crashes.-> CRASH
```

---

## 2. Multi-Vendor Marketplace Domain Model

### Hierarchy & Package Expansion
```mermaid
erDiagram
    OWNERS ||--o{ VENUES : owns
    VENUES ||--o{ RESOURCES : contains
    VENUES ||--o{ PACKAGES : offers
    SPORTS ||--o{ RESOURCES : supports
    PACKAGES ||--o{ PACKAGE_RESOURCES : maps
    RESOURCES ||--o{ PACKAGE_RESOURCES : included_in
    VENUES ||--o{ VENUE_SCHEDULES : defines
    VENUES ||--o{ PRICING_RULES : prices
    PRICING_RULES ||--o{ PRICING_HISTORY : audits
    VENUES ||--o{ ROLE_ASSIGNMENTS : scopes
    BOOKINGS ||--o{ RESOURCE_ALLOCATIONS : locks
    RESOURCES ||--o{ RESOURCE_ALLOCATIONS : reserved_by
    BOOKINGS ||--o| RECEIPTS : generates
    BOOKINGS ||--o{ DISPUTES : flags
    BOOKINGS ||--o| REVIEWS : unlocks
    OWNERS ||--o{ COMMISSION_LEDGER : owes
```

**Why physical `resource_allocations` is non-negotiable:**
- A venue might offer `Ground 1`, `Ground 2`, `Half A + Half B`, or `Whole Venue` as separate **packages**.
- When a customer submits a request for ANY package, the backend expands `package_resources` into individual `resource_id` rows inside **`resource_allocations`**, all sharing the same `booking_id`, inside one DB transaction.
- PostgreSQL `btree_gist` constraint `EXCLUDE USING gist (resource_id WITH =, tstzrange(start_at, end_at, '[)') WITH &&) WHERE (is_active = true)` guarantees **mathematically zero overlaps** across packages, owners, web, mobile, and staff bookings.

---

## 3. Booking Lifecycle State Machine (Mandatory Manual Approval)

```mermaid
stateDiagram-v2
    [*] --> PENDING_PAYMENT: Fee required or chosen
    [*] --> PENDING_APPROVAL: Free reservation (resources held)
    PENDING_PAYMENT --> PENDING_APPROVAL: Cashfree webhook CAPTURED (NEVER APPROVED!)
    PENDING_PAYMENT --> PAYMENT_FAILED: Payment failed / checkout TTL expired
    PENDING_APPROVAL --> APPROVED: Owner / Manager manually approves
    PENDING_APPROVAL --> REJECTED: Owner / Manager rejects (100% refund)
    PENDING_APPROVAL --> APPROVAL_EXPIRED: 15m deadline missed (100% refund)
    PENDING_APPROVAL --> CANCELLED_BY_CUSTOMER: Customer cancels (100% refund)
    APPROVED --> ATTENDANCE_CONFIRMED: Customer confirms (30m/10m reminder)
    APPROVED --> AUTO_CANCELLED_NO_CONFIRM: No response at 5m before start
    APPROVED --> CANCELLED_BY_CUSTOMER: Customer cancels (100% / 50% / 0%)
    APPROVED --> CANCELLED_BY_VENUE: Venue cancels (100% refund)
    APPROVED --> CHECKED_IN: Staff checks in (QR / manual)
    APPROVED --> NO_SHOW: Past late-arrival grace
    ATTENDANCE_CONFIRMED --> CHECKED_IN: Staff checks in
    ATTENDANCE_CONFIRMED --> CANCELLED_BY_CUSTOMER: Customer cancels (schedule)
    ATTENDANCE_CONFIRMED --> CANCELLED_BY_VENUE: Venue cancels (100% refund)
    ATTENDANCE_CONFIRMED --> NO_SHOW: Past late-arrival grace
    CHECKED_IN --> COMPLETED: Staff records actual collected + receipt
```

**Invariants:**
1. **`PENDING_PAYMENT` → `PENDING_APPROVAL`**, **never** straight to `APPROVED`.
2. Bookings made within **60 minutes** of start skip the `30m`/`10m`/`5m` attendance reminder sequence, **never** skipping `PENDING_APPROVAL`.
3. A **delayed Cashfree webhook** arriving when status is `PAYMENT_FAILED`, `APPROVAL_EXPIRED`, `REJECTED`, or `CANCELLED_BY_CUSTOMER` **never** re-opens or confirms the booking — it records `REFUND_PENDING` and initiates a **100% refund**.
4. **Assumption to validate:** `ATTENDANCE_CONFIRMED` keeps an approved booking active; it does not charge remaining postpaid balance or require a second approval.
5. **Financial orthogonality:** `reservation_fee_status`, `collection_status`, and `dispute_status` are tracked as separate state dimensions alongside `booking.status`.

---

## 4. Multi-Tenant Authorization & Data Boundaries

| Boundary | Enforcement Mechanism (Server-Side Always) |
|---|---|
| Customer → own data | All `/api/bookings*`, `/api/receipts*`, `/api/disputes*`, `/api/reviews*` filter by `customer_id = auth.subjectId`. |
| Owner → own venues | Every owner query joins/checks `venue.ownerId = auth.subjectId`. Zero cross-owner visibility. |
| Manager → assigned venues + permissions | Checks `role_assignments(userId, venueId, role='MANAGER', active=true)` AND explicit permission key (`bookings.approve`, `pricing.manage`, `schedules.manage`, `staff.manage`, `finance.view`, `collections.record`). |
| Staff → assigned venue(s) + permissions | Checks `role_assignments(userId, venueId, role='STAFF', active=true)` AND per-staff permission key (`checkin.qr`, `bookings.view`, `bookings.manage`, `collections.record`, `noshow.mark`, `offline.create`). |
| Super Admin → platform-wide | Web-only cookie session + `SUPER_ADMIN` role guard. Blocked on mobile login (`403 MOBILE_ROLE_NOT_ALLOWED`). |

**Platform-level limits** (`platform_policies`) cap what Owners can configure (min/max advance window, slot step, duration bounds, reservation-fee min/max, cancellation floor, enabled discovery filters, approval deadline default `15m`, attendance reminder timings `30m`/`10m`/`5m`, default commission `2%`, cancelled commission `0%`).

---

## 5. Timezone & Financial Ledger Architecture

### Venue Timezone Strategy
- Every `venues` row stores an IANA timezone (`timezone`, defaulting to `Asia/Kolkata` for Indian venues).
- All database event instants (`start_at`, `end_at`, `approval_deadline_at`, `created_at`) are UTC `timestamptz`.
- Operating hours, cross-midnight rollovers, advance-booking windows, cancellation refund cutoffs, and attendance reminder schedules are evaluated strictly in the **booking venue's `timezone`**.
- Mobile displays slot times clearly in **venue local time** (annotating timezone abbreviation if device timezone differs).

### Postpaid Financial & Commission Ledger
Every financial event appends an immutable row to `financial_ledger` / `commission_ledger` (never silently mutating historical totals):
- `booking_total_paise` — authoritative server-computed quote at request time.
- `reservation_fee_paise` — advance fee paid via Cashfree (if any).
- `remaining_due_paise = booking_total_paise - reservation_fee_paise`.
- `actual_collected_paise` — entered by authorized staff at completion.
- `variance_paise = actual_collected_paise - remaining_due_paise` (if `≠ 0`, **`variance_reason` is mandatory**).
- `commission_rate_bps` (default `200` bps = `2%`; default `0` on cancelled).
- `commission_accrued_paise = round(actual_collected_paise * commission_rate_bps / 10000)`. *(No automatic deduction from customer payments — tracked as owner's running commission balance settled periodically.)*
- `refund_paise`, `dispute_adjustment_paise`, `settlement_paise`.

> **Open Architectural Verification:** Exact Cashfree merchant/settlement routing per approved venue payment arrangement (direct venue account vs platform collection vs marketplace split) must be verified with Cashfree, legal, and accounting before implementing live settlement flows. Do **not** assume escrow or platform custody.

---

## 6. Flutter Android App Architecture (`d:\turfbookingapp`)

### Tech Stack
- **Architecture:** Feature-first Clean Architecture (`presentation/` → `application/` → `domain/` ← `data/`).
- **State & DI:** `flutter_riverpod` (`AsyncNotifier` / `Notifier`).
- **Routing:** `go_router` with role guards & allowlisted deep links.
- **Networking:** `dio` + single-flight `AuthInterceptor` (`QueuedInterceptor` / `Completer` lock).
- **Models:** `freezed` + `json_serializable` (`build_runner`).
- **Secure Storage:** `flutter_secure_storage` (Android Keystore-backed) for JWT access & refresh tokens + encrypted-at-rest small offline pass cache.
- **Prefs:** `shared_preferences` (non-sensitive only: theme mode, manual city fallback, prompt flags).
- **SDKs & Native:** `flutter_cashfree_pg_sdk`, `qr_flutter`, `mobile_scanner`, `firebase_core`, `firebase_messaging`, `flutter_local_notifications`, `firebase_crashlytics`, `geolocator` (optional permission!), `url_launcher`, `share_plus`, `connectivity_plus`, `uuid`, `intl`.
- **Testing:** `flutter_test`, `mocktail`, `integration_test`.

### Folder Structure
```text
d:\turfbookingapp\
├── AGENTS.md
├── implementation_plan.md
├── docs\                       # Canonical specs
├── env\                        # dev.example.json, staging.example.json, prod.example.json
├── assets\                     # Bundled Manrope & Inter fonts, icons, imagery
├── android\app\
│   ├── build.gradle.kts        # productFlavors: dev, staging, prod
│   ├── proguard-rules.pro      # R8 keep rules
│   └── src\{main,dev,staging,prod}\res\xml\network_security_config.xml
└── lib\
    ├── main.dart / app.dart / bootstrap.dart
    ├── core\
    │   ├── config\             # AppEnv, EnvConfig (dart-define)
    │   ├── constants\          # AppStrings (i18n-ready), ApiPaths
    │   ├── errors\             # ApiException sealed class, error mapper
    │   ├── logging\            # AppLogger (redacted, silent in release)
    │   ├── network\            # Dio factory, AuthInterceptor, Retry, Connectivity
    │   ├── router\             # GoRouter, role guards, deep-link allowlist
    │   ├── storage\            # TokenVault, OfflinePassCache, AppPrefs
    │   ├── theme\              # Navy + Electric Lime tokens, Light/Dark themes
    │   ├── time\               # VenueTimezone helper (defaults Asia/Kolkata)
    │   ├── utils\              # MoneyFormatter, PhoneValidator, QrPayloadParser
    │   └── widgets\            # Shared cards, status pills, shimmer, banners
    └── features\
        ├── config\             # GET /api/config + enabled discovery filters
        ├── auth\               # OTP login, username, Staff login, refresh, delete account
        ├── discovery\          # GPS/manual city, search, map view, filters, highest-rated list
        ├── venue_detail\       # Venue profile, packages/resources, schedule, reviews
        ├── availability\       # Date strip, package selector, slot timeline, 15s polling, quote
        ├── booking\            # Request submission, Cashfree fee, mock dev mode, approval timer, 409 UX
        ├── my_bookings\        # Tabs, attendance confirm, QR pass (offline + share), cancel/refund
        ├── receipts\           # Digital receipt, "Everything correct", "Report a problem" dispute
        ├── reviews\            # Verified review submission (completed + paid only)
        ├── notifications\      # FCM sync, foreground channel, deep-link router
        ├── profile\            # Account, venue Maps/call, theme toggle, legal, logout, delete
        └── staff\              # Assigned venue switcher, QR scanner, ops list, completion & collection entry
```

### Flavors
| Flavor | `applicationId` *(placeholder)* | Cleartext | Crashlytics | Mock Payment |
|---|---|---|---|---|
| `dev` | `com.bookyourplace.byt.dev` | `10.0.2.2` / `localhost` / `127.0.0.1` only | Disabled | Allowed iff server `cashfreeMockMode == true` |
| `staging` | `com.bookyourplace.byt.staging` | **No (HTTPS only)** | Enabled | Disabled |
| `prod` | `com.bookyourplace.byt` | **No (HTTPS only)** | Enabled | **Hard-disabled** |

---

## 7. Authentication & Single-Flight Refresh Flow

- **Access Token (JWT):** `15 minutes`, sent in `Authorization: Bearer <token>`.
- **Refresh Token (Rotating opaque token, hashed in `sessions`):**
  - `CUSTOMER`: **`90 days`** (sliding rotation).
  - `STAFF`: **`12 hours`** (shift-based rotation).
- **Web clients:** Continue using HttpOnly cookies untouched.
- **Mobile clients:** Single-flight `AuthInterceptor` ensures concurrent `401` responses trigger **exactly one** `POST /api/auth/refresh`. Success rotates **both** tokens atomically in `flutter_secure_storage`; reuse of an old token revokes the entire session family (`401 REFRESH_REUSED`), wiping vault, pass cache, and FCM token.
- **Role gate:** `OWNER`, `MANAGER`, and `SUPER_ADMIN` receive `403 MOBILE_ROLE_NOT_ALLOWED` on mobile login and are directed to the Web Portal.

---

## 8. Flutter Navigation Map (`go_router`)

| Route | Allowed Role | Screen |
|---|---|---|
| `/` | Guest, `CUSTOMER` | Discovery Home (GPS/manual city, search, map toggle, filters, highest-rated) |
| `/venues/:slugOrId` | Guest, `CUSTOMER` | Venue Detail, Packages/Resources, Policies, Verified Reviews |
| `/venues/:slugOrId/book` | Guest (browse), `CUSTOMER` | Date strip, package/resource picker, slot timeline, 15s polling, quote bar |
| `/venues/:slugOrId/request` | `CUSTOMER` | Booking Request summary, optional/mandatory reservation fee choice, Cashfree / Free submit |
| `/bookings` | `CUSTOMER` | My Bookings (Pending Approval, Upcoming, Past, Cancelled/Rejected/Expired) |
| `/bookings/:id` | `CUSTOMER` (owner) | Detail, live approval countdown / attendance CTA, QR pass, cancel/refund, share |
| `/bookings/:id/payment` | `CUSTOMER` (owner) | Cashfree reservation-fee checkout / verification polling |
| `/bookings/:id/receipt` | `CUSTOMER` (owner) | Digital receipt, `"Everything correct"` / `"Report a problem"` dispute flow |
| `/bookings/:id/review` | `CUSTOMER` (eligible) | Submit verified review (completed + paid only) |
| `/profile` | Guest (CTA), `CUSTOMER` | Profile, reliability/warnings summary, city, theme, legal links, logout, delete account |
| `/profile/delete-account` | `CUSTOMER` | Deletion eligibility blockers & confirmation |
| `/login` | Guest | `+91` OTP login (`?next=` preserved) + discreet **Staff Sign In** link |
| `/login/username` | `CUSTOMER` | First-time username setup |
| `/staff/login` | Guest | Email + password (+ optional TOTP) |
| `/staff/web-only` | Blocked web roles | Directs `OWNER` / `MANAGER` / `SUPER_ADMIN` to Web Portal |
| `/staff` | `STAFF` | Assigned venue switcher + daily operational bookings board |
| `/staff/scan` | `STAFF` (`checkin.qr`) | Camera QR Check-In Scanner + manual booking code lookup |
| `/staff/bookings/:id` | `STAFF` (assigned venue) | Action sheet: Check-In, Complete + Collect (mandatory variance reason), No-Show |
| `/staff/profile` | `STAFF` | Assigned venues & permissions readout, theme, sign out |

---

## 9. Availability Sync, Offline Passes & Notifications

- **Polling:** Foreground `15s` timer on venue availability & Staff board (paused when backgrounded or off-route) + pull-to-refresh + `AppLifecycleState.resumed` refresh.
- **Conflict handling:** `409 RESOURCE_CONFLICT` refreshes availability immediately and preserves the user's venue/date context without crashing.
- **Offline QR passes:** Approved/checked-in upcoming passes cached encrypted on device for gate viewing without signal; wiped on logout, refresh revocation, or account deletion.
- **FCM notification types & deep-link allowlist:**
  - `BOOKING_REQUEST_RECEIVED` / `APPROVAL_REMINDER` *(Web/email/push for Owner/Manager)*
  - `BOOKING_APPROVED` / `BOOKING_REJECTED` / `APPROVAL_EXPIRED`
  - `ATTENDANCE_REMINDER_30M` / `ATTENDANCE_REMINDER_10M` / `AUTO_CANCELLED_NO_CONFIRM`
  - `REFUND_PENDING` / `REFUND_COMPLETED`
  - `RECEIPT_ISSUED` / `DISPUTE_UPDATED`
  - `MATCH_REMINDER`
  - Deep-link allowlist strictly matches `/bookings/:id`, `/bookings/:id/payment`, `/bookings/:id/receipt`, `/bookings`.

---

## 10. Open Decisions Requiring Verification
1. **Cashfree settlement/merchant product** for multi-vendor venues (direct merchant vs marketplace split vs platform collection + legal/RBI compliance).
2. **Attendance confirmation semantics** validation (current default: preserves approved booking without charging or 2nd approval).
3. **Owner subscription plan** billing & feature gating architecture.
4. **Offline pass cache storage** implementation choice (`flutter_secure_storage` JSON slice vs encrypted `drift`/SQLCipher if larger offline storage is needed later).
