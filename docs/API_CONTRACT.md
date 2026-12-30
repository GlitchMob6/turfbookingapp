# Bookyourplace (BYT) — REST API Contract

> **Backend:** Existing Next.js 16 REST API (`d:\turfbooking`)  
> **Base URL:** `https://<api-host>/api` (configured per flavor via `API_BASE_URL`)  
> **Auth:** `Authorization: Bearer <15m JWT>` for Flutter mobile; HttpOnly cookies preserved for web browsers  
> **Money:** Integer **paise** (`100 paise = ₹1`)  
> **Time:** ISO-8601 UTC timestamps (`startAt`, `endAt`, `approvalDeadlineAt`) + venue-local `businessDate` (`YYYY-MM-DD`) and `timezone` (IANA, default `Asia/Kolkata`)

---

## 1. Standard Headers & Error Envelope

| Header | Required | Purpose |
|---|---|---|
| `Authorization` | Protected mobile routes | `Bearer <jwt_access_token>` |
| `Idempotency-Key` | `POST /bookings`, refunds, collections | UUID v4 per attempt (8–128 chars) |
| `X-Client-Platform` | Recommended | `android` \| `web` |
| `X-App-Version` | Recommended | e.g. `1.0.0+1` |
| `Content-Type` | Mutations | `application/json` |

### Error Envelope (matches `d:\turfbooking\src\lib\http.ts`)
```json
{
  "error": "Human-readable message",
  "code": "MACHINE_READABLE_CODE"
}
```

### Canonical Error Codes
| HTTP | `code` | Meaning / Client Handling |
|---|---|---|
| `400` | `BAD_REQUEST` / `VALIDATION_ERROR` | Inline field error |
| `400` | `PHONE_REQUIRED` | Google-only customer must verify a mobile number (needed for Cashfree UPI orders & venue contact) before booking |
| `401` | `UNAUTHORIZED` / `TOKEN_EXPIRED` | Trigger single-flight `POST /auth/refresh` |
| `401` | `REFRESH_INVALID` / `REFRESH_REUSED` / `SESSION_REVOKED` | Wipe vault + pass cache + FCM token; redirect to login |
| `401` | `GOOGLE_TOKEN_INVALID` | Google ID token signature, issuer, audience, or expiry failed verification |
| `403` | `GOOGLE_EMAIL_UNVERIFIED` | Google ID token does not contain `email_verified: true` |
| `403` | `MOBILE_ROLE_NOT_ALLOWED` | `OWNER` / `MANAGER` / `SUPER_ADMIN` blocked on mobile → Web Portal notice |
| `403` | `PERMISSION_DENIED` | Manager/Staff lacks required permission key or venue assignment |
| `403` | `TENANT_ACCESS_DENIED` | Attempted cross-owner or cross-venue access |
| `403` | `FREE_BOOKING_RESTRICTED` | User exceeded no-show / late-cancel threshold for free reservations |
| `403` | `USER_BLOCKED` | Account blocked; display support contact |
| `404` | `NOT_FOUND` | Missing resource or non-owned entity |
| `409` | `RESOURCE_CONFLICT` | Overlapping physical resource allocation (`23P01`) → refresh availability |
| `409` | `PHONE_ALREADY_IN_USE` | Mobile number is already registered to another customer account |
| `409` | `INVALID_STATE_TRANSITION` | Illegal booking status change (e.g., approving already-expired request) |
| `409` | `ACTIVE_BOOKINGS_EXIST` | Account deletion blocked by active bookings/disputes/unpaid obligations |
| `409` | `REVIEW_NOT_ELIGIBLE` | Booking not `COMPLETED` + paid, or review already submitted |
| `422` | `VARIANCE_REASON_REQUIRED` | `actualCollectedPaise != remainingDuePaise` without reason |
| `422` | `CANCEL_CUTOFF_PASSED` | Outside venue/platform allowed cancellation policy |
| `423` | `ACCOUNT_LOCKED` | Password login lockout backoff |
| `429` | `RATE_LIMITED` | Show retry countdown (`Retry-After`) |
| `500` | `INTERNAL_ERROR` | Generic retry + non-fatal Crashlytics |
| `503` | `GOOGLE_AUTH_DISABLED` | Server has no `GOOGLE_CLIENT_ID` configured |

---

## 2. Canonical Enumerations

