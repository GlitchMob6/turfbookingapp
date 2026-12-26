# Bookyourplace (BYT) — Product Requirements Document (PRD)

> **Status:** Reconciled baseline (multi-vendor marketplace)  
> **Version:** 2.0  
> **Date:** 2026-12-26  
> **Product:** **Bookyourplace (BYT)**  
> **MVP Sport:** Cricket (architecture supports future sports)  
> **Platforms:** Flutter Android (`minSdk 24+`, Customer & Venue Staff) + Existing Next.js 16 Web App & REST API (`d:\turfbooking`, Customers, Owners, Managers, Super Admin)

---

## 1. Product Vision & Hierarchy

**Bookyourplace (BYT)** is a **multi-vendor sports-facility booking marketplace** connecting players with independent venue owners.

### Marketplace Hierarchy
```text
Bookyourplace (BYT)
  └── Owner (1..N venues)
        └── Venue (1..N physical resources, 1..N packages)
              ├── Physical Resources (Grounds / Courts / Nets / Other — configurable)
              └── Booking Packages (1 resource, combination of resources, or whole venue)
```

- **MVP Sport:** Cricket (extensible `sports` catalog allows football, badminton, box cricket, pickleball, etc. without schema rewrites).
- **No Single-Arena Assumption:** The previous single-venue 3-turf / 6-ground layout (`A1..C2`) exists only as current legacy seed data in `d:\turfbooking` and must **not** be treated as a universal marketplace layout.
- **Atomic Combined Bookings:** Selecting a package or combined resource group reserves **every underlying physical resource atomically**. Two bookings can never overlap on any shared physical resource, regardless of which package each customer selected.

### Goals
1. **Zero double-bookings** across concurrent web, mobile, and staff bookings on shared physical resources (enforced in PostgreSQL via `btree_gist` exclusion constraints).
2. **Trustworthy manual-approval workflow** where every booking request is explicitly approved by the venue Owner or an authorized Manager before confirmation.
3. **Flexible postpaid marketplace economics** with configurable reservation fees (always deducted from the final bill), transparent digital receipts, formal discrepancy disputes, and a **2% platform commission** on actual collected amounts.
4. **Frictionless discovery** for guests (GPS-based or manual city/locality, search + map, default highest-rated first, verified reviews only).
5. **Play Store ready** Android experience (in-app account deletion, public deletion-policy URL, HTTPS-only prod, Crashlytics, R8 hardening).

### Non-Goals (MVP Out of Scope)
- **Super Admin console on mobile** (web-only).
- **Owner & Manager administration on mobile** (web-portal functionality in MVP unless explicitly approved later).
- **Onboarding-agent role** (no such role exists; only Super Admin creates owner accounts and registers venues).
- **Unverified reviews** (only eligible completed and paid bookings can submit reviews).
- **Automatic booking confirmation on payment** (strictly prohibited).
- **Automatic commission deduction from customer payments** (do not assume; owners settle running commission balances periodically).
- **Unverified escrow/split-settlement flows** (Cashfree merchant/settlement routing requires product/account/legal verification before coding).
- **iOS release** in MVP (keep Dart codebase portable).
- **Regional languages** in MVP (English-only; centralized copy ready for future i18n).
- **Player matchmaking, chat, split bills, or WebSockets/SSE.**

---

## 2. Roles & Permissions

| Role | Platform | Scope & Key Capabilities |
|---|---|---|
| **Guest** | Web & Mobile | Browse venues, availability, facilities, prices, ratings, and map **without logging in**. |
| **Customer (`CUSTOMER`)** | Web & Mobile | OTP login; request bookings; pay optional/mandatory reservation fee; view statuses, QR passes, digital receipts, refunds; confirm attendance; report payment/receipt discrepancies; submit verified reviews; delete account when eligible. |
| **Venue Owner (`OWNER`)** | Web Portal (MVP) | Manage multiple owned venues; configure physical resources, packages, schedules, holidays, pricing, policies; manage managers & staff assignments/permissions; approve/reject requests; view financial ledgers & commission balances; request policy/payment-arrangement changes requiring Super Admin approval. |
| **Venue Manager (`MANAGER`)** | Web Portal (MVP) | Operate assigned venues strictly within **explicit owner-granted permissions** (e.g. `bookings.approve`, `pricing.manage`, `schedules.manage`, `staff.manage`, `finance.view`, `collections.record`). Never assume full owner permissions. |
| **Venue Staff (`STAFF`)** | Flutter Mobile & Web Portal | Assigned to **one or multiple venues** with **per-staff configurable permissions** (check-in/QR scan, booking ops, offline/manual requests where permitted, payment collection recording, completion, no-show recording). Restricted strictly to assigned venues and permitted actions. |
| **Super Admin (`SUPER_ADMIN`)** | Web Portal only | Create owner accounts & register venues; set platform-wide min/max limits & allowed discovery filters; approve payment arrangement & restricted fee changes; control reservation-fee rules & commission rules; manage disputes, authorized refunds, audit logs, and marketplace oversight. |

