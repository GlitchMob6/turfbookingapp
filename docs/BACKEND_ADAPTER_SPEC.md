# Backend Adapter Specification (`d:\turfbooking` Next.js 16)

> **Purpose:** Exact evolutionary changes to the **existing Next.js 16 + Drizzle + PostgreSQL/PGlite + Cloudflare OpenNext** backend in `d:\turfbooking` to support **Bookyourplace (BYT)** and the Flutter Android app — **without rebuilding in NestJS, Express, or another framework.**

---

## 1. Verified Current Codebase vs Target Bookyourplace (BYT)

| Component (Actual File in `d:\turfbooking`) | Current Verified State | Required Change |
|---|---|---|
| `src/db/schema.ts` | Single arena: `turfs` → `grounds`, `users`, `admin_users` (`SUPER_ADMIN` \| `STAFF`), `sessions` (cookie-only), `bookings` (`HOLD` / `CONFIRMED` / etc.), `ground_allocations`, `payments` (`RAZORPAY`), `system_settings`, `audit_logs` | Evolve to multi-vendor schema (Section 2 below). Keep legacy columns/data migratable during transition. |
| `drizzle/0001_gist_and_indexes.sql` | `btree_gist` exclusion on `ground_allocations(ground_id, tstzrange)` | Rename/create `resource_allocations(resource_id, tstzrange)` with identical `btree_gist` guarantee + indexes for approval deadline, attendance reminders, and tenant queries. |
| `src/db/index.ts` | `postgres` (`prepare: false`, Hyperdrive ready) + local `PGlite` (`./.data/pglite`) | Keep intact! Works cleanly with expanded schema. |
| `src/lib/auth.ts` & `src/lib/admin-auth.ts` | HttpOnly opaque cookie sessions (`gp_user_session`, `gp_admin_session`), `scrypt`, `otplib` | Keep cookies for web + add `jose` JWT Bearer access (`15m`) + rotating refresh tokens (`90d` Customer, `12h` Staff) with reuse detection + `OWNER`/`MANAGER` web roles. |
| `src/lib/razorpay.ts` & `/api/webhooks/razorpay` | Razorpay orders/signatures/refunds | Add `src/lib/cashfree.ts` & `/api/webhooks/cashfree` (webhook moves `PENDING_PAYMENT → PENDING_APPROVAL`, **never `APPROVED`**; late capture always refunds `100%`). Retire Razorpay for new bookings. |
| `src/lib/bookings.ts` | Auto-confirms `PAY_AT_TURF` and paid bookings; fixed `10m` hold; single-arena | Replace booking engine with **manual-approval state machine**, package-to-physical-resource expansion, venue timezone math, reservation fee deduction, cancellation refund tiers, attendance reminders, completion + variance + commission ledger. |
| `src/lib/time.ts` & `src/lib/config.ts` | Hardcoded `05:30–01:30`, `Asia/Kolkata`, `GreenPitch Arena` | Parameterize by `venue.timezone`, `venue_schedules`, and `platform_policies`. |
| `src/lib/rate-limit.ts` | Upstash Redis **fixed-window** limiter (in-memory fallback) | Keep (rename keys/tunables as needed for OTP, login, requests, lookup). |
| `src/lib/cache.ts` | Upstash Redis REST cache (`avail:v1:<date>`) | Scope cache keys by venue: `avail:v2:<venueId>:<businessDate>`. |
| `src/lib/env.ts` | `DEV_*` fallbacks + `RAZORPAY_*` vars | Add `JWT_SECRET`, `QR_SIGNING_SECRET`, `CASHFREE_APP_ID`, `CASHFREE_SECRET_KEY`, `CASHFREE_WEBHOOK_SECRET`, `CASHFREE_ENV`, `CASHFREE_MOCK_MODE`, `FCM_*`. |
| `next.config.ts` | `Permissions-Policy: geolocation=()` and Razorpay CSP | Update CSP to Cashfree + Google Identity Services (`https://accounts.google.com`) origins + allow `geolocation=(self)` for web discovery. |
| `worker.ts` & `wrangler.jsonc` | `* * * * *` cron calling `/api/internal/expire-holds` | Expand scheduled jobs: checkout-hold expiry, **15m approval-deadline expiry (+ 100% auto-refund)**, Owner/Manager approval reminders, **30m/10m attendance reminders & 5m auto-cancel**, match reminders, refund retries. |

