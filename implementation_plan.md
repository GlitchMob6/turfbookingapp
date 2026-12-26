# Bookyourplace (BYT) — Reconciled Marketplace Implementation Plan

> **Replaces:** Previous single-arena "GreenPitch Arena" (3 turfs / 6 grounds, Razorpay, auto-confirm) implementation plan.  
> **Scope:** Unified implementation strategy covering **Bookyourplace (BYT)** across the existing Next.js 16 backend/web repo (`d:\turfbooking`) and the Flutter Android app (`d:\turfbookingapp`).  
> **Status:** Documentation baseline finalized (no feature code written yet).

---

## 1. Strategic Architecture Summary

```text
Bookyourplace (BYT)
  ├── Existing Next.js 16 Backend + Web Portal (d:\turfbooking)
  │     ├── Public Customer Web & Discovery (Guest + Customer)
  │     ├── Web Portals: Owner (multi-venue), Manager (permissioned), Super Admin (platform)
  │     ├── REST API (cookie auth for web + Bearer JWT for mobile)
  │     ├── PostgreSQL + btree_gist (production) / PGlite (local dev) via Drizzle ORM
  │     ├── Upstash Redis (fixed-window rate limits + short-TTL cache, in-memory fallback)
  │     ├── Cashfree PG adapter (server sessions + HMAC webhooks + refunds)
  │     ├── Cloudflare OpenNext + Worker Cron (approvals, reminders, holds, refunds)
  │     └── SMS OTP Adapter (mock / MSG91 / Twilio) + FCM HTTP v1 push sender
  │
  └── Flutter Android App (d:\turfbookingapp) — Android-first (minSdk 24+)
        ├── Feature-first Clean Architecture + Riverpod + go_router + Dio + freezed
        ├── Customer Mode (discovery, request/approve flow, Cashfree fee, attendance, QR pass, receipts, disputes, reviews)
        └── Venue Staff Mode (assigned venues, permission-gated QR check-in, collections w/ variance reason, no-show)
```

> **Framework Decision:** **Keep the existing Next.js 16 backend in `d:\turfbooking`.** Do NOT rebuild in NestJS, Express, or another framework.

---

## 2. Verified Current State of Both Repositories

### `d:\turfbooking` (Verified 2026-12-26)
- **Framework:** Next.js `16.5.3`, React `19.1.0`, TypeScript `5.8.3`, Tailwind CSS v4.
- **Database:** Drizzle ORM `0.45.4` supporting PostgreSQL (`postgres`, `prepare: false`, Cloudflare Hyperdrive ready) and local `PGlite` (`@electric-sql/pglite` at `./.data/pglite`).
- **Concurrency constraint:** `drizzle/0001_gist_and_indexes.sql` already defines `no_overlapping_active_allocations` using `btree_gist` on `ground_allocations`.
- **Auth & Crypto:** Cookie-based opaque sessions (`gp_user_session`, `gp_admin_session`), `scrypt` passwords, HMAC-SHA256 tokens/OTPs, `otplib` TOTP, `timingSafeEqual`.
- **Cache & Rate Limit:** Upstash Redis REST pipeline (note: current `rate-limit.ts` is **fixed-window** with in-memory fallback).
- **Payments:** Currently implements **Razorpay** (`src/lib/razorpay.ts`, `/api/webhooks/razorpay`, CSP headers in `next.config.ts`) — must add/migrate to **Cashfree PG**.
- **Hosting & Cron:** Cloudflare OpenNext (`@opennextjs/cloudflare`, `wrangler.jsonc`, `worker.ts`) with `* * * * *` cron calling `/api/internal/expire-holds`.
- **Current Data Model Gap:** Currently models a single arena (`turfs` → `grounds`, fixed `05:30–01:30` `Asia/Kolkata`, `USER` / `STAFF` / `SUPER_ADMIN` roles, auto-confirm on payment/`PAY_AT_TURF`, no packages, no owners/venues, no manual approval queue, no attendance reminders, no receipts/disputes, no commission ledger, no reviews, no `device_tokens`, no account deletion).
- **Web Headers Gap:** `next.config.ts` currently blocks `geolocation=()` in `Permissions-Policy` and allows Razorpay CSP origins — update for Cashfree + optional GPS discovery.

### `d:\turfbookingapp` (Verified 2026-12-26)
- Contains documentation only (`AGENTS.md`, `implementation_plan.md`, `docs/*.md`). No Flutter `lib/` / `android/` project scaffolded yet.
- Local toolchain: Flutter `3.47.9`, Dart `3.13.7`, Git `2.49.0`, Android SDK `36.0.0`.
- **Environment prerequisite:** Install Android `cmdline-tools` and run `flutter doctor --android-licenses`.

---

## 3. Core Reconciled Business Decisions (Summary Matrix)