> **Mobile Access Rule:** Only `CUSTOMER` and `STAFF` may log into the Flutter Android app. `OWNER`, `MANAGER`, and `SUPER_ADMIN` receive `403 MOBILE_ROLE_NOT_ALLOWED` with a clear prompt to use the Web Portal.

---

## 3. Venue Onboarding & Configurability

- Only **Bookyourplace Super Admin** creates Owner accounts and registers Venues.
- After registration, Owners manage each owned Venue independently (subject to platform-wide min/max guardrails enforced by Super Admin):
  - Physical resources & relationships (parent groups, sports supported, capacity, dimensions, surface, amenities, photos).
  - Booking packages (single resource, multi-resource bundle, whole-venue option, optional bundle multiplier/discount).
  - Operating hours (supports cross-midnight schedules) and holidays/maintenance blocks.
  - Per-venue IANA timezone (defaulting to `Asia/Kolkata` for Indian venues).
  - Advance-booking window (min/max controlled by Super Admin).
  - Slot increments, minimum/maximum booking durations.
  - Base/peak/weekend/custom pricing & discounts (**with immutable pricing history**: actor, timestamp, previous value, new value, reason).
  - Late-arrival grace period.
  - Cancellation deadlines & policies (may be **more generous** than platform standard, never weaker).
  - Reservation-fee settings (within Super Admin limits & approval rules).
  - Staff venue assignments & Manager granular permissions.
- Every sensitive mutation (pricing, financial config, staff/manager permissions, policy updates, payment arrangements) writes an immutable audit log entry.

---

## 4. Discovery & Verified Reviews

### Discovery
- Guests browse freely without login.
- **Location:** Optional GPS-based recommendations; if denied or unavailable, manual **city / locality selector** works seamlessly.
- **Views:** Search bar + list cards + **map-based discovery**.
- **Filters (Super Admin controls which filters are enabled):** Price range, date, real-time availability, distance, ratings, amenities, sports facilities, operating hours.
- **Default sort:** **Highest-rated first** (`rating_avg DESC`, tie-broken deterministically by review count / distance).
- **Venue detail page:** Photos, description, sports & amenities, operating hours (venue timezone), address/map directions/call button, cancellation & reservation-fee policy summary, packages/resources, availability timeline, verified reviews.

### Verified Reviews
- Allowed **only** after a Customer's booking reaches **`COMPLETED`** AND final payment collection is recorded (`COLLECTED` or `COLLECTED_VARIANCE` resolved/paid).
- Maximum one review per eligible booking (editable/moderatable per policy — *open decision: review edit window & owner reply*).
- Unverified reviews are strictly blocked server-side.

---

## 5. Booking Lifecycle — Mandatory Manual Approval

> [!IMPORTANT]
> **Critical Rule:** **Every booking requires manual approval by the Venue Owner or an authorized Manager.** Paying a reservation fee (or booking within 60 minutes of start time) **never** auto-confirms a booking.