---

## 2. Target Multi-Vendor Database Schema

### New / Evolved Core Tables
1. **`owners`**: `id`, `account_user_id`, `business_name`, `legal_name`, `status`, `commission_rate_bps` (default `200` = `2%`), `cancelled_commission_bps` (default `0`), `subscription_plan_id` (nullable), `created_by_super_admin_id`, `created_at`.
2. **`sports`**: `id`, `slug` (`cricket` seeded MVP), `name`, `is_active`.
3. **`venues`**: `id`, `owner_id` (FK), `slug` (unique), `name`, `description`, `address`, `city`, `locality`, `lat`, `lng`, `timezone` (default `Asia/Kolkata`), `support_phone`, `photos` (jsonb), `amenities` (jsonb), `rating_avg`, `rating_count`, `status` (`ACTIVE | PAUSED | INACTIVE`), `advance_booking_days`, `slot_step_minutes`, `min_booking_minutes`, `max_booking_minutes`, `late_arrival_grace_minutes`, `reservation_fee_mode` (`MANDATORY | OPTIONAL | NONE`), `reservation_fee_config` (jsonb), `cancel_policy_json` (must be ≥ platform standard), `approval_deadline_minutes` (default `15`), `created_by_super_admin_id`.
4. **`resources`** *(replaces global `grounds`)*: `id`, `venue_id` (FK), `sport_id` (FK), `code`, `name`, `surface_type`, `dimensions`, `amenities` (jsonb), `is_active`, `sort_order`.
5. **`packages`** & **`package_resources`**: `packages` (`id`, `venue_id`, `name`, `description`, `is_whole_venue`, `bundle_multiplier`, `is_active`); `package_resources` (`package_id`, `resource_id`) — defines exact physical resources reserved atomically.
6. **`venue_schedules`** & **`venue_holidays`**: Per-venue operating hours (supporting cross-midnight offsets) and holiday/maintenance overrides.
7. **`pricing_rules`** & **`pricing_history`**: Venue/package/resource-scoped day/peak/weekend/custom rates. Every pricing change inserts an immutable `pricing_history` row (`actor_id`, `previous_json`, `new_json`, `reason`, `created_at`).
8. **`role_assignments`**: Maps `admin_users` to `owners` / `venues` with `role` (`OWNER | MANAGER | STAFF`), `permissions` (jsonb string array of explicit permission keys), `is_active`. Supports **1 Staff → N Venues** and **per-Manager granular grants**.
9. **`bookings`**: Adds `venue_id`, `package_id`, `venue_timezone`, `status` (canonical 13-state enum from [API_CONTRACT.md](API_CONTRACT.md)), `approval_deadline_at`, `approved_by_id`, `approved_at`, `rejected_reason`, `attendance_reminded_30m_at`, `attendance_reminded_10m_at`, `attendance_confirmed_at`, `skip_attendance_reminders`, `reservation_fee_mode`, `reservation_fee_status`, `reservation_fee_paise`, `remaining_due_paise`, `actual_collected_paise`, `collection_status`, `collection_method`, `variance_reason`, `collected_by_id`, `completed_at`, `no_show_at`, `dispute_status`.
10. **`resource_allocations`** *(evolves `ground_allocations`)*: `booking_id`, `resource_id`, `start_at`, `end_at`, `is_active` + **`btree_gist` exclusion constraint**.
11. **`payments`**: Cashfree columns (`cf_order_id`, `cf_payment_id`, `cf_payment_session_id`, `cf_refund_id`, `raw_webhook_event_id`, `refund_amount_paise`, `status`, `late_capture_outcome`).
12. **`financial_ledger`**: Immutable append-only entries (`BOOKING_TOTAL`, `RESERVATION_FEE_PAID`, `REFUND_INITIATED`, `REFUND_COMPLETED`, `FEE_FORFEITED`, `COLLECTION_RECORDED`, `VARIANCE_ADJUSTMENT`, `DISPUTE_ADJUSTMENT`).
13. **`commission_ledger`**: Running owner balance (`ACCRUAL` on actual collected amount, `CANCELLATION_ADJUSTMENT`, `DISPUTE_ADJUSTMENT`, `SETTLEMENT_RECEIVED`).
14. **`receipts`**: Immutable issued receipt snapshot + `customer_ack_status` (`PENDING | ACKNOWLEDGED | DISPUTED`), `acknowledged_at`.
15. **`disputes`**: `booking_id`, `venue_id`, `owner_id`, `customer_id`, `category`, `description`, `status`, `resolution_note`, `resolved_by_super_admin_id`, `resolved_at`.
16. **`reviews`**: `booking_id` (unique FK — guarantees 1 verified review per completed+paid booking), `venue_id`, `customer_id`, `rating` (1–5), `comment`, `created_at`. Updates `venues.rating_avg` & `rating_count` transactionally.
17. **`change_requests`**: Owner requests to change payment arrangement / reservation-fee mode pending Super Admin approval.
18. **`platform_policies`**: Super Admin global min/max bounds, enabled discovery filters, default commission (`2%`), cancelled commission (`0%`), approval deadline (`15m`), attendance timings (`30/10/5m`), free-booking warning/restriction thresholds.
19. **`sessions`** extensions: `auth_kind` (`COOKIE | REFRESH`), `family_id`, `replaced_by_session_id`, `device_name`, `role`.
20. **`users`** extensions: `phone_e164` nullable (for Google-only accounts prior to OTP phone link), `email` (unique lowercase), `google_sub` (unique), `avatar_url`, `auth_provider` (`PHONE_OTP | GOOGLE | BOTH`), `deleted_at`, `warning_count`, `free_booking_restricted_until`.
21. **`device_tokens`**: `subject_type`, `subject_id`, `fcm_token` (unique), `platform`, `app_version`, `last_seen_at`.

