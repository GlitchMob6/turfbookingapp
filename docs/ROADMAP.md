# Bookyourplace (BYT) — Phased Roadmap

> **Strategy:** Deliver **Bookyourplace (BYT)** in verified vertical slices on top of the **existing Next.js 16 backend (`d:\turfbooking`)** and new **Flutter Android app (`d:\turfbookingapp`)**. No application code begins until Phase 0 blockers are cleared.

```mermaid
flowchart LR
    P0["Phase 0: Blockers & Env"] --> P1["Phase 1: Marketplace Schema & Core"]
    P1 --> P2["Phase 2: Auth, Cashfree, Cron & APIs"]
    P2 --> P3["Phase 3: Web Portals (Owner/Manager/Admin)"]
    P0 --> P4["Phase 4: Flutter Foundation"]
    P2 --> P5["Phase 5: Flutter Customer Experience"]
    P4 --> P5
    P5 --> P6["Phase 6: Flutter Staff Experience"]
    P3 --> P7["Phase 7: Hardening, QA & Release"]
    P6 --> P7
```

---

## Phase 0 — Pre-Implementation Verification & Environment Setup
- **Commercial/Legal Blocker:** Verify **Cashfree** merchant/settlement product for Bookyourplace's approved venue payment arrangement (do NOT start live settlement coding until confirmed).
- **Confirm open product items** listed in [PRD.md](PRD.md) Section 13 (attendance semantics validation, no-show commission default, retention period, production domain/package ID/legal URLs).
- **Fix local Android toolchain** (flagged by `flutter doctor -v`):
  - Install Android Studio `cmdline-tools`, ensure `ANDROID_HOME` is set, run `flutter doctor --android-licenses`, verify emulator or USB device.
- **Exit Criteria:** Written Cashfree settlement sign-off; `flutter doctor` clean for Android toolchain; target `dev`/`staging`/`prod` hosting confirmed.

---

## Phase 1 — Backend Marketplace Foundation (`d:\turfbooking`)
- Evolve Drizzle schema from single-arena to multi-vendor (`owners`, `venues`, `sports`, `resources`, `packages`, `package_resources`, `venue_schedules`, `venue_holidays`, `pricing_rules`, `pricing_history`, `role_assignments`, `platform_policies`, `change_requests`, `financial_ledger`, `commission_ledger`, `receipts`, `disputes`, `reviews`, `device_tokens`, `sessions` rotation fields, `users` deletion/warning fields).
- Update `btree_gist` exclusion constraint to **`resource_allocations(resource_id, tstzrange)`**.
- Seed `cricket` MVP sport + sample multi-venue dev fixture (2 owners, 3 venues, mixed packages & whole-venue combo).
- Parameterize `time.ts`, `pricing.ts`, and `cache.ts` by `venue.timezone` and `venueId`.
- **Exit Criteria:** Migrations run cleanly on PostgreSQL + PGlite; 50x parallel package overlap test proves zero double-bookings across `Ground 1` vs `Whole Venue`.

---

## Phase 2 — Backend Auth, Cashfree, Cron & Marketplace APIs (`d:\turfbooking`)
- Add `jose` JWT access (`15m`) + rotating refresh tokens (`90d` Customer / `12h` Staff) with reuse detection; preserve HttpOnly web cookies.
- Enforce centralized multi-tenant RBAC guards (`OWNER`, `MANAGER` explicit perms, `STAFF` multi-venue perms, `SUPER_ADMIN` web-only) + `403 MOBILE_ROLE_NOT_ALLOWED`.
- Build `src/lib/cashfree.ts` + `/api/webhooks/cashfree` (strictly `PENDING_PAYMENT → PENDING_APPROVAL`, never `APPROVED`; late capture always triggers 100% refund; `CASHFREE_MOCK_MODE` dev-only).
- Build **manual approval**, **rejection/expiry (100% refund)**, **cancellation refund tiers (`>24h 100%`, `4–24h 50%`, `<4h 0%`)**, **attendance reminders (`30m/10m/5m`, skip `<60m` without bypassing approval)**, **completion + collection variance (mandatory reason)**, **2% commission ledger**, **digital receipts**, **disputes**, **discovery (GPS/manual/filters/highest-rated)**, **verified reviews**, **QR signing (`BYT1:`)**, **FCM HTTP v1**, and **`DELETE /api/auth/account`**.
- Expand `worker.ts` cron for all expiry/reminder/refund-retry tasks.
- Update `next.config.ts` CSP (Cashfree) and `Permissions-Policy` (`geolocation=(self)`).
- **Exit Criteria:** Full backend `vitest` suite (including tenant isolation, approval invariant, late webhook, variance reason, 2% commission, review gate, and account deletion tests) passes + `npm run cf:build` succeeds.

---

