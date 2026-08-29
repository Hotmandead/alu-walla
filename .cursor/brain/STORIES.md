# Stories — Alu Walla

Acceptance stories for journeys in `FLOWS.md`. Format: As a / I need / So that + Given / When / Then.

**Locked defaults (2026-08-28):** Email + password; operator web portal for Provider sale; temp password + forced change; Stall 15-day trial then pay; unpaid Stall read-only; Provider staff members free; no in-app Stall↔Provider comms; limited stall PII for Provider.

---

## Build gate

| Journey | Stories | Status | Build allowed? |
|---------|---------|--------|----------------|
| J0 Auth / provision / gates | S0.1–S0.13, S-OP.1–S-OP.3 | `story-locked` | No — **ARCH Profile still unlocked** |
| J1 Inventory | S1.1–S1.5 | `story-locked` | No — same |
| J2 Network | S2.1–S2.6 | `story-locked` | No — same |
| J3 Order | S3.1–S3.6 | `story-locked` | No — same |
| J4 Dispatch | S4.1–S4.3 | `story-locked` | No — same |
| J5 Receive / penalty | S5.1–S5.3 | `story-locked` | No — same (penalty rule TBD) |
| J6 Tracking | S6.1–S6.2 | `story-locked` | No — same |
| J9 Paywall | S9.1–S9.3 | `story-locked` | No — same (payment rails TBD) |
| J10 Finances | Draft only | `draft` | No |
| J7–J8 | Not yet | `draft` | No |

**Gate rule:** Stories for J0–J6 + J9 are human-accepted. Flutter CRUD still blocked until Architecture Profile is locked in `DECISIONS.md`.

---

## Operator — web portal (J0)

### S-OP.1 Sell yearly bundle and create org
**As a** platform operator  
**I need** to create a Provider org when I sell the yearly bundle  
**So that** only paying suppliers get access.

- **Given** I am authenticated in the **web portal**  
- **When** I create a Provider org with owner email and **temp password**  
- **Then** the Provider account exists with **year subscription start** and `mustChangePassword=true`  

### S-OP.2 Issue login credentials
**As a** platform operator  
**I need** to give the supplier email + temp password at sale  
**So that** they can first-login on mobile.

- **Given** a new Provider org was created  
- **When** I hand off credentials to the supplier  
- **Then** they can sign in on the customer app but must change password first  

### S-OP.3 No operator UI in customer app
**As a** platform operator  
**I need** operator tools only in the web portal  
**So that** the mobile APK stays simple and secure.

- **Given** a user installs the customer Flutter app  
- **When** they browse all screens without operator credentials  
- **Then** no operator provisioning or billing admin UI is present  

---

## J0 — Auth, provisioning, trial & pay gates

### S0.1 Provider forced password change on first login
**As a** Provider  
**I need** to change my temp password before using the app  
**So that** my account is secure after operator setup.

- **Given** I sign in with operator-issued temp password and `mustChangePassword=true`  
- **When** I submit valid new password (meets policy)  
- **Then** password is updated and I reach Provider home; flag cleared  

### S0.2 Provider signs in (after password changed)
**As a** Provider  
**I need** to sign in with email and password  
**So that** I reach Provider home.

- **Given** my account is active, year not lapsed, and temp password already changed  
- **When** I submit valid credentials  
- **Then** I land on Provider home  

### S0.3 Stall signs in (trial or paid)
**As a** Stall owner  
**I need** to sign in with email and password  
**So that** I reach Stall home with correct write/read access.

- **Given** I am within trial or on paid plan (or read-only if expired)  
- **When** I submit valid credentials  
- **Then** I land on Stall home with access matching my subscription state  

### S0.4 Invalid credentials stay on login
**As a** user (either role)  
**I need** clear failure on wrong email/password  
**So that** I am not half-logged-in.

- **Given** I am on login  
- **When** credentials are wrong  
- **Then** I stay on login with error  

### S0.5 Blocked account denied
**As a** user  
**I need** blocked status enforced at login  
**So that** blocked accounts cannot operate.

- **Given** my status is blocked  
- **When** I sign in with otherwise valid credentials  
- **Then** access is denied with message  

### S0.6 Provider cannot self-register
**As a** platform operator  
**I need** no Provider self-signup in the app  
**So that** suppliers come only from sales.

- **Given** I am on public registration  
- **When** I attempt signup  
- **Then** only Stall registration is offered; Provider directed to contact sales  

### S0.7 Stall self-register starts trial
**As a** Stall owner  
**I need** to register with email and password  
**So that** I can try the product.

- **Given** I am new  
- **When** I complete Stall registration  
- **Then** account is created, **15-day trial** starts, I land on Stall home  

### S0.8 Stall mid-trial full write access
**As a** Stall owner on trial  
**I need** full write access for 15 days  
**So that** I can evaluate ordering and approvals.