### Canonical Booking Statuses
| Status | Meaning | Resources Held? |
|---|---|---|
| `PENDING_PAYMENT` | Pre-request hold while customer pays a required or chosen reservation fee via Cashfree (not yet in approval queue) | Yes (short payment TTL, default 10 min) |
| `PENDING_APPROVAL` | Request submitted (free, or reservation fee paid). Awaiting manual Owner/Manager approval | Yes (approval TTL, default **15 min**) |
| `APPROVED` | Owner/Manager manually approved the request (confirmed booking) | Yes |
| `ATTENDANCE_CONFIRMED` | Customer confirmed attendance via reminder (keeps booking active; no extra charge, no 2nd approval) | Yes |
| `CHECKED_IN` | Staff checked customer in at venue | Yes |
| `COMPLETED` | Staff recorded completion and actual amount collected; digital receipt issued | Released after end |
| `REJECTED` | Owner/Manager rejected request (100% reservation-fee refund if paid) | No |
| `APPROVAL_EXPIRED` | Owner/Manager did not respond before deadline (100% reservation-fee refund if paid) | No |
| `CANCELLED_BY_CUSTOMER` | Cancelled by customer (refund per schedule below) | No |
| `AUTO_CANCELLED_NO_CONFIRM` | No attendance response by 5m before start (fee forfeited per terms / warning for free) | No |
| `CANCELLED_BY_VENUE` | Cancelled by Owner/Manager/Staff/Super Admin (100% refund if fee paid) | No |
| `NO_SHOW` | Customer did not arrive past late-arrival grace period (fee forfeited / warning for free) | No |
| `PAYMENT_FAILED` | Pre-request reservation-fee checkout failed or expired before payment | No |

### Separate Financial & Dispute Statuses
- **Reservation Fee Status (`reservation_fee_status`):** `NOT_REQUIRED` | `OPTIONAL_UNPAID` | `PENDING` | `PAID` | `FORFEITED` | `REFUND_PENDING` | `PARTIAL_REFUND` | `REFUNDED` | `FAILED`
- **Final Collection Status (`collection_status`):** `NOT_DUE` | `DUE` | `COLLECTED` | `COLLECTED_VARIANCE` | `DISPUTED` | `RESOLVED`
- **Dispute Status (`dispute_status`):** `NONE` | `OPEN` | `UNDER_REVIEW` | `RESOLVED_NO_ADJUSTMENT` | `RESOLVED_ADJUSTED`

### Request & Approval Sequence
1. Customer selects **venue → package/resource → date → start/end time** (validated in venue timezone).
2. Server validates availability, operating hours, advance window, duration rules, and computes total price + applicable reservation fee.
3. Server atomically reserves **all underlying physical resources** inside a DB transaction (`btree_gist`).
4. **If reservation fee is required or chosen:** booking starts in `PENDING_PAYMENT` → customer pays via Cashfree → webhook transitions booking to **`PENDING_APPROVAL`** (with fresh 15-min approval deadline). **Never to `APPROVED`.**
5. **If free reservation:** booking enters **`PENDING_APPROVAL`** immediately.
6. Default approval deadline: **15 minutes** (configurable by Super Admin). Send **reminders to Owner/Manager** before expiry.
7. If **rejected** or **approval expires**: release hold immediately, initiate **100% reservation-fee refund** (if paid), and notify customer.
8. If **customer cancels while `PENDING_APPROVAL`**: release hold immediately and refund **100%** of reservation fee.
9. **Delayed/late payment webhook** arriving after `PAYMENT_FAILED` / `APPROVAL_EXPIRED` / `REJECTED` / `CANCELLED_BY_CUSTOMER`: **never confirms the booking**; reconcile safely, mark `REFUND_PENDING`, initiate **100% refund**, and notify customer.

---

## 6. Reservation Fees & Postpaid Model

- **Default model:** Postpaid — customer books in advance and pays at the venue after playing.
- **Reservation fee modes** (per venue or selected slots, governed by Super Admin):
  - `MANDATORY` (customer must pay configured fee when submitting request)
  - `OPTIONAL` (customer chooses whether to pay advance reservation fee or submit free request)
  - `NONE` (free reservation only)
- **Governance:** Super Admin defines platform-wide **minimum & maximum reservation-fee limits** and approves Owner requests to change payment arrangements / mandatory-optional mode.
- **Bill Deduction (Mandatory Rule):** Reservation fee is an **advance**, deducted from the final bill:
  ```text
  Final booking amount:          ₹1,000
  Reservation fee already paid:    ₹200
  Remaining payable at venue:      ₹800
  ```