- **`Role`:** `CUSTOMER` | `OWNER` | `MANAGER` | `STAFF` | `SUPER_ADMIN` *(Note: legacy `d:\turfbooking` `USER` maps to `CUSTOMER`.)*
- **`BookingStatus`:** `PENDING_PAYMENT` | `PENDING_APPROVAL` | `APPROVED` | `ATTENDANCE_CONFIRMED` | `CHECKED_IN` | `COMPLETED` | `REJECTED` | `APPROVAL_EXPIRED` | `CANCELLED_BY_CUSTOMER` | `AUTO_CANCELLED_NO_CONFIRM` | `CANCELLED_BY_VENUE` | `NO_SHOW` | `PAYMENT_FAILED`
- **`ReservationFeeMode`:** `MANDATORY` | `OPTIONAL` | `NONE`
- **`ReservationFeeStatus`:** `NOT_REQUIRED` | `OPTIONAL_UNPAID` | `PENDING` | `PAID` | `FORFEITED` | `REFUND_PENDING` | `PARTIAL_REFUND` | `REFUNDED` | `FAILED`
- **`CollectionStatus`:** `NOT_DUE` | `DUE` | `COLLECTED` | `COLLECTED_VARIANCE` | `DISPUTED` | `RESOLVED`
- **`CollectionMethod`:** `CASH` | `UPI` | `CARD` | `OTHER`
- **`DisputeStatus`:** `NONE` | `OPEN` | `UNDER_REVIEW` | `RESOLVED_NO_ADJUSTMENT` | `RESOLVED_ADJUSTED`
- **`SlotStatus`:** `AVAILABLE` | `PENDING_PAYMENT` | `PENDING_APPROVAL` | `BOOKED` | `BLOCKED` | `PAST`

---

## 3. Public Config & Discovery Endpoints (Guest Allowed)

### `GET /config`
Returns platform branding, legal URLs, enabled discovery filters, platform defaults, and Cashfree mock flag.
```json
{
  "brandName": "Bookyourplace",
  "shortName": "BYT",
  "supportPhone": "+910000000000",
  "defaultTimezone": "Asia/Kolkata",
  "mvpSport": "cricket",
  "legal": {
    "privacyPolicyUrl": "https://<domain>/privacy",
    "termsUrl": "https://<domain>/terms",
    "accountDeletionUrl": "https://<domain>/delete-account"
  },
  "discovery": {
    "enabledFilters": ["price", "date", "availability", "distance", "rating", "amenities", "sports", "operatingHours"],
    "defaultSort": "rating_desc"
  },
  "policies": {
    "defaultApprovalDeadlineMinutes": 15,
    "attendanceReminderMinutes": [30, 10],
    "attendanceAutoCancelMinutes": 5,
    "attendanceSkipLeadMinutes": 60,
    "defaultCancelRefundSchedule": [
      { "minHoursBefore": 24, "refundPercent": 100 },
      { "minHoursBefore": 4, "refundPercent": 50 },
      { "minHoursBefore": 0, "refundPercent": 0 }
    ],
    "platformCommissionPercent": 2
  },
  "payments": {
    "provider": "CASHFREE",
    "cashfreeMockMode": false
  },
  "auth": {
    "googleEnabled": true,
    "googleWebClientId": "<public-web-client-id>.apps.googleusercontent.com"
  },
  "minSupportedAndroidVersion": "1.0.0"
}
```

### `GET /health` *(Existing)*
Database + Redis readiness probe.

### `GET /venues`
Query params: `lat`, `lng`, `city`, `locality`, `q`, `sport`, `date`, `startTime`, `endTime`, `minPricePaise`, `maxPricePaise`, `minRating`, `amenities`, `openNow`, `includeQuickSlots` (`true` adds `openCountToday` + up to 3 `quickSlots[]`), `sort` (default **`rating_desc`**), `page`, `limit`.  
Response: paginated list of active venues with summary rating, review count, distance (if coords given), starting price, sports, amenities, thumbnail, and timezone.

### `GET /venues/:idOrSlug`
Full venue details: photos, address, coordinates, support phone, timezone, sports, amenities, operating hours, holidays, booking policies (cancellation schedule, reservation fee mode/limits, late-arrival grace, approval deadline), packages (with included physical resource codes), rating summary, and recent verified reviews.

### `GET /venues/:idOrSlug/availability?date=YYYY-MM-DD`
Returns venue timezone, bookable dates (per venue `advanceBookingDays` + optional late-night grace for cross-midnight schedules), slots metadata, physical resources, and packages with computed slot statuses (`AVAILABLE`, `PENDING_PAYMENT`, `PENDING_APPROVAL`, `BOOKED`, `BLOCKED`, `PAST`) + per-slot pricing metadata. Short-TTL Redis cached (e.g. `3s`), invalidated on every booking/block/approval/cancel mutation.

