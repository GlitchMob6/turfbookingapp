# Bookyourplace (BYT) — Security, Multi-Tenancy & Privacy Specification

> **Standards:** OWASP MASVS v2 (L1 + selected L2 payment/auth controls), OWASP API Security Top 10, Google Play User Data & Account Deletion Policies.  
> **Scope:** Flutter Android app (`d:\turfbookingapp`) + existing Next.js 16 REST backend (`d:\turfbooking`).

---

## 1. Multi-Tenant Authorization & RBAC Rules (Non-Negotiable)

Every API route enforces authorization **server-side** — client route guards and hidden buttons are UX only, never security controls.

| Role | Access Boundary | Mandatory Server Check |
|---|---|---|
| `CUSTOMER` | Own profile, bookings, receipts, disputes, reviews, devices | `entity.customerId === auth.subjectId` |
| `OWNER` | Only venues where `venue.ownerId === ownerId` | Strict owner scope on every query & mutation |
| `MANAGER` | Only assigned venues + explicit permission keys | `role_assignments` active check AND `permissions.includes(requiredPerm)` |
| `STAFF` | Only assigned venue(s) + per-staff permission keys | `role_assignments` active check AND `permissions.includes(requiredPerm)` |
| `SUPER_ADMIN` | Platform-wide (web portal ONLY) | HttpOnly cookie + `SUPER_ADMIN` role + optional TOTP |

- **Cross-tenant leak prevention:** Centralize scoped repository helpers (never fetch by raw `id` without tenant filter) and return `403 TENANT_ACCESS_DENIED` / `404` on mismatches.
- **No onboarding-agent role:** Only `SUPER_ADMIN` can create `OWNER` accounts and register `VENUES`.
- **Mobile login restriction:** `POST /api/auth/staff/login` accepts `STAFF` only. `OWNER`, `MANAGER`, and `SUPER_ADMIN` return `403 MOBILE_ROLE_NOT_ALLOWED`.

---

## 2. Threat Model & Mitigations

| Threat | Vector | Mitigation |
|---|---|---|
| **Double-booking across packages** | Concurrent requests for `Ground 1` vs `Whole Venue` | Expand packages to physical `resource_id` rows inside `resource_allocations` guarded by PostgreSQL `btree_gist` exclusion constraint + `Idempotency-Key`. |
| **Bypassing mandatory approval** | Replayed/forged payment callback or `< 60m` booking | State machine strictly transitions `PENDING_PAYMENT → PENDING_APPROVAL` (never `APPROVED`). Webhook verified by HMAC-SHA256. |
| **Late payment confirming expired booking** | Delayed Cashfree webhook after rejection/expiry | Transactional `SELECT ... FOR UPDATE` state guard; invalid states trigger `REFUND_PENDING` + 100% refund, never confirmation. |
| **Price / fee / refund manipulation** | Tampered client request | All prices, reservation fees, refund percentages, remaining due, and 2% commission accruals computed strictly server-side in integer paise. |
| **Commission fraud / hidden cash variance** | Staff recording lower collected amount silently | Changing `actual_collected_paise` from `remaining_due_paise` **requires a mandatory `variance_reason`**, issues a transparent digital receipt to customer, and allows `"Report a problem"` dispute escalation to Owner & Super Admin. |
| **Unverified / fake reviews** | Reviewing without playing/paying | DB unique constraint on `reviews(booking_id)` + server check requiring `status == COMPLETED` and recorded payment. |
| **Token theft / refresh replay** | Rooted device, backup extraction, intercepted token | JWTs/refresh tokens stored ONLY in `flutter_secure_storage` (Android Keystore); cloud backup excluded; `15m` access TTL; refresh rotation with `familyId` reuse detection (`401 REFRESH_REUSED` revokes entire family). |
| **Google ID token spoofing / account takeover** | Forged JWT, wrong audience, unverified email linking | Web Crypto RS256 verification against cached Google JWKS; strict `iss`, `aud`, `exp`, `email_verified === true` checks; Customer-only endpoint; zero client secret; never auto-link on unverified phone claims. |
| **OTP brute force / SMS pumping** | Automated `/auth/otp/*` abuse | CSPRNG 6-digit OTP, HMAC-SHA256 hashed (`OTP_PEPPER`), 5m TTL, max 5 guesses, 60s cooldown, distributed fixed-window Redis rate limits (phone + IP). |
| **QR spoofing / malicious QR** | Forged QR or embedded URL | Compact HMAC-signed payload (`BYT1:<code>:<sig12>`), zero PII inside QR, strict regex parse, timing-safe server check + assigned-venue check. Never launch URLs from QR codes. |
| **MITM / cleartext traffic** | Untrusted Wi-Fi | `staging`/`prod` enforce HTTPS only (`cleartextTrafficPermitted="false"`). Only `dev` allows `10.0.2.2`/`localhost`/`127.0.0.1`. |
| **PII / secret leakage in logs** | `print()`, Crashlytics, verbose Dio logs | Redacted `AppLogger` (disabled in release), scrubbed Crashlytics keys, zero secrets in binary/git. |
| **Web CSRF / header drift** | Cross-origin browser mutations | Preserve `SameSite` cookies + `assertSameOrigin` check; update `next.config.ts` CSP from Razorpay to Cashfree origins; restrict `Permissions-Policy` to `geolocation=(self)` (no camera/mic needed on web). |

---

## 3. Financial Integrity & Immutable Audit Trails