- **Traceability:** Total quoted price, reservation fee paid, remaining payable amount, refunds, actual collected amount, and adjustments are stored as separate ledger fields.
- **Gateway:** **Cashfree** native Android SDK (`flutter_cashfree_pg_sdk`) + server-created `payment_session_id` + HMAC webhook verification (dev mock mode only in `dev` flavor).
- **Open Verification Item:** Exact Cashfree merchant account / settlement routing per approved venue payment arrangement must be verified (product, legal, and Cashfree onboarding) before live settlement implementation.

---

## 7. Attendance Confirmation Reminders

- **Default schedule** (for approved bookings):
  - **1st reminder:** `30 minutes` before booking start.
  - **Final reminder:** `10 minutes` before booking start.
  - **Auto-cancel deadline:** `5 minutes` before booking start if customer has not responded → `AUTO_CANCELLED_NO_CONFIRM`.
- **Exception (< 60 minutes):** Bookings created within **60 minutes** of start time skip the attendance-confirmation reminder sequence. **This exception does NOT bypass mandatory Owner/Manager approval.**
- **Consequences:**
  - *Paid reservation fee:* Disclosed no-show/cancellation terms apply; forfeited fee is accurately reflected in the ledger.
  - *Free reservation:* Issues a warning; repeated no-shows or non-confirmations may restrict free bookings (thresholds configured by Super Admin).
- **Semantics (Assumption to Validate):** Attendance confirmation (`ATTENDANCE_CONFIRMED`) is separate from booking approval and payment. Default assumption: it keeps an approved booking active without charging the remaining balance or triggering a second venue approval.

---

## 8. Cancellation & Refund Policy

Venues may offer **more generous** terms than the platform standard, **never weaker**.

| Timing / Trigger | Reservation-Fee Refund |
|---|---|
| Customer cancels while `PENDING_APPROVAL` | **100%** |
| Owner/Manager rejects request (`REJECTED`) | **100%** |
| Owner/Manager misses approval deadline (`APPROVAL_EXPIRED`) | **100%** |
| Venue cancels approved booking (`CANCELLED_BY_VENUE`) | **100%** |
| Customer cancels **> 24 hours** before start | **100%** |
| Customer cancels **4–24 hours** before start | **50%** |
| Customer cancels **< 4 hours** before start | **0%** |
| Applicable no-show / auto-cancel (no attendance response) | **0%** (forfeited per disclosed terms) |

- **Free bookings:** Cancellation deadline configurable by Owner within platform limits. Repeated late cancellations may incur warnings or free-booking restrictions (thresholds configured by Super Admin).
- **Refund Lifecycle:** Calculate server-side → record `REFUND_PENDING` → initiate Cashfree refund idempotently → handle refund webhook (`REFUNDED` / `PARTIAL_REFUND`) → retry transient failures with alert to Super Admin → notify customer via push + in-app status.

---

## 9. Postpaid Collection, Digital Receipts & Disputes

1. After play concludes, authorized Venue Staff marks the booking **`COMPLETED`** and records the **actual amount collected** (and collection method: `CASH` | `UPI` | `CARD` | `OTHER`).
2. System automatically accounts for any previously paid reservation fee (`remaining_due = booking_total - reservation_fee_paid`).
3. If `actual_collected != remaining_due` (variance from original bill), **staff must enter a mandatory reason** before saving.
4. Customer receives a **digital receipt** (push + in-app) showing full breakdown: original total, reservation fee deducted, remaining amount, actual collected, variance reason (if any), and timestamp.
5. Customer can respond with:
   - **"Everything correct"** (marks receipt acknowledged), OR
   - **"Report a problem"** (opens formal dispute case).
6. On **"Report a problem"**:
   - Create formal dispute case (`dispute_status = OPEN`).
   - Flag booking financial record (`collection_status = DISPUTED`).
   - Notify **Venue Owner** and **Bookyourplace Super Admin**.
   - **Super Admin** owns final resolution with complete audit trail and ledger adjustment entry if applicable.

---

## 10. Marketplace Revenue & Commission

- **Hybrid Model:** **2% platform commission per booking** + optional Owner subscription plans (future/configurable).
- **Calculation Base:** **Actual amount collected** (recorded by authorized staff), NOT merely the quoted price.
- **Cancellation Default:** **0% commission** on cancelled bookings (Super Admin configurable for cancellations and no-shows).
- **Ledger & Settlement:** Every owner has a running **commission balance** ledger tracking booking amounts, reservation fees, actual collections, commission accruals, manual adjustments, periodic settlements, refunds, and disputes. **Do NOT assume automatic deduction from customer payments.**