---

## 3. JWT & Cookie Dual Authentication (Cloudflare Workers Safe)

Use **`jose`** (Web Crypto API — zero native Node bindings, works cleanly in both Node.js and Cloudflare Workers).
- Separate secret `JWT_SECRET` (≥ 32 random bytes) from `AUTH_SECRET` and `OTP_PEPPER`.
- Access token claims: `{ sub, role, sid, typ: "access", iss: "bookyourplace-api", aud: "bookyourplace-mobile", iat, exp (+15m) }`.
- Refresh rotation:
  - `CUSTOMER`: `90 days` sliding rotation.
  - `STAFF`: `12 hours` shift-based rotation.
  - Reuse of an already-rotated token (`revokedAt != null && replacedBySessionId != null`) revokes the entire `familyId` and returns `401 REFRESH_REUSED`.
- Dual check helper:
  1. If `Authorization: Bearer <jwt>` is present → verify JWT strictly (do **not** fall back to cookie on invalid Bearer).
  2. Otherwise → fall back to existing HttpOnly cookie lookup (web stays intact).
- Mobile role guard on `/api/auth/staff/login`: allow `STAFF` only; reject `OWNER`, `MANAGER`, `SUPER_ADMIN` with `403 MOBILE_ROLE_NOT_ALLOWED`.

---

## 4. Cashfree Adapter & Mandatory Verification Gate

> [!WARNING]
> **Pre-Implementation Blocker (Cashfree Product & Legal Verification):**  
> Before writing live Cashfree settlement logic, verify which Cashfree product matches Bookyourplace's approved venue payment arrangement (e.g., direct venue merchant credentials vs platform collection vs Cashfree Easy Split / marketplace settlement, RBI/PA rules, GST & invoicing). Do **not** assume or implement escrow or platform-custody flows until verified.