| Domain Area | Reconciled Bookyourplace (BYT) Decision |
|---|---|
| Product & Hierarchy | Multi-vendor marketplace: `BYT → Owner → Multiple Venues → Physical Resources` + configurable `Packages` (incl. whole venue). MVP sport: **Cricket**. |
| Roles | `CUSTOMER`, `OWNER`, `MANAGER` (explicit permissions), `STAFF` (multi-venue + configurable permissions), `SUPER_ADMIN` (web-only). No onboarding-agent role. |
| Mobile Scope | `CUSTOMER` + `STAFF` only on Flutter Android. `OWNER`, `MANAGER`, `SUPER_ADMIN` stay on Web Portal in MVP. |
| Approval Rule | **Every booking requires manual Owner/Manager approval.** Payment or `< 60m` lead time never bypasses approval. Default deadline: **15 min** (Super Admin configurable). |
| Payment Model | **Postpaid** default + optional/mandatory/free **reservation fee** deducted from final bill (`remaining = total - fee_paid`). Gateway: **Cashfree**. |
| Late Payment Webhook | Never auto-confirms an expired/rejected/cancelled request; triggers safe reconciliation + **100% refund**. |
| Attendance Reminders | `30m` first reminder, `10m` final reminder, auto-cancel `5m` before start if no response. Skipped for bookings made `< 60m` before start (approval still required!). |
| Cancellation & Refunds | Pending approval / Rejected / Approval Expired / Venue Cancelled = **100%**. Customer: `> 24h` = **100%**, `4–24h` = **50%**, `< 4h` = **0%**. Venues may be more generous, never weaker. |
| Receipts & Disputes | Staff marks `COMPLETED` + records actual collected (mandatory reason on variance) → digital receipt → Customer clicks `"Everything correct"` or `"Report a problem"` (formal dispute, notifies Owner + Super Admin, Super Admin resolves). |
| Commission | **2% platform commission** on **actual collected amount** (default `0%` on cancelled); running Owner balance settled periodically; optional subscription plans. |
| Discovery & Reviews | Guest browsing; optional GPS + manual city/locality; search + map; Super Admin-controlled filters; **default sort: highest-rated first**. Reviews **only** after completed & paid booking. |
| Auth & Persistence | Customer: `+91` OTP (`15m` JWT + `90d` rotating refresh). Staff: email/password (`15m` JWT + `12h` rotating refresh). Web keeps HttpOnly cookies. |
| Account Deletion | In-app flow + public policy URL. Blocks if active/future bookings, disputes, or unpaid obligations exist. Anonymizes PII; retains financial/audit records. |

---

## 4. Target Execution Order

Detailed milestones, dependencies, and exit criteria live in [docs/ROADMAP.md](docs/ROADMAP.md):

1. **Resolve Pre-Implementation Blockers:** Verify Cashfree merchant/settlement product & legal requirements; fix Android `cmdline-tools` & SDK licenses.
2. **Phase 1 — Backend Marketplace Foundation (`d:\turfbooking`):** Multi-tenant schema migration (`owners`, `venues`, `sports`, `resources`, `packages`, `package_resources`, `venue_schedules`, `pricing_history`, `role_assignments`, `bookings` approval/attendance lifecycle, `financial_ledger`, `commission_ledger`, `receipts`, `disputes`, `reviews`, `device_tokens`, `sessions` rotation). Preserve existing `btree_gist` atomic guarantee on `resource_allocations`.
3. **Phase 2 — Backend Auth, Cashfree, Cron & API Surface:** `jose` JWT + rotating refresh + reuse detection (keeping web cookies), multi-tenant RBAC guards, Cashfree order/webhook/refund adapter (removing auto-confirm!), approval expiry + attendance reminder cron, FCM sender, digital receipts, disputes, discovery & reviews APIs.
4. **Phase 3 — Web Portal Role Surfaces (`d:\turfbooking`):** Super Admin onboarding/limits/disputes/commission/filter control, Owner multi-venue/package/policy/pricing/permission portal, Manager permission-gated approval & ops portal.
5. **Phase 4 — Flutter Foundation & Design System (`d:\turfbookingapp`):** Scaffold flavors (`dev`/`staging`/`prod`), Clean Architecture core, theme, Dio single-flight refresh, `go_router` role guards, `GET /api/config`.
6. **Phase 5 — Flutter Customer Experience:** Discovery (GPS/manual/map/filters/ratings), venue detail, package/resource booking request, Cashfree reservation fee + approval countdown, attendance confirmation, QR offline/shareable passes, receipts, disputes, verified reviews, Delete Account.
7. **Phase 6 — Flutter Venue Staff Experience:** Multi-venue selector, permission-gated QR check-in scanner + manual lookup, booking ops, completion + actual collection entry (mandatory variance reason), no-show recording.
8. **Phase 7 — Security Hardening, QA & Play Store Release:** R8/ProGuard verification, HTTPS-only `network_security_config`, full automated + concurrency + multi-tenant security matrix, Play Console Data Safety & internal testing AAB rollout.

---

## 5. Key Risks & Mitigations

| Risk | Mitigation |
|---|---|
| Cashfree settlement/merchant model mismatch | **Gate live settlement coding** behind explicit product/legal/Cashfree onboarding sign-off. |
| Cross-owner / cross-venue data leakage | Enforce tenant scoping in centralized DB query helpers + automated cross-tenant RBAC tests. |
| Package overlap double-booking | Always expand packages to underlying `resource_id` rows inside `resource_allocations` guarded by `btree_gist`. |
| Late payment webhook confirming expired request | State-machine guard inside `SELECT ... FOR UPDATE` transaction; late capture strictly triggers `REFUND_PENDING` + 100% refund. |
| R8 stripping Cashfree / ML Kit / Secure Storage | Verify real **release** APK/AAB in Phase 7 with explicit ProGuard keep rules. |
| Cloudflare Workers compatibility | Use `jose` (Web Crypto) & `fetch`-based Cashfree/FCM HTTP v1 APIs (no native Node bindings). |

---

## 6. Document Index
- [AGENTS.md](AGENTS.md)
- [docs/PRD.md](docs/PRD.md)
- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
- [docs/API_CONTRACT.md](docs/API_CONTRACT.md)
- [docs/BACKEND_ADAPTER_SPEC.md](docs/BACKEND_ADAPTER_SPEC.md)
- [docs/DESIGN_SYSTEM.md](docs/DESIGN_SYSTEM.md)
- [docs/SECURITY.md](docs/SECURITY.md)
- [docs/ROADMAP.md](docs/ROADMAP.md)
- [docs/RELEASE_AND_QA.md](docs/RELEASE_AND_QA.md)
