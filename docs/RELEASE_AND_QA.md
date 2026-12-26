# Bookyourplace (BYT) — Environment Setup, QA Matrix & Release Guide

> **Local Environment Snapshot (verified 2026-12-26):**
> - **Flutter:** `3.47.9` (stable), **Dart:** `3.13.7`, **Git:** `2.49.0` ✅
> - **Android SDK:** `36.0.0` (`C:\Users\pushk\AppData\Local\Android\sdk`, Emulator `37.2.13.0`)
> - **Action Required Before Android Builds:**
>   1. Install **`cmdline-tools`** in Android Studio SDK Manager.
>   2. Set `ANDROID_HOME` if missing (`C:\Users\pushk\AppData\Local\Android\sdk`).
>   3. Run `flutter doctor --android-licenses` and accept all licenses.
>   4. Boot an Android emulator (API 34–36) or attach a physical device with USB debugging.

---

## 1. Flavor Commands *(after Phase 4 scaffolding)*

```powershell
# Dev (local Next.js backend via 10.0.2.2:3000; Cashfree sandbox/mock only in dev)
flutter run --flavor dev --dart-define-from-file=env/dev.json

# Staging (HTTPS only, Crashlytics on, Cashfree Sandbox)
flutter build appbundle --release --flavor staging --dart-define-from-file=env/staging.json

# Production (HTTPS only, R8 on, Cashfree Production, mock hard-disabled)
flutter build appbundle --release --flavor prod --dart-define-from-file=env/prod.json
```
*(Physical device USB debugging: use `adb reverse tcp:3000 tcp:3000` with `http://127.0.0.1:3000` in dev.)*

---

## 2. Signing & Keystore Setup
1. Generate upload keystore **outside git** (e.g., `byt-upload.jks`).
2. Create gitignored `android/key.properties`.
3. Enable **Google Play App Signing**; back up upload key & credentials securely.
4. Register Play App Signing SHA-1 / SHA-256 in Firebase (FCM/Crashlytics) and Cashfree if required.

---

## 3. Automated Test Pyramid

### Backend (`d:\turfbooking` — `vitest`)
- **Schema & concurrency:** 50x parallel bookings across `Ground 1` vs `Whole Venue` package → exactly 1 succeeds, 49 get `409 RESOURCE_CONFLICT`.
- **Mandatory approval:** Cashfree webhook on `PENDING_PAYMENT` lands on `PENDING_APPROVAL` (never `APPROVED`).
- **Late payment webhook:** Capture arriving after `APPROVAL_EXPIRED` / `REJECTED` / `CANCELLED_BY_CUSTOMER` triggers `REFUND_PENDING` + 100% refund.
- **Approval expiry:** Unanswered request expires at configured deadline (`15m` default), releases hold, triggers 100% refund.
- **Attendance reminders:** `30m`/`10m` reminders fire; no response at `5m` triggers `AUTO_CANCELLED_NO_CONFIRM`; `< 60m` booking skips reminders while **still requiring approval**.
- **Refund tiers:** Pending approval / Rejected / Expired / Venue cancelled = `100%`; Customer `>24h` = `100%`, `4–24h` = `50%`, `<4h` = `0%`.
- **Multi-tenant RBAC:** Owner A blocked from Owner B; Manager missing permission blocked (`403`); Staff unassigned to venue blocked (`403`); `OWNER`/`MANAGER`/`SUPER_ADMIN` blocked on mobile login (`403 MOBILE_ROLE_NOT_ALLOWED`).
- **Collection, receipt & commission:** Variance without reason returns `422`; `2%` commission accrues on `actual_collected_paise` (NOT quoted total); cancelled booking accrues `0%`.
- **Disputes & reviews:** `"Report a problem"` flags `DISPUTED`; review blocked unless `COMPLETED` + payment recorded (1 per booking).
- **Auth & deletion:** Refresh rotation + reuse detection revokes family; `DELETE /api/auth/account` blocks active bookings/disputes/unpaid balances, anonymizes PII when eligible.
- **Edge build:** `npm run cf:build` succeeds.

### Flutter (`d:\turfbookingapp` — `flutter_test` + `integration_test`)
- **Unit:** `VenueTimezone` cross-midnight math (including non-IST device), `MoneyFormatter` (integer paise), `QrPayloadParser` (`BYT1:`), refund preview display helper.
- **Auth/Network:** Single-flight `AuthInterceptor` (4 parallel `401`s → 1 refresh), `REFRESH_REUSED` wipe, `409 RESOURCE_CONFLICT` mapping, `MOBILE_ROLE_NOT_ALLOWED` redirect.
- **Widget:** Discovery (GPS denied → manual city fallback, filter bar, highest-rated default), package selector, approval countdown card, postpaid bill breakdown (`total - fee = remaining`), attendance confirm CTA, receipt `"Everything correct"` / `"Report a problem"`, Staff variance-reason enforcement, Light/Dark contrast & `1.3×` text scaling.
- **CI commands:** `flutter analyze`, `flutter test`, `dart format --output=none --set-exit-if-changed lib test`.

