# AGENTS.md — Bookyourplace (BYT) AI Coding Rules & Engineering Guardrails

> **Scope:** Applies to all AI coding agents working on **Bookyourplace (BYT)** across the Flutter Android app (`d:\turfbookingapp`) and, only when explicitly requested, the existing Next.js 16 backend (`d:\turfbooking`).  
> **Companion Specs (read before modifying code):**
> - [docs/PRD.md](docs/PRD.md) — Product requirements, roles, booking lifecycle, fees, refunds, commission, discovery
> - [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) — Marketplace architecture, resource/package model, Flutter architecture
> - [docs/API_CONTRACT.md](docs/API_CONTRACT.md) — REST/JSON endpoints, DTOs, statuses, error codes
> - [docs/BACKEND_ADAPTER_SPEC.md](docs/BACKEND_ADAPTER_SPEC.md) — Exact changes required in `d:\turfbooking` (Next.js 16)
> - [docs/DESIGN_SYSTEM.md](docs/DESIGN_SYSTEM.md) — Sports-tech UI identity, screens, states, contrast rules
> - [docs/SECURITY.md](docs/SECURITY.md) — Multi-tenant RBAC, financial integrity, Android hardening, privacy
> - [docs/ROADMAP.md](docs/ROADMAP.md) — Phased implementation plan & exit criteria
> - [docs/RELEASE_AND_QA.md](docs/RELEASE_AND_QA.md) — Environment, testing pyramid, QA matrix, Play Store release
> - [implementation_plan.md](implementation_plan.md) — Reconciled marketplace implementation strategy

---

## 1. Non-Negotiable Product & Domain Invariants

1. **Product Identity:** The product is **Bookyourplace (BYT)** — a **multi-vendor marketplace** following `Bookyourplace → Owner → Multiple Venues → Physical Resources (Grounds / Courts / etc.)` plus configurable **Packages** (combining 1 or more physical resources, including whole-venue packages). **MVP sport: Cricket.** Never hardcode a single arena, 3 turfs, or 6 grounds as a global assumption.
2. **Keep the Existing Backend:** The backend is the existing **Next.js 16 + Drizzle + PostgreSQL/PGlite + Cloudflare OpenNext** app in `d:\turfbooking`. **Do NOT propose or rebuild it in NestJS, Express, or another framework.**
3. **Mandatory Manual Approval:** **Every booking request requires manual approval** by the venue `OWNER` or an authorized `MANAGER`.
   - NEVER auto-confirm a booking solely because a reservation fee was paid or a Cashfree webhook arrived.
   - NEVER skip approval for bookings made within 60 minutes of start time (only attendance-confirmation reminders are skipped).
   - A late payment webhook after expiry/rejection MUST be reconciled safely and refunded (100%), never accidentally confirming an invalid request.
4. **Atomic Physical Resource Locking:** All package/combined bookings reserve **all underlying physical resources** atomically via PostgreSQL `btree_gist` exclusion constraints on `resource_allocations`. Never lock only on `package_id` or `booking_id`.
5. **Postpaid + Deducted Reservation Fee:** Bookings are postpaid by default. Any paid reservation fee is an **advance payment deducted from the final bill** (`remaining_payable = final_amount - reservation_fee_paid`), never added on top.
6. **Exact Money & Time Rules:**
   - All money values are **integer paise** (`100 paise = ₹1`). Never use `double`/`float` for money math; format strictly via `MoneyFormatter.formatPaise(int paise)` with `tabularFigures`.
   - Commission is **2%** calculated on **`actual_amount_collected`** (recorded by authorized staff), NOT simply quoted price. Any variance from original booking amount requires a **mandatory reason**. Default commission on cancelled bookings is `0%`.
   - Store all timestamps in UTC (`timestamptz`). Perform all operating-hour, window, cutoff, and pricing math in the **venue's IANA timezone** (`venue.timezone`, defaulting to `Asia/Kolkata` for Indian venues). Never hardcode one venue's schedule or timezone globally.
7. **Backend Source of Truth:** NEVER compute authoritative prices, reservation fees, refund amounts, cancellation eligibility, commission balances, or approval/permission decisions on the client.
8. **Role & Platform Discipline:**
   - Roles: `CUSTOMER`, `OWNER`, `MANAGER` (explicit per-venue permissions), `STAFF` (assigned venues + configurable permissions), `SUPER_ADMIN` (platform-wide). There is **no** onboarding-agent role.
   - **Flutter Android MVP supports `CUSTOMER` and `STAFF` only.** `OWNER`, `MANAGER`, and `SUPER_ADMIN` administration stay on the **Web Portal** in MVP.
   - If `OWNER`, `MANAGER`, or `SUPER_ADMIN` signs into the mobile app, backend returns `403 MOBILE_ROLE_NOT_ALLOWED`; the app wipes any transient state and directs them to the Web Portal.
9. **Multi-Tenant Authorization (Zero Trust):** Every backend mutation/read scopes by owner ownership, manager permission grant, staff venue assignment, or customer ownership. A client-side route guard is never authorization.
10. **Cashfree & Open Settlement Rule:** Cashfree is the selected online payment gateway (NOT Razorpay for new flows). Never invent escrow, split-settlement, or platform-custody logic until the merchant/settlement product verification flagged in [docs/BACKEND_ADAPTER_SPEC.md](docs/BACKEND_ADAPTER_SPEC.md) is resolved.

---

## 2. Flutter Architecture Rules (`d:\turfbookingapp`)