### `GET /venues/:idOrSlug/reviews?page=1&limit=20`
Returns verified reviews only (rating, comment, author display name, createdAt, sport/package label).

### `POST /quote`
Request:
```json
{
  "venueId": "uuid",
  "packageId": "uuid",
  "businessDate": "2026-12-26",
  "startAt": "2026-12-26T12:30:00.000Z",
  "endAt": "2026-12-26T14:00:00.000Z"
}
```
Response (`200`): Server-computed `durationMinutes`, `subtotalPaise`, `discountPaise`, `totalPaise`, `reservationFeeMode` (`MANDATORY | OPTIONAL | NONE`), `reservationFeePaise` (if applicable), `remainingPayableIfFeePaidPaise`, `breakdown[]`, and `cancellationPolicySummary`.

---

## 4. Authentication & Account Endpoints

### `POST /auth/otp/request` (`CUSTOMER` — Mobile Verification Only)
Request: `{ "phone": "+91XXXXXXXXXX" }` → `{ "ok": true, "resendAfterSeconds": 60 }`. Requires an authenticated customer session (used strictly for verifying & linking a mobile number before booking). *(`devOtp` only in local mock mode.)*

### `POST /auth/otp/verify` *(Removed — `410 OTP_LOGIN_DISABLED`)*
Standalone mobile OTP login has been removed. Players sign in via `POST /auth/google` and verify their mobile number via `POST /auth/phone/link`.

### `POST /auth/google` *(Customer-Only Google Sign-In)*
Request: `{ "idToken": "<google-rs256-id-token>", "deviceName": "Android" }`  
- Cryptographically verifies RS256 ID token against Google JWKS (`iss`, `aud`, `exp`, `email_verified: true`).
- **Customer only** — never grants `OWNER` / `MANAGER` / `STAFF` / `SUPER_ADMIN` privileges.
- Links existing `users` row strictly by exact `googleSub` or verified lowercase `email`; never auto-links unverified phone claims.
- Web mode sets HttpOnly `gp_user_session` cookie; Android (`X-Auth-Mode: bearer`) returns `accessToken` (`15m`) + `refreshToken` (`90d`) + `user` with `needsUsername` and `needsPhone`.

### `POST /auth/phone/link` (`CUSTOMER`)
Request: `{ "phone": "+91XXXXXXXXXX", "code": "123456" }`  
- Consumes a verified OTP challenge for `phone` and links it to the authenticated customer account (`authProvider` updated to `BOTH` if previously `GOOGLE`).
- Returns `409 PHONE_ALREADY_IN_USE` if that phone already belongs to a different account.

### `POST /auth/staff/login` *(Mobile Staff Only)*
Request: `{ "email": "...", "password": "...", "totpCode": "..." }`  
- If role ∈ `{ OWNER, MANAGER, SUPER_ADMIN }`: **`403 { "code": "MOBILE_ROLE_NOT_ALLOWED", "error": "Please use the Bookyourplace Web Portal for this role." }`**
- If `STAFF`: returns `accessToken` (`15m`), `refreshToken` (`12h`), `user: { id, role: "STAFF", name, email, assignedVenues: [{ id, name, timezone, permissions: [...] }] }`.

### `POST /auth/refresh`
Request: `{ "refreshToken": "..." }` → returns rotated `accessToken` + **new** `refreshToken` (`401 REFRESH_REUSED` revokes entire family).

### `POST /auth/logout`
Request: `{ "refreshToken": "...", "fcmToken": "..." }` → revokes session family & removes FCM token.

### `GET /auth/me` (`CUSTOMER`)
Profile + `warningCount`, `freeBookingRestricted`, `activeRequestsCount`.

### `PATCH /auth/profile` (`CUSTOMER`)
Update `username`.

### `DELETE /auth/account` (`CUSTOMER`)
- Checks active/future bookings, open disputes, or unpaid obligations.
- If blocked: **`409 ACTIVE_BOOKINGS_EXIST`** with `blockingItems[]`.
- Otherwise: anonymizes PII, preserves financial/audit records, revokes sessions/FCM tokens, returns `200 { "deleted": true }`.

### `POST /devices/token` & `DELETE /devices/token` (`CUSTOMER` | `STAFF`)
Register/remove Android FCM token.

