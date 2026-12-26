# Bookyourplace (BYT) — Design System & UX Specification

> **Brand:** **Bookyourplace (BYT)**  
> **Visual Direction:** Modern sports-tech — premium, trustworthy, athletic (NOT gaming-inspired).  
> **Palette:** Deep Navy / Charcoal + Electric Lime Green accents.  
> **Theme Mode:** **Light-first** default with full **Dark Mode** support (`System` / `Light` / `Dark`).  
> **Typography:** `Manrope` (headings, hero, CTAs) + `Inter` (body, labels, tabular numbers).

---

## 1. Color Tokens

### Brand Accents
| Token | Hex | Usage |
|---|---|---|
| `navy950` | `#0B1220` | Dark-mode canvas, splash, hero overlays |
| `navy900` | `#0F172A` | Primary text (light), dark card headers, **text ON electric lime** |
| `navy800` | `#1E293B` | Dark secondary surfaces |
| `lime400` | `#A3E635` | Electric lime primary CTA (dark mode) & accent highlights |
| `lime500` | `#84CC16` | Electric lime primary CTA fill (light mode — ALWAYS with `#0F172A` text) |
| `lime600` | `#65A30D` | Active borders & focus rings |
| `lime700` | `#4D7C0F` | **Accessible lime text/links on light backgrounds** (≥ 4.6:1 contrast) |
| `lime800` | `#3F6212` | Text on pale lime tint chips (`#ECFCCB`) |

> [!IMPORTANT]
> **WCAG Contrast Rule:** Never place white text on `#A3E635` / `#84CC16`. Electric lime CTAs ALWAYS use **`#0F172A` Deep Navy** text (> 11:1 contrast).

### Surfaces & Text
| Role | Light | Dark |
|---|---|---|
| Background canvas | `#F4F6F9` | `#0B1220` |
| Card surface | `#FFFFFF` | `#111B2E` |
| Elevated sheet / sticky bar | `#FFFFFF` | `#162238` |
| Border / divider | `#E2E8F0` | `#24324B` |
| Primary text | `#0F172A` | `#F8FAFC` |
| Secondary text | `#475569` | `#94A3B8` |
| Muted text | `#94A3B8` | `#475569` |

### Semantic Status Tokens *(Always icon + label, never color alone!)*
| Status | Light (Fill / Border / Text) | Dark (Fill / Border / Text) | Cue |
|---|---|---|---|
| `AVAILABLE` | `#F7FEE7` / `#BEF264` / `#3F6212` | `#1A2E05` / `#4D7C0F` / `#BEF264` | Price (`₹400`) |
| `SELECTED` | `#84CC16` / `#0F172A` / `#0F172A` | `#A3E635` / `#FFFFFF` / `#0F172A` | Checkmark + range |
| `PENDING_PAYMENT` | `#FEF9C3` / `#EAB308` / `#854D0E` | `#422006` / `#CA8A04` / `#FDE047` | Credit-card + `"Paying"` |
| `PENDING_APPROVAL` | `#EFF6FF` / `#60A5FA` / `#1E40AF` | `#172554` / `#3B82F6` / `#93C5FD` | Hourglass + `"Awaiting approval"` |
| `APPROVED` / `BOOKED` | `#DCFCE7` / `#4ADE80` / `#166534` | `#052E16` / `#22C55E` / `#86EFAC` | Check-circle + `"Confirmed"` / `"Booked"` |
| `ATTENDANCE_CONFIRMED` | `#ECFCCB` / `#84CC16` / `#3F6212` | `#1A2E05` / `#A3E635` / `#BEF264` | Verified badge + `"Attending"` |
| `REJECTED` / `BLOCKED` | `#FFE4E6` / `#FDA4AF` / `#9F1239` | `#4C0519` / `#E11D48` / `#FDA4AF` | X / Wrench + label |
| `APPROVAL_EXPIRED` / `CANCELLED` | `#F1F5F9` / `#CBD5E1` / `#475569` | `#1E293B` / `#334155` / `#94A3B8` | Clock-off / Cancel |
| `DISPUTED` | `#FFF7ED` / `#FB923C` / `#9A3412` | `#431407` / `#EA580C` / `#FDBA74` | Alert triangle + `"Disputed"` |
| `PAST` | `#F1F5F9` / `#E2E8F0` / `#94A3B8` | `#0F172A` / `#1E293B` / `#475569` | Muted `"Past"` |

---

## 2. Typography & Spacing

Bundle `Manrope` (`600`, `700`, `800`) and `Inter` (`400`, `500`, `600`, `700`) in `assets/fonts/`.

| Token | Font | Size / Line-Height | Weight | Usage |
|---|---|---|---|---|
| `displayLarge` | Manrope | `28 / 34` | 800 | Hero headline, confirmed pass header |
| `headlineMedium` | Manrope | `22 / 28` | 700 | Screen titles, sheet titles |
| `titleLarge` | Manrope | `18 / 24` | 700 | Venue card name, booking code |
| `titleMedium` | Inter | `16 / 22` | 600 | Primary CTAs, section headings |
| `bodyMedium` | Inter | `14 / 20` | 400 | Copy, policies, receipt lines |
| `labelMedium` | Inter | `12 / 16` | 600 | Status badges, rating pill |
| `labelSmall` | Inter | `11 / 14` | 500 | Slot meta, `"Updated 8s ago"`, timezone label |
| `numeric` | Inter | Any | 600–700 | `tabularFigures` for INR prices, countdowns, times |