1. **Append-only ledgers:** `financial_ledger`, `commission_ledger`, `pricing_history`, and `audit_logs` are append-only (never UPDATE/DELETE historical amounts). Corrections use explicit adjustment entries with actor, timestamp, and reason.
2. **Idempotency:** Booking creation, payment webhooks (`raw_webhook_event_id`), refunds, and collection recordings require idempotent execution.
3. **Mandatory audit events:** Owner creation, venue registration, pricing updates (`previous`/`new`/`reason`), policy/limit edits, payment-arrangement change requests & approvals, manager/staff permission changes, booking approvals/rejections/cancellations, manual collection variances, refunds, dispute creation & resolution, commission settlements, and account deletions.
4. **Cashfree settlement verification gate:** Do **not** implement escrow, split-settlement, or platform-custody logic until the merchant/settlement arrangement is verified with Cashfree, legal, and accounting. Zero Cashfree secret keys ever leave the server.

---

## 4. Android Hardening & Permissions

- **Backup exclusion:** `allowBackup="false"` or explicit `backup_rules.xml` / `data_extraction_rules.xml` excluding `FlutterSecureStorage` / EncryptedSharedPreferences from cloud backup & device transfer.
- **R8 / ProGuard:** Enable `isMinifyEnabled = true` and `isShrinkResources = true` in release; maintain keep rules for `flutter_cashfree_pg_sdk`, `mobile_scanner` (CameraX/ML Kit), and `firebase_crashlytics`. Smoke-test release APK/AAB end-to-end.
- **Least-privilege permissions:**
  - `INTERNET`, `ACCESS_NETWORK_STATE`
  - `ACCESS_COARSE_LOCATION` / `ACCESS_FINE_LOCATION` *(optional runtime prompt only on Discovery GPS tap — manual city selector works fully without it)*
  - `CAMERA` *(runtime prompt only when Staff opens QR scanner)*
  - `POST_NOTIFICATIONS` *(Android 13+, contextual prompt)*
  - `VIBRATE`
  - `<queries>` declarations for `upi://`, `https://maps.google.com`, `tel:`, `https://wa.me`
- **Deep-link validation:** FCM & App Link routes validated strictly against allowlist regex before calling `go_router`.

---

## 5. Logging & Redaction Rules
**Never log or send to Crashlytics:** JWTs, refresh tokens, `Authorization` headers, OTP codes, passwords, TOTP codes, full phone numbers (mask to `+91 ••••• ••210`), `payment_session_id`, or raw request/response bodies containing PII.

---

## 6. Privacy, Retention & Account Deletion (Google Play Compliance)

### Data Safety Mapping
| Data Type | Collected | Shared With | Purpose | Deletion Behavior |
|---|---|---|---|---|
| Mobile number (`+91`) | Yes (optional at Google login, required before booking/Cashfree) | SMS OTP provider, Cashfree PG | Auth, notifications, UPI checkout | Anonymized on account deletion |
| Google account email / subject / avatar | Optional (Google Sign-In customers only) | Google Identity Services / Credential Manager | Authentication | Anonymized (`email`, `googleSub`, `avatarUrl` cleared) on account deletion |
| Username / display name | Yes | Venue for booking ops | Personalization, check-in | Anonymized on account deletion |
| Location (optional) | Optional | None (discovery query only) | Nearby venue recommendations | Not persisted long-term |
| Payment refs & receipts | Yes | Cashfree PG | Reservation fees, refunds, receipts | Retained anonymized for statutory tax/audit compliance |
| Reviews | Yes (verified only) | Public on venue page | Marketplace trust | Author anonymized on deletion *(open: retention vs removal review)* |
| FCM token | Yes | Firebase Cloud Messaging | Booking/approval/reminder alerts | Deleted on logout & account deletion |
| Camera frames (Staff) | Transient on-device | None | QR check-in scan | Never stored or uploaded |
| Crash diagnostics | Yes (`staging`/`prod`) | Firebase Crashlytics | Stability | Non-PII only |

### Account Deletion Rules
- Accessible **in-app** (`/profile/delete-account`) AND via **public deletion-policy URL** (Play Console requirement).
- **Blocked** if customer has active/future bookings (`PENDING_PAYMENT`, `PENDING_APPROVAL`, `APPROVED`, `ATTENDANCE_CONFIRMED`, `CHECKED_IN`), open disputes, or unpaid financial obligations — UI clearly explains what must be cancelled or settled first.
- When eligible: revoke all sessions & FCM tokens, anonymize `users` & historical `bookings` PII, retain financial/ledger/audit records as legally required. *(Open decision: confirm exact statutory retention period with tax/legal counsel.)*

---

## 7. Pre-Release Security Sign-Off
- [ ] Zero secrets/keystores/prod configs in git history or APK binary.
- [ ] Cross-owner, cross-venue, manager-permission, and staff-permission negative tests pass.
- [ ] `OWNER`, `MANAGER`, `SUPER_ADMIN` blocked on mobile login (`403`).
- [ ] Cashfree webhook rejects invalid/stale signatures; late capture never confirms expired booking.
- [ ] `prod` flavor blocks cleartext HTTP and hard-disables mock payment UI.
- [ ] Release APK/AAB passes R8 smoke test (OTP, Cashfree, QR scan, location optional flow, FCM).
- [ ] Play Console Data Safety, Privacy Policy URL, and Account Deletion URL live & consistent.