- **Given** trial active  
- **When** I use Stall features  
- **Then** writes are allowed and trial status is visible  

### S0.9 Stall trial expired — read-only
**As a** Stall owner past trial without payment  
**I need** read-only access to cached data on device  
**So that** I can review history but must pay to act.

- **Given** trial expired and not paid  
- **When** I sign in or use the app  
- **Then** I may **read** local cached data only; **all writes blocked** (orders, approvals, edits, sync mutations)  
- **And** I see pay prompt  

### S0.10 Provider year lapsed — no dispatch writes
**As a** Provider with expired year subscription  
**I need** write access to dispatch/network blocked until renewal  
**So that** subscription is enforced.

- **Given** my bundled year expired without renewal  
- **When** I attempt dispatch or network mutations  
- **Then** action is blocked and renewal prompt shown  

### S0.11 Provider invites staff member (free)
**As a** Provider owner  
**I need** to invite staff helpers  
**So that** my team uses the app without extra subscription.

- **Given** I am active Provider owner  
- **When** I invite a staff email with member role  
- **Then** member can sign in under my org without separate payment  

### S0.12 No free Stall staff
**As a** Stall owner  
**I need** no free member invites  
**So that** only my paid account covers stall access.

- **Given** I am Stall owner  
- **When** I look for staff invite  
- **Then** member invite is not offered (or only Provider has this feature)  

### S0.13 No in-app Stall↔Provider messaging
**As a** Stall or Provider  
**I need** no chat/call/message feature between us in the app  
**So that** comms stay outside; app handles structured ops only.

- **Given** I am linked to a stall/supplier  
- **When** I browse the app  
- **Then** no messaging, call, or chat UI exists between roles  

---

## J1 — Provider inventory

### S1.1 View total inventory
**As a** Provider  
**I need** to see total inventory by potato type and kg  
**So that** I know what I can supply.

- **Given** I am on Provider home  
- **When** I open inventory  
- **Then** I see types and kg on hand  

### S1.2 Set / adjust kg
**As a** Provider  
**I need** to update kg per type  
**So that** stalls order against real stock.

- **Given** I edit inventory  
- **When** I save valid positive kg  
- **Then** inventory updates locally and syncs when online  

### S1.3 Reject invalid kg
**As a** Provider  
**I need** invalid values blocked  
**So that** bad data never enters inventory.

- **Given** I enter zero, negative, or non-numeric kg  
- **When** I save  
- **Then** save rejected with message  

### S1.4 Offline inventory write
**As a** Provider offline  
**I need** local inventory save  
**So that** signal loss does not block updates.

- **Given** device offline  
- **When** I save valid inventory  
- **Then** Isar updates and sync pending shown  

### S1.5 Stall sees orderable types only
**As a** Stall owner  
**I need** to see only potato types my supplier offers with stock  
**So that** ordering is simple.

- **Given** I am linked and trial/paid for writes  
- **When** I open order screen  
- **Then** I see available types (not full supplier inventory admin view)  

---

## J2 — Network (invite code, limited PII)

### S2.1 Provider shares invite code
**As a** Provider  
**I need** a shareable invite code  
**So that** stalls link to my network.

- **Given** I open network  
- **When** I view invite  
- **Then** I see shareable code  

### S2.2 Stall joins via code
**As a** Stall owner  
**I need** to enter Provider invite code  
**So that** I have a fixed supplier.

- **Given** no supplier yet  
- **When** I submit valid code  
- **Then** I am linked to that Provider  

### S2.3 Provider sees N stalls — limited info
**As a** Provider  
**I need** to see linked stalls needing delivery  
**So that** I can dispatch without bypass-enabling contact data.

- **Given** I have linked stalls  
- **When** I open my stall list  
- **Then** I see stall name / delivery area / order need — **not** phone or WhatsApp  

### S2.4 Invalid code rejected
**As a** Stall owner  
**I need** bad codes rejected  
**So that** I do not link wrong supplier.

- **Given** invalid or expired code  
- **When** I submit  
- **Then** link fails with error  

### S2.5 Already linked blocked
**As a** Stall owner  
**I need** second link blocked  
**So that** supplier does not silently change.

- **Given** already linked  
- **When** I try another code  
- **Then** app refuses with explanation  

### S2.6 Provider adds stall via stall code
**As a** Provider  
**I need** to add stall by their code  
**So that** I can initiate linking.

- **Given** stall has join code and no supplier  
- **When** I enter code  
- **Then** stall appears in my network  

---

## J3 — Stall order

### S3.1 Place order (potato type + kg)
**As a** Stall owner  
**I need** to order from available types  
**So that** restock is digital not WhatsApp.

- **Given** linked, paid/trial write access, online  
- **When** I submit valid order  
- **Then** order created and visible in trail  