---

## 4. End-to-End Manual QA Matrix

### A. Discovery & Guest Experience
- [ ] Browse venues, details, availability, prices, and ratings without logging in.
- [ ] Deny GPS permission → manual city/locality selector works smoothly with zero repeated nag dialogs.
- [ ] Search + map view + filters (only Super Admin-enabled filters appear) + default sort is **highest-rated first**.
- [ ] Verify non-IST device timezone displays venue-local time with timezone indicator.

### B. Booking Request, Approval & Payments
- [ ] Submit free reservation (where allowed) → enters `PENDING_APPROVAL` (`15m` countdown), NOT `APPROVED`.
- [ ] Submit booking with mandatory or optional Cashfree reservation fee → `PENDING_PAYMENT` → paid → enters **`PENDING_APPROVAL`** (NOT `APPROVED`!).
- [ ] Confirm reservation fee is **deducted** from final bill (`₹1,000 − ₹200 = ₹800 remaining`).
- [ ] Owner/Manager receives reminder before deadline; approves → customer notified & gets QR pass.
- [ ] Reject or let `15m` deadline expire → hold released + **100% refund** initiated + customer notified.
- [ ] Customer cancels while `PENDING_APPROVAL` → **100% refund**.
- [ ] Delayed Cashfree mock webhook after expiry → never confirms booking; triggers **100% refund** & notification.
- [ ] Package overlap test: request `Ground 1` while `Whole Venue` is pending/approved → `409 RESOURCE_CONFLICT`, availability refreshes cleanly.
- [ ] Booking `< 60m` before start skips attendance reminders, **still requires manual approval**.
- [ ] Release `prod` build has no mock payment UI reachable.

### C. Attendance, Cancellations & Refunds
- [ ] `30m` & `10m` attendance reminders arrive; tapping `Confirm I'm Attending` sets `ATTENDANCE_CONFIRMED` (no extra charge, no 2nd approval).
- [ ] Ignoring reminders auto-cancels at `5m` before start (`AUTO_CANCELLED_NO_CONFIRM`); applies disclosed fee forfeiture or free-booking warning.
- [ ] Customer cancellation refunds match `>24h: 100%`, `4–24h: 50%`, `<4h: 0%`; venue cannot configure weaker policy.

### D. Postpaid Collection, Receipts, Disputes & Reviews
- [ ] Staff checks in via **Camera QR scanner** (< 3s, works on dark-mode player phone) and via manual booking code fallback.
- [ ] Staff completes booking and enters `actualCollectedPaise == remainingDuePaise` → digital receipt sent.
- [ ] Staff enters different amount → blocked until mandatory `varianceReason` entered → receipt clearly displays reason.
- [ ] Commission balance updates by **2% of actual collected amount** (cancelled = `0%`).
- [ ] Customer taps `"Everything correct"` → receipt acknowledged.
- [ ] Customer taps `"Report a problem"` → dispute created, `collectionStatus = DISPUTED`, Owner & Super Admin notified, Super Admin resolves with audit entry.
- [ ] Customer can submit review ONLY after `COMPLETED` + payment recorded; second review or unverified booking blocked.

### E. Auth, Multi-Venue Staff, Offline & Compliance
- [ ] Returning Customer stays logged in across app restarts (`15m` access / `90d` rotating refresh).
- [ ] Staff stays logged in across shift (`12h` rotating refresh), can switch assigned venues, cannot view unassigned venues or forbidden actions.
- [ ] `OWNER`, `MANAGER`, and `SUPER_ADMIN` rejected cleanly on mobile (`403 MOBILE_ROLE_NOT_ALLOWED`).
- [ ] Airplane mode still shows cached upcoming QR pass with `"Offline copy"` banner.
- [ ] Share Pass (WhatsApp/share sheet), Directions (Maps), and Call Venue work.
- [ ] Account Deletion blocks when active booking/dispute/unpaid obligation exists; succeeds when eligible, anonymizes PII, clears local vault/cache/FCM token.
- [ ] Tampered QR string rejected cleanly without opening URLs.

---

## 5. Play Store Submission Checklist
- [ ] Signed `prod` AAB uploaded to **Internal Testing** track first; R8 pre-launch report clean.
- [ ] Store listing: **Bookyourplace (BYT)** branding, icon, feature graphic, light + dark screenshots (discovery, venue detail, booking approval, QR pass, receipt).
- [ ] Data Safety form aligned with [SECURITY.md](SECURITY.md) Section 6.
- [ ] Live HTTPS **Privacy Policy URL**, **Terms URL**, and **Public Account Deletion URL**.
- [ ] Google Play reviewer access instructions provided (test OTP account / guidance).
- [ ] Staged rollout `10% → 50% → 100%` monitoring Crashlytics (≥ 99.5% crash-free).