---

## 5. Customer Booking, Attendance, Receipt, Dispute & Review Endpoints (`CUSTOMER`)

### `POST /bookings` *(Headers: `Idempotency-Key`)*
Request:
```json
{
  "venueId": "uuid",
  "packageId": "uuid",
  "businessDate": "2026-12-26",
  "startAt": "2026-12-26T12:30:00.000Z",
  "endAt": "2026-12-26T14:00:00.000Z",
  "payReservationFee": true,
  "notes": "Optional note"
}
```
- **Free reservation (`payReservationFee: false` when allowed):** returns `201 { booking }` in **`PENDING_APPROVAL`** with `approvalDeadlineAt` (`+15m` default).
- **Reservation fee (`MANDATORY`, or `OPTIONAL` with `payReservationFee: true`):** returns `201 { booking, payment: { provider: "CASHFREE", cfOrderId, paymentSessionId, environment, amountPaise, checkoutExpiresAt, mockMode } }` in **`PENDING_PAYMENT`**.
- **After Cashfree webhook verifies payment:** booking moves to **`PENDING_APPROVAL`** (with fresh `approvalDeadlineAt`) — **never `APPROVED`**.

### `GET /bookings` (`CUSTOMER`)
Query: `?tab=pending|upcoming|past|cancelled&page=1&limit=20`  
Returns bookings with venue summary, timezone, package/resource codes, `status`, `reservationFeeStatus`, `collectionStatus`, `disputeStatus`, `approvalDeadlineAt`, `totalPaise`, `reservationFeePaise`, `remainingDuePaise`, `actualCollectedPaise`, `qrPayload` (when approved/checked-in), `canCancel`, `refundPreviewPaise`, `canConfirmAttendance`, `canReview`.

### `GET /bookings/:id` (`CUSTOMER` owner)
Full booking detail including timeline events, refund records, receipt summary, and dispute status.

### `POST /bookings/:id/verify-payment` (`CUSTOMER` owner)
Triggers server-side Cashfree status check using the same idempotent state machine as the webhook (`PENDING_PAYMENT` → `PENDING_APPROVAL`, never `APPROVED`).

### `POST /bookings/:id/mock-pay` *(`dev` mock mode ONLY; `404` in prod)*
Request: `{ "outcome": "SUCCESS | FAIL | LATE_CAPTURE_AFTER_EXPIRY" }` — tests that late capture always triggers `REFUND_PENDING` + 100% refund and never auto-confirms.

### `POST /bookings/:id/confirm-attendance` (`CUSTOMER` owner)
Valid when status is `APPROVED` within attendance reminder window. Moves booking to **`ATTENDANCE_CONFIRMED`** (keeps booking active; no extra charge or 2nd approval).

### `POST /bookings/:id/cancel` (`CUSTOMER` owner)
Request: `{ "reason": "Optional" }`  
Server computes refund strictly per policy (`100%` if `PENDING_APPROVAL`; else venue/platform schedule `>24h: 100%`, `4–24h: 50%`, `<4h: 0%`), releases physical resources atomically, triggers Cashfree refund if `> 0`, records `CANCELLED_BY_CUSTOMER`.

### `GET /bookings/:id/receipt` (`CUSTOMER` owner)
Digital receipt: `bookingCode`, venue details, original `totalPaise`, `reservationFeePaise` deducted, `remainingDuePaise`, `actualCollectedPaise`, `collectionMethod`, `variancePaise`, `varianceReason`, `issuedAt`, `customerAcknowledgement` (`PENDING | ACKNOWLEDGED | DISPUTED`).

### `POST /bookings/:id/receipt/acknowledge` (`CUSTOMER` owner)
Action for **`"Everything correct"`**. Records acknowledgement timestamp.

### `POST /bookings/:id/disputes` (`CUSTOMER` owner)
Action for **`"Report a problem"`**.  
Request: `{ "category": "AMOUNT_MISMATCH | RECEIPT_ERROR | REFUND_ISSUE | OTHER", "description": "..." }`  
Creates dispute (`OPEN`), flags `collectionStatus = DISPUTED`, notifies Owner & Super Admin.

### `POST /bookings/:id/review` (`CUSTOMER` owner)
Requires `status == COMPLETED` and payment recorded (`COLLECTED | COLLECTED_VARIANCE | RESOLVED`).  
Request: `{ "rating": 5, "comment": "..." }` (1–5 integer, unique per booking).