### S3.2 Offline order queued
**As a** Stall owner offline  
**I need** order queued locally  
**So that** weak signal does not block restock.

- **Given** offline and write access  
- **When** I submit valid order  
- **Then** order queued; syncs when online  

### S3.3 Invalid order rejected
**As a** Stall owner  
**I need** invalid kg blocked  
**So that** junk orders never created.

- **Given** invalid kg  
- **When** I submit  
- **Then** rejected; no order  

### S3.4 No supplier — cannot order
**As a** Stall owner  
**I need** ordering blocked until linked  
**So that** every order has a supplier.

- **Given** no supplier  
- **When** I try to order  
- **Then** guided to link; no order  

### S3.5 Read-only cannot order
**As a** Stall owner read-only (unpaid)  
**I need** order blocked  
**So that** payment is enforced.

- **Given** trial expired unpaid  
- **When** I try to order  
- **Then** blocked with pay prompt  

### S3.6 Queued state visible
**As a** Stall owner  
**I need** queued vs synced visible  
**So that** I know supplier received request.

- **Given** offline order placed  
- **When** I view trail before sync  
- **Then** queued/pending-sync shown  

---

## J4 — Provider dispatch

### S4.1 View incoming orders
**As a** Provider  
**I need** incoming order inbox  
**So that** I know what to fulfill.

- **Given** stalls have placed orders  
- **When** I open dispatch  
- **Then** I see pending orders  

### S4.2 Mark dispatched / out for delivery
**As a** Provider  
**I need** to update dispatch status  
**So that** stalls can track.

- **Given** a confirmed order  
- **When** I mark dispatched  
- **Then** stall sees status update  

### S4.3 Year lapsed blocks dispatch write
**As a** Provider with lapsed year  
**I need** dispatch mutations blocked  
**So that** renewal is enforced.

- **Given** subscription lapsed  
- **When** I try to dispatch  
- **Then** blocked with renewal prompt  

---

## J5 — Goods received & dispatch penalty

### S5.1 Stall approves goods received
**As a** Stall owner  
**I need** to approve delivery against dispatch record  
**So that** receipt is confirmed on platform.

- **Given** delivery marked delivered and I have write access  
- **When** I approve goods received  
- **Then** order moves to completed/approved state  

### S5.2 Read-only cannot approve
**As a** Stall owner read-only  
**I need** approval blocked  
**So that** unpaid stalls cannot complete workflow.

- **Given** trial expired unpaid  
- **When** I try to approve receipt  
- **Then** blocked with pay prompt  

### S5.3 Dispatch penalized if not approved
**As a** Provider  
**I need** dispatch penalized when stall does not approve received goods  
**So that** receipt confirmation is incentivized.

- **Given** delivery completed but stall has not approved within policy window (TBD)  
- **When** penalty rule applies  
- **Then** dispatch record flagged/penalized per locked rule once defined  

---

## J6 — Order tracking

### S6.1 Stall sees order status trail
**As a** Stall owner  
**I need** status screen for my orders  
**So that** I know progress without calling supplier.

- **Given** I have orders  
- **When** I open tracking  
- **Then** I see placed → dispatched → delivered → pending approval → complete  

### S6.2 Provider sees same trail
**As a** Provider  
**I need** order status on my side  
**So that** I reconcile fulfillment.

- **Given** network orders exist  
- **When** I view order detail  
- **Then** I see matching status trail  

---

## J9 — Paywall

### S9.1 Stall pays after trial
**As a** Stall owner  
**I need** to pay via local methods after trial  
**So that** I regain write access.

- **Given** trial expired  
- **When** I complete payment (JazzCash/EasyPaisa/bank — TBD)  
- **Then** write access restored  

### S9.2 Provider renews after bundled year
**As a** Provider  
**I need** to renew yearly subscription  
**So that** dispatch access continues.

- **Given** year near expiry or lapsed  
- **When** I complete renewal  
- **Then** write access to dispatch/network restored  

### S9.3 Operator records Provider sale year
**As a** platform operator  
**I need** subscription start/end on org create/renew  
**So that** gates enforce correctly.

- **Given** sale or renewal in web portal  
- **When** I save  
- **Then** Provider `subscriptionEndsAt` updated  

---

## J10 — Stall finances (draft)

### S-FIN.1 Finances screen
**As a** Stall owner  
**I need** a finances screen for my stall money  
**So that** I manage cash flow separate from ordering.

- **Given** I am paid/trial Stall  
- **When** I open finances  
- **Then** I see stall financial summary (detail TBD in J10 lock)  

---

## Out of scope until story lock + ARCH lock

J7–J8 stories; payment processor integration detail; dispatch penalty exact rule; J10 finances depth; Flutter CRUD implementation.