- **Spacing:** `4 dp` grid (`16 dp` standard horizontal screen margin).
- **Radii:** Buttons/inputs `14 dp`, cards `18 dp`, slot tiles `10 dp`, pills `999 dp`, bottom sheets `24 dp` top.
- **Touch targets:** Minimum **`48 × 48 dp`**.

---

## 3. Core Screen & Component Patterns

### 3.1 Multi-Venue Discovery Home (Guest & Customer)
- **Top location header:** Current city/locality pill (uses GPS when granted, manual city selector fallback with zero nagging when denied).
- **Search bar + Map toggle pill:** Search venues/localities; toggle seamlessly between **List** and **Map**.
- **Filter chip bar (server-driven):** Render only filters enabled by Super Admin (`Price`, `Date`, `Availability`, `Distance`, `Rating`, `Amenities`, `Sports`, `Hours`). Default sort badge: **`Highest Rated`**.
- **Venue Card:** Crisp real sports photo, rating pill (`★ 4.8 (124)`), venue name, locality + distance, sport chips (`Cricket`), amenities row, starting hourly rate (`From ₹800/hr` tabular), and `Book / Request` affordance.

### 3.2 Venue Detail & Package Availability
- Hero photo carousel, verified rating summary, address + **Directions** / **Call** buttons, venue timezone note (shown prominently if device timezone differs from venue timezone).
- Clear **Policies Card:** *"Manual approval required (~15 min)"*, **Reservation Fee mode** (`Mandatory` / `Optional` / `Free`), **Cancellation Refund Schedule** (`>24h: 100%`, `4–24h: 50%`, `<4h: 0%`), and late-arrival grace period.
- **Package / Resource Picker:** Cards clearly showing which physical resources each package locks (e.g., `"Single Ground"`, `"Combo: Pitch 1 + Pitch 2"`, `"Whole Venue"`).
- **Date Strip + Slot Timeline:** Venue-configured operating hours, grouped cleanly (Morning / Afternoon / Evening / Late Night when applicable), `15s` polling indicator, pull-to-refresh, sticky deep-navy bottom bar showing total quote, fee preview (deducted from final bill!), and lime **`Request Booking`** CTA.

### 3.3 Request Checkout & Approval Status Screen
- Transparent **Postpaid Breakdown Card:**
  - Booking total: `₹1,000`
  - Reservation fee now (if required or chosen): `− ₹200`
  - **Remaining payable at venue after play:** **`₹800`**
- Mandatory notice before submitting: *"Your booking is confirmed once the venue owner or manager approves it (usually within 15 min). If rejected or unanswered, any reservation fee is refunded 100%."*
- **`PENDING_APPROVAL` Card:** Calm hourglass indicator, live countdown (`14:32 left`), clear **"Cancel for 100% refund"** option, and reassuring copy that the slot is held while awaiting approval.
- **Attendance Confirmation Card (when approved & inside 30m/10m window):** Prominent **`Confirm I'm Attending`** lime CTA alongside cancellation warning (`auto-cancels 5m before start if unconfirmed`).

### 3.4 QR Booking Pass, Digital Receipt & Disputes
- **QR Pass Card:** Always places the QR matrix inside a crisp **white quiet-zone box** (even in dark mode so venue scanners read instantly), Booking Code, Venue Name, Package & physical resource codes, local venue date/time, payment summary, **Offline copy** badge when disconnected, and **Share** / **Directions** / **Cancel** actions.
- **Digital Receipt Screen:** Itemized final bill (`Original Total`, `Reservation Fee Deducted`, `Remaining Due`, `Actual Collected`, `Method`, `Variance Reason` if any), followed by two unmistakable actions:
  - **`Everything correct`** (acknowledges receipt)
  - **`Report a problem`** (opens formal dispute form, flags financial record, explains Owner & BYT Super Admin review).
- **Verified Review Card:** Unlocked ONLY on eligible `COMPLETED` + paid bookings (1–5 stars + comment).

### 3.5 Venue Staff Mobile Experience (`STAFF` role only)
- **Assigned Venue Switcher** in top app bar (if staff is assigned to > 1 venue).
- **Permission-gated UI:** Hide or clearly disable actions the staff member does not have permission for (server enforces too!).
- **Bottom Nav:** `Today` | `Scan QR` (if permitted) | `Bookings` | `Profile`.
- **QR Scanner HUD:** Rounded electric-lime corner viewfinder, torch toggle, bottom **`Enter Booking Code Manually`** pill.
- **Complete & Record Collection Sheet:** Pre-fills `Remaining Due` (`total − reservation fee paid`); editing `Actual Collected` to a different value dynamically reveals a **required `Variance Reason`** text field before submission is enabled.

### 3.6 Web Portal Note (Owner, Manager, Super Admin)
Web portals share the same **Bookyourplace (BYT)** brand identity, navy + electric lime accents, `Manrope`/`Inter` typography, light-first tables/cards, explicit status pills, and clear audit/approval queues (e.g. Owner/Manager Approval Inbox with live countdown timers, Super Admin Disputes & Commission Ledger).

---

## 4. Motion, Haptics & Accessibility
- Transitions: `180ms` quick state changes, `260ms` modal sheets (`Curves.easeOutCubic`). Respect `MediaQuery.disableAnimations`.
- Haptics: `selectionClick` on slot/package picks, `mediumImpact` on QR scan success / attendance confirm, `heavyImpact` on invalid QR or `409 RESOURCE_CONFLICT`.
- Support system font scaling (`1.3×+`) without clipped fixed-height boxes; support phone widths `360 dp` to small tablets.