---

## 11. Authentication, Session Persistence & Account Deletion

- **Customer (`CUSTOMER`):** `+91` mobile OTP (`5m` TTL, `60s` resend cooldown, max `5` guesses) + username. JWT access (`15m`) + rotating refresh (`90d`) in `flutter_secure_storage` so logins persist across restarts.
- **Venue Staff (`STAFF`):** Discreet email + password sign-in (+ optional TOTP if enabled). JWT access (`15m`) + rotating refresh (`12h` shift-based). Restricted strictly to assigned venues and configured permissions.
- **Owner / Manager / Super Admin:** Web Portal authentication only (`403 MOBILE_ROLE_NOT_ALLOWED` on mobile).
- **In-App Account Deletion (Google Play Requirement):**
  - Available at Profile → Account Settings → Delete Account, plus a public web deletion-policy URL.
  - **Blocked** if active/future bookings (`PENDING_PAYMENT`, `PENDING_APPROVAL`, `APPROVED`, `ATTENDANCE_CONFIRMED`, `CHECKED_IN`), open disputes, or unpaid financial obligations exist — UI clearly lists what must be resolved first.
  - Once eligible: revoke all sessions & FCM tokens, **anonymize** personal data while retaining immutable financial, ledger, and audit records where legally required.

---

## 12. Key Mobile Capabilities & Success Metrics

### Mobile MVP Capabilities
- Guest venue discovery (GPS / manual city / search / map / filters / highest-rated sort).
- Request booking flow (single resource / combo package / whole venue), optional or mandatory Cashfree reservation fee, live `PENDING_APPROVAL` status countdown.
- Attendance confirmation actions (`30m` / `10m` reminders).
- Booking history, **QR booking passes** (cached offline, shareable via WhatsApp/share sheet), venue Maps directions & call button.
- Digital receipts + **"Everything correct"** / **"Report a problem"** dispute action.
- Verified post-completion reviews.
- **Staff mode:** assigned venue switcher, check-in via **Camera QR scanner** (+ manual code fallback), operational booking list/schedule, completion & collection entry with mandatory variance reason, no-show recording (gated by per-staff permissions).
- Availability refresh: **15s foreground polling** + pull-to-refresh + app-resume refresh + clean `409 Conflict` recovery.
- FCM push notifications + Firebase Crashlytics.

### KPIs
- **Zero** overlapping physical resource allocations across packages/bookings.
- **Owner/Manager approval SLA:** ≥ 90% of requests decided within configured deadline (`15 min` default).
- **Receipt acknowledgement & low dispute rate:** < 2% disputed collections.
- **Crash-free mobile sessions:** ≥ 99.5%.
- **QR check-in time:** < 3 seconds from scan to confirmation.
- **Availability read p95:** < 300ms (backed by Redis cache).

---

## 13. Open Decisions Requiring Verification Before Live Launch
1. **Cashfree Merchant & Settlement Model:** Direct venue merchant accounts vs platform-level collection vs marketplace split product (legal, RBI/PA, GST, and Cashfree onboarding verification required).
2. **Attendance Confirmation Exact Semantics:** Confirm whether `ATTENDANCE_CONFIRMED` always preserves an approved booking with zero extra charge/approval.
3. **Owner Subscription Plan Tiers:** Pricing, billing cycle, and perks of optional subscription plans.
4. **Commission Treatment on No-Shows & Forfeited Fees:** Default cancellation commission is `0%`; confirm default percentage on forfeited reservation fees for no-shows/auto-cancels.
5. **Review Moderation & Edit Window:** Whether reviews can be edited after posting, owner reply support, and flagging flow.
6. **Brand Assets & Legal URLs:** Production package ID (placeholder `com.bookyourplace.byt`), final domain, Privacy Policy URL, Terms URL, Public Account Deletion URL, Cashfree live credentials, SMS DLT templates.
7. **Retention Periods:** Exact statutory retention window for anonymized booking/financial/audit records (tax/accounting review).