---

## 6. Webhook Endpoints

### `POST /webhooks/cashfree` *(HMAC-SHA256 verified, raw body)*
Verifies `x-webhook-signature` + `x-webhook-timestamp` timing-safely. Deduplicates via `rawWebhookEventId`:
- Payment captured on `PENDING_PAYMENT` → **`PENDING_APPROVAL`** + fresh `approvalDeadlineAt` + notify Owner/Manager. *(Never `APPROVED`!)*
- Payment captured on `PAYMENT_FAILED` / `APPROVAL_EXPIRED` / `REJECTED` / `CANCELLED_BY_CUSTOMER` → **`REFUND_PENDING`** + initiate **100% Cashfree refund** + notify Customer.
- Refund processed / failed webhook → updates `REFUNDED` / `PARTIAL_REFUND` / retry alert.

---

## 7. Venue Staff Mobile Endpoints (`STAFF`, Assigned Venue + Permission Scoped)

### `GET /staff/bookings?venueId=<uuid>&date=YYYY-MM-DD&status=...&search=...`
Returns assigned venue's bookings for the day/filter (gated by `bookings.view`).

### `POST /staff/bookings/lookup`
Request: `{ "qrPayload": "BYT1:<code>:<sig12>" }` OR `{ "bookingCode": "..." }`  
Verifies QR format & signature timing-safely, enforces **assigned venue scope**, returns booking details, `remainingDuePaise`, `reservationFeePaise`, and permission-gated action flags.

### `POST /staff/bookings/:id/check-in` *(perm: `checkin.qr` or `bookings.manage`)*
Moves `APPROVED` / `ATTENDANCE_CONFIRMED` → `CHECKED_IN`.

### `POST /staff/bookings/:id/complete` *(perm: `collections.record`)*
Request:
```json
{
  "actualCollectedPaise": 80000,
  "collectionMethod": "CASH | UPI | CARD | OTHER",
  "varianceReason": "Required if actualCollectedPaise != remainingDuePaise"
}
```
Atomically marks `COMPLETED`, sets `collectionStatus` (`COLLECTED` or `COLLECTED_VARIANCE`), appends **financial ledger**, accrues **2% platform commission** on `actualCollectedPaise` in owner's `commission_ledger`, generates **digital receipt**, sends push notification to customer.

### `POST /staff/bookings/:id/no-show` *(perm: `noshow.mark`)*
Marks `NO_SHOW` past late-arrival grace period. Handles reservation-fee forfeiture OR free-booking warning/restriction counter update.

---

## 8. Web-Only Marketplace Portal Endpoints (Summary for Reference)

*(Used by Next.js Web Portals — NEVER called by Flutter mobile app)*

- **Owner (`OWNER`) & Permissioned Manager (`MANAGER`):**
  - `POST /owner/bookings/:id/approve` (`bookings.approve`) — `PENDING_APPROVAL` → `APPROVED` + notify customer + schedule attendance reminders
  - `POST /owner/bookings/:id/reject` (`bookings.approve`) — `PENDING_APPROVAL` → `REJECTED` + release hold + 100% refund
  - `POST /owner/bookings/:id/cancel` (`bookings.manage`) — `CANCELLED_BY_VENUE` + 100% refund
  - `GET/POST/PATCH /owner/venues/:id/{resources,packages,schedules,holidays,pricing,policies}` *(pricing updates append `pricing_history`)*
  - `GET/POST/PATCH /owner/venues/:id/team` *(assign Managers w/ explicit permissions & Staff across venues)*
  - `GET /owner/finance/{ledger,commission-balance,receipts,disputes}`
  - `POST /owner/change-requests` *(request payment-arrangement / reservation-fee rule change for Super Admin approval)*
- **Super Admin (`SUPER_ADMIN`):**
  - `POST /admin/owners`, `POST /admin/venues` *(only Super Admin creates owners & registers venues)*
  - `GET/PUT /admin/platform-policies` *(min/max limits, commission %, discovery filters, approval deadline, reminder timings)*
  - `GET/POST /admin/change-requests/:id/{approve,reject}` *(payment arrangements & fee rules)*
  - `GET/POST /admin/disputes/:id/resolve` *(final dispute resolution + ledger adjustments + audit log)*
  - `GET/POST /admin/owners/:id/commission-settlements` *(record periodic owner settlements)*
  - `POST /admin/bookings/:id/refund` *(authorized refund handling)*
  - `GET /admin/audit-logs`