## Phase 3 — Web Portals (`d:\turfbooking`)
- **Super Admin Web Portal:** Create owners & register venues, configure global min/max limits & enabled discovery filters, approve payment-arrangement change requests, manage disputes & authorized refunds, view/settle owner commission balances, audit logs.
- **Owner Web Portal:** Multi-venue switcher, resources/packages/schedules/holidays/pricing (+ pricing history), policy settings within platform bounds, Manager granular permission assignment, Staff multi-venue assignment, Approval Inbox (with countdown timers), financial ledger & commission balance, change requests.
- **Manager Web Portal:** Permission-gated Approval Inbox & assigned venue ops.
- **Customer Web:** Updated multi-venue discovery, manual approval UX, receipts, disputes, verified reviews.
- **Exit Criteria:** Owner can register/configure a multi-resource package, approve/reject requests, assign a restricted Manager & multi-venue Staff, and resolve flow end-to-end with Super Admin.

---

## Phase 4 — Flutter Foundation (`d:\turfbookingapp`)
- Scaffold Flutter Android project with `dev`/`staging`/`prod` flavors and `--dart-define-from-file`.
- Implement `core/` (Navy + Electric Lime theme light/dark, `Manrope`/`Inter`, `Dio` + single-flight `AuthInterceptor`, `flutter_secure_storage`, `go_router` role guards, `VenueTimezone` helper, `MoneyFormatter`, redacted `AppLogger`).
- Build `features/config/` (`GET /api/config`) and `features/auth/` (OTP login, username, silent session restore, discreet Staff login, `MOBILE_ROLE_NOT_ALLOWED` screen, logout, switch-role confirm).
- **Exit Criteria:** `flutter analyze` and `flutter test` pass (including concurrent `401` single-flight refresh and route guard tests); dev flavor boots on Android emulator/device.

---

## Phase 5 — Flutter Customer Experience (`d:\turfbookingapp`)
- **Discovery:** Optional GPS + manual city/locality selector, search, map view, Super Admin-controlled filters, highest-rated default sort.
- **Venue Detail & Booking Request:** Photos, policies, package/resource picker, slot timeline (`15s` polling + pull-to-refresh + resume + `409` recovery), server quote, postpaid bill breakdown (fee deducted!).
- **Cashfree & Approval UX:** `flutter_cashfree_pg_sdk` (+ `dev` mock mode), `PENDING_APPROVAL` countdown screen, cancel for 100% refund.
- **My Bookings & Native Polish:** Attendance confirmation (`30m`/`10m`), QR booking pass (`qr_flutter`, offline encrypted cache, WhatsApp/share sheet), Maps directions & call, FCM push notifications + deep links, cancellation refund preview.
- **Receipts, Disputes, Reviews & Compliance:** Digital receipt screen (`"Everything correct"` / `"Report a problem"`), verified review submission, Profile, **Delete Account** flow, legal URLs, Crashlytics.
- **Exit Criteria:** End-to-end customer journey passes on Android device (including airplane-mode cached QR pass, denied location fallback, late-payment refund state, and blocked/allowed account deletion).

---

## Phase 6 — Flutter Venue Staff Experience (`d:\turfbookingapp`)
- Assigned venue switcher (multi-venue staff), permission-gated navigation/buttons.
- Operational bookings board (`15s` polling) + **Camera QR Check-In Scanner** (`mobile_scanner`) + manual booking code fallback.
- Booking action sheet: Check-In, **Complete + Record Actual Collection** (mandatory variance reason field when `actual != remainingDue`), No-Show recording.
- **Exit Criteria:** Staff restricted to assigned venue & granted permissions; QR check-in < 3s; collection variance updates customer digital receipt & 2% commission accrual cleanly.

---

## Phase 7 — Security Hardening, QA & Play Store Release
- Enable R8/ProGuard minify + shrinkResources; verify release APK/AAB for Cashfree, QR scanner, Secure Storage, and optional GPS.
- Enforce HTTPS-only `network_security_config.xml` (`staging`/`prod`) & Android backup exclusions.
- Execute full QA matrix in [RELEASE_AND_QA.md](RELEASE_AND_QA.md) (including multi-tenant negative security tests).
- Upload signed `prod` AAB to Play Console Internal Testing track with Data Safety form, Privacy Policy URL, Account Deletion URL, and reviewer access instructions.
- **Exit Criteria:** Zero blocker/high issues; ≥ 99.5% crash-free rate on internal testing before staged production rollout (`10% → 50% → 100%`).

---

## Recommended Focus Order
1. Clear **Phase 0** (Cashfree verification + Android `cmdline-tools`).
2. Complete **Phase 1 & Phase 2** (backend marketplace core & tests) before mobile integration so contracts are solid.
3. Build **Phase 3 (Web Owner/Manager/Admin minimums)** in parallel with **Phase 4 (Flutter Foundation)** so requests can be approved during mobile testing.
4. Complete **Phase 5 → Phase 6 → Phase 7**.