`src/lib/cashfree.ts` (using standard `fetch` for Cloudflare Workers compatibility):
- Server creates Cashfree order → returns `cfOrderId`, `paymentSessionId`.
- Raw-body HMAC-SHA256 verification on `x-webhook-signature` + `x-webhook-timestamp` using `timingSafeEqual`.
- **Mandatory workflow rule:**
  - Webhook on `PENDING_PAYMENT` → **`PENDING_APPROVAL`** + fresh `approvalDeadlineAt` (`NOW() + venue.approvalDeadlineMinutes`). **Never `APPROVED`.**
  - Webhook on any invalid state (`PAYMENT_FAILED`, `APPROVAL_EXPIRED`, `REJECTED`, `CANCELLED_BY_CUSTOMER`) → **`REFUND_PENDING`** + initiate **100% Cashfree refund** + notify customer.
- `CASHFREE_MOCK_MODE=true` is hard-blocked when `NODE_ENV === "production"` and `CASHFREE_ENV === "PRODUCTION"`.

---

## 5. QR Payload Signing
- Format: `BYT1:<bookingCode>:<sig12>` where `sig12 = base64url(HMAC-SHA256(QR_SIGNING_SECRET, bookingCode)).slice(0, 12)`.
- Contains **zero PII**. Verified timing-safely inside `POST /api/staff/bookings/lookup`, additionally enforcing that the booking belongs to a venue assigned to that `STAFF` member.

---

## 6. Cron / Scheduled Job Expansion (`worker.ts`)
Extend the existing `* * * * *` scheduled job into idempotent batched tasks (protected by `CRON_SECRET`):
1. Expire overdue `PENDING_PAYMENT` checkouts → `PAYMENT_FAILED` + release allocations.
2. Send Owner/Manager reminders before `approval_deadline_at` (e.g., at 5 min remaining).
3. Expire overdue `PENDING_APPROVAL` requests → `APPROVAL_EXPIRED` + release allocations + **100% refund** (if fee paid) + notify customer.
4. For `APPROVED` bookings with `skip_attendance_reminders == false`:
   - Send `30m` first attendance reminder.
   - Send `10m` final attendance reminder.
   - At `5m` before start with no confirmation → `AUTO_CANCELLED_NO_CONFIRM` + release allocations + apply disclosed fee forfeiture or free-booking warning.
5. Retry pending failed Cashfree refunds (with backoff & Super Admin alert after N retries).
6. Note: Bookings created `< 60m` before start set `skip_attendance_reminders = true` — **approval is still mandatory**.

---

## 7. Required Migration & Verification Tests (`d:\turfbooking`)
- Existing `time`, `pricing`, `validation`, `concurrency` tests updated for multi-venue/package model.
- Package overlap test: 50 parallel requests across `Ground 1` vs `Whole Venue` package → **exactly 1 succeeds**, rest get `409 RESOURCE_CONFLICT`.
- Approval invariant test: Cashfree payment webhook on `PENDING_PAYMENT` **always** lands on `PENDING_APPROVAL`, never `APPROVED`.
- Late webhook test: capture after `APPROVAL_EXPIRED`/`REJECTED` triggers `REFUND_PENDING` + 100% refund, never re-confirms.
- `< 60m` booking test: skips attendance reminders, still requires manual approval.
- Tenant isolation test: Owner A cannot read/mutate Owner B's venue; Manager without `pricing.manage` gets `403`; Staff unassigned to Venue X gets `403`.
- JWT refresh rotation + reuse detection test; `MOBILE_ROLE_NOT_ALLOWED` test for `OWNER`/`MANAGER`/`SUPER_ADMIN`.
- Variance reason test: completing booking with `actualCollectedPaise != remainingDuePaise` without reason returns `422`.
- Commission test: `2%` calculated strictly on `actualCollectedPaise`; cancelled booking accrues `0%`.
- Review gate test: review blocked until `COMPLETED` + payment recorded.
- Account deletion test: blocks active bookings/disputes/unpaid balances; anonymizes PII cleanly otherwise.
- Cloudflare Workers build check (`npm run cf:build`).