1. **Feature-first Clean Architecture:** Every feature lives under `lib/features/<feature>/` with `data/`, `domain/`, and `presentation/` layers.
   - `presentation/` MUST NOT call `Dio`, `FlutterSecureStorage`, or Cashfree SDK directly — always go through Riverpod controllers and domain repositories.
   - `domain/` MUST remain pure Dart (no Flutter UI imports, no HTTP/storage SDK imports).
2. **State, Routing & Models:**
   - Use **Riverpod** for state and DI; do NOT mix with `get_it`.
   - Use **`go_router`** for all navigation, role guards, and deep links.
   - Use **`freezed` + `json_serializable`** for immutable DTOs/models/union states. Update via `dart run build_runner build --delete-conflicting-outputs`. Never pass raw `Map<String, dynamic>` into UI widgets.
   - Use **`Dio`** strictly via the shared `apiClientProvider` (flavor `API_BASE_URL`, JWT Bearer header, single-flight refresh interceptor, typed `ApiException` mapping). Do NOT add `package:http` alongside `Dio`.
   - Attach an `Idempotency-Key` UUID per booking request / checkout attempt (reuse on retry of the same attempt, regenerate when inputs change).
3. **Centralized Config & Copy:**
   - Drive brand name (`Bookyourplace` / `BYT`), legal URLs, enabled discovery filters, and venue metadata from `GET /api/config` and venue DTOs.
   - Centralize user-facing copy for future ARB/i18n extraction (English-only MVP).
4. **Canonical Status Enums:** Use Dart 3 exhaustive `switch` expressions on `BookingStatus`, `ReservationFeeStatus`, `CollectionStatus`, `DisputeStatus`, and `SlotStatus` matching [docs/API_CONTRACT.md](docs/API_CONTRACT.md). Never conflate approval status with payment status or attendance confirmation.

---

## 3. Hard Security Rules (Zero Exceptions)

1. **Secrets:** NEVER commit Cashfree secret keys, JWT secrets, QR signing secrets, Firebase Admin credentials, keystores (`.jks`), `key.properties`, or production `--dart-define-from-file` JSONs.
2. **Token Storage:** Store JWT access tokens (`15m`) and rotating refresh tokens (`90d` Customer / `12h` Staff) **ONLY** in `flutter_secure_storage` (Android Keystore-backed). Exclude secure storage from Android cloud backup/device transfer.
3. **Wipe on Sign-Out / Revocation / Delete:** Clear tokens, cached offline booking passes, in-memory Riverpod state, and unregister FCM token on logout, `REFRESH_REUSED` / `SESSION_REVOKED`, or account deletion.
4. **Redacted Logging:** Never log JWTs, OTPs, refresh tokens, passwords, TOTP codes, full phone numbers, Cashfree `payment_session_id`, or raw PII payloads in release builds or Crashlytics. Use redacted `AppLogger` (no `print()`).
5. **Network Hardening:** `staging` and `prod` MUST enforce HTTPS only (`cleartextTrafficPermitted="false"`). Only `dev` may permit cleartext for `10.0.2.2` / `localhost` / `127.0.0.1`.
6. **Untrusted QR Input:** Parse scanned QR codes strictly as `BYT1:<bookingCode>:<sig12>` (or manual booking code fallback) and verify via `POST /api/staff/bookings/lookup`. Never launch URLs or render HTML from QR codes.
7. **Mock Gating:** Local mock payment UI (`MockCheckoutDialog`) MUST be gated behind `env == AppEnv.dev && serverConfig.cashfreeMockMode == true` — unreachable in `prod`.

---

## 4. UI & Design System Rules

- Follow [docs/DESIGN_SYSTEM.md](docs/DESIGN_SYSTEM.md): **Bookyourplace (BYT)** modern sports-tech identity — deep navy/charcoal (`#0F172A` / `#1E293B`) + electric lime (`#A3E635` / `#84CC16`), light-first with full dark mode, `Manrope` headings + `Inter` body.
- **WCAG Contrast:** Electric lime CTAs (`#A3E635` / `#84CC16`) MUST use dark navy text (`#0F172A`), never white text. On light surfaces, use `#4D7C0F` / `#3F6212` for lime-accented text/links.
- **Accessibility:** Never rely on color alone for slot/booking/payment/dispute states; maintain minimum `48×48 dp` touch targets; support system text scaling without clipping; support widths `360 dp` to small tablets.
- **Async Completeness:** Handle loading skeleton, empty state, offline banner, validation error, `409 Conflict`, permission-denied (location/camera/notifications), and retry states.

---

## 5. Verification Checklist Before Finishing Any Code Task

1. `dart run build_runner build --delete-conflicting-outputs` *(when codegen sources change)*
2. `flutter analyze` *(zero errors and warnings)*
3. `flutter test` *(unit + widget tests covering changed logic/UI)*
4. `dart format --output=none --set-exit-if-changed lib test`
5. For release/security edits: verify release APK/AAB build with R8 rules passes.
6. Confirm no secrets, tokens, or unrequested edits to `d:\turfbooking` are present in `git diff`.

---

## 6. Cross-Repo Discipline (`d:\turfbooking`)
- Do **not** modify `d:\turfbooking` implicitly during Flutter tasks unless explicitly instructed.
- When an API or schema gap is found, update [docs/API_CONTRACT.md](docs/API_CONTRACT.md) and [docs/BACKEND_ADAPTER_SPEC.md](docs/BACKEND_ADAPTER_SPEC.md) first so both repos remain synchronized.
- Verify real codebase behavior in `d:\turfbooking` before assuming existing endpoints match target docs.
