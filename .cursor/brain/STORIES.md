# Stories — Alu Walla

Acceptance stories for journeys marked `persona-ready` in `FLOWS.md`. Format: As a / I need / So that + Given / When / Then.

**Defaults used (confirm on review):** J2 = invite code; J3 = offline queue then sync; J0 = **email + password**; Providers **operator-provisioned** on sale; Stalls **self-register** with **15-day trial** then pay; Google/Facebook deferred.

---

## Build gate

| Journey | Stories drafted | Failure covered | Build allowed? |
|---------|-----------------|-----------------|----------------|
| J0 Auth / provision / trial | Yes (S0.1–S0.10) | Bad creds, blocked, no Provider self-signup, trial expired | No — awaiting human story review + ARCH lock |
| J1 Inventory | Yes (S1.1–S1.4) | Invalid kg | No — same |
| J2 Network | Yes (S2.1–S2.5) | Bad code, already linked | No — same |
| J3 Stall order | Yes (S3.1–S3.5) | No supplier, invalid kg, offline queue | No — same |
| J4–J9 | Not yet | — | No |

**Gate rule:** Do not implement Flutter CRUD for a journey until its stories are human-accepted and Architecture Profile is locked in `DECISIONS.md`.

---

## J0 — Auth, provisioning & stall trial gate

**Scope:** Email + password. Platform operator creates Providers on software sale. Stalls self-register and get a 15-day trial, then paywall. Google / Facebook out of scope.

### S0.1 Provider signs in with email
**As a** Provider  
**I need** to sign in with email and password  
**So that** I reach Provider home after my account was set up at sale.

- **Given** a Platform operator has provisioned my active Provider account with email and password  
- **When** I submit valid email and password  
- **Then** I am authenticated and land on Provider home  

### S0.2 Stall signs in with email (trial or paid)
**As a** Stall owner  
**I need** to sign in with email and password  
**So that** I reach Stall home while my trial is active or I am paid up.

- **Given** I have a Stall account that is within the 15-day trial or has an active paid status  
- **When** I submit valid email and password  
- **Then** I am authenticated and land on Stall home  

### S0.3 Invalid credentials stay on login
**As a** user (either role)  
**I need** clear failure when email or password is wrong  
**So that** I am not left in a half-logged-in state.

- **Given** I am on the login screen  
- **When** I submit an unknown email or incorrect password  
- **Then** I remain on login with an error; no role home is shown  

### S0.4 Empty or malformed email rejected
**As a** user (either role)  
**I need** invalid email input blocked before submit  
**So that** junk credentials never hit auth.

- **Given** I am on the login screen  
- **When** I leave email blank or enter a malformed email  
- **Then** submit is rejected with a validation message; no session is created  

### S0.5 Blocked account cannot enter
**As a** Platform operator / Provider (governance)  
**I need** blocked users stopped at auth  
**So that** blocked accounts cannot operate.

- **Given** my account status is blocked  
- **When** I complete an otherwise valid email/password sign-in  
- **Then** access is denied and I see a blocked message  

### S0.6 Platform operator provisions Provider on software sale
**As a** Platform operator (product owner)  
**I need** privileged create of a Provider account when I sell the software  
**So that** only paying/sold Providers get Provider access.

- **Given** I am authenticated with platform-operator privilege  
- **When** I create a Provider with email and initial password (or invite-to-set-password)  
- **Then** that Provider can sign in and reach Provider home; the account is marked as operator-provisioned  

### S0.7 Provider cannot self-register in the app
**As a** Platform operator  
**I need** the app to offer no Provider self-signup  
**So that** Provider seats stay tied to software sale.

- **Given** I am on the public register / sign-up path  
- **When** I attempt to create an account  
- **Then** I can only register as a Stall (or am directed to contact sales for Provider); no Provider role is created via self-serve  

### S0.8 Stall self-registers and starts 15-day trial
**As a** Stall owner  
**I need** to register myself with email and password  
**So that** I can try the product without waiting for sales.

- **Given** I am new and choose Stall registration  
- **When** I submit a valid email, password, and required profile fields  
- **Then** a Stall account is created, a **15-day trial** starts, and I land on Stall home (trial active)  

### S0.9 Stall mid-trial can use the product
**As a** Stall owner  
**I need** full trial access for 15 days  
**So that** I can evaluate ordering and linking before paying.

- **Given** my Stall trial started less than 15 days ago and I am not blocked  
- **When** I use Stall features in scope for trial  
- **Then** access is allowed and I can see remaining trial time (or clear trial status)  

### S0.10 Trial ended — Stall asked to pay
**As a** Stall owner  
**I need** a clear pay prompt when the 15-day trial ends  
**So that** I know how to continue on the platform.

- **Given** my Stall trial has expired and I am not on a paid plan  
- **When** I sign in or open a gated Stall action  
- **Then** I am shown a pay / subscribe prompt and cannot continue full Stall use until payment succeeds (exact hard vs soft lock TBD in J9)  

---

## J1 — Provider inventory

### S1.1 Set kg on hand
**As a** Provider  
**I need** to set potato kg available  
**So that** stalls order against real supply.

- **Given** I am signed in as Provider  
- **When** I enter a valid positive kg and save  
- **Then** inventory shows the new kg and it is stored locally (synced when online)  

### S1.2 Adjust existing inventory
**As a** Provider  
**I need** to increase or decrease on-hand kg  
**So that** receipts and corrections stay accurate.

- **Given** inventory already has a kg value  
- **When** I adjust by a valid delta and save  
- **Then** the displayed kg matches the adjustment  

### S1.3 Reject invalid kg
**As a** Provider  
**I need** invalid kg blocked  
**So that** bad data never enters inventory.

- **Given** I am editing inventory  
- **When** I enter zero, negative, or non-numeric kg  
- **Then** save is rejected with a validation message; prior kg unchanged  

### S1.4 Offline local write
**As a** Provider  
**I need** inventory edits while offline  
**So that** warehouse updates are not blocked by signal.

- **Given** the device is offline  
- **When** I save a valid kg change  
- **Then** local Isar reflects the change and a sync pending state is visible until online  

---

## J2 — Network (invite code)

### S2.1 Provider shares invite code
**As a** Provider  
**I need** an invite code for my network  
**So that** stalls can link to me as their fixed supplier.

- **Given** I am signed in as Provider  
- **When** I open network / invite  
- **Then** I see a shareable invite code (and can refresh/regenerate per product rules once locked)  

### S2.2 Stall joins via Provider code
**As a** Stall owner  
**I need** to enter the Provider’s invite code  
**So that** my stall is linked to that supplier.

- **Given** I am signed in as Stall with no supplier  
- **When** I submit a valid Provider invite code  
- **Then** my fixed supplier is that Provider and network shows the link  

### S2.3 Provider adds stall via stall code
**As a** Provider  
**I need** to add a stall using the stall’s code  
**So that** I can complete linking when I initiate.

- **Given** a Stall has a join/add code and no supplier  
- **When** I enter that code from Provider network  
- **Then** the stall appears in my network with me as supplier  

### S2.4 Invalid or expired code
**As a** Stall owner  
**I need** bad codes rejected  
**So that** I do not attach to the wrong supplier.

- **Given** I enter an invalid or expired invite code  
- **When** I submit  
- **Then** linking fails with a clear error; supplier remains unset  

### S2.5 Already linked stall
**As a** Stall owner  
**I need** a second link attempt blocked  
**So that** my fixed supplier does not silently change.

- **Given** my stall already has a fixed supplier  
- **When** I try another invite code  
- **Then** the app refuses and explains I am already linked  

---

## J3 — Stall order (kg)

### S3.1 Place order online
**As a** Stall owner  
**I need** to order kg from my supplier  
**So that** restock is a digital trail instead of WhatsApp.

- **Given** I am linked to a Provider and online  
- **When** I submit a valid positive kg order  
- **Then** the order is created, visible in my trail, and synced to SoR for the Provider  

### S3.2 Offline order queued
**As a** Stall owner  
**I need** to place an order while offline  
**So that** weak signal does not stop restock requests.

- **Given** I am linked and the device is offline  
- **When** I submit a valid kg order  
- **Then** the order is stored locally as queued; when online it syncs and status updates  

### S3.3 Invalid kg rejected
**As a** Stall owner  
**I need** invalid kg blocked  
**So that** junk orders never queue or sync.

- **Given** I am on the order screen  
- **When** I enter zero, negative, or non-numeric kg  
- **Then** submit is rejected; no order or queue entry is created  

### S3.4 No supplier — cannot order
**As a** Stall owner  
**I need** ordering blocked until linked  
**So that** orders always have a fixed Provider.

- **Given** my stall has no linked supplier  
- **When** I open or try to submit an order  
- **Then** I am guided to link via invite code; no order is created  

### S3.5 Queued order visible until sync
**As a** Stall owner  
**I need** to see queued vs synced state  
**So that** I know the Provider has not yet received the request.

- **Given** I placed an order while offline  
- **When** I view my order trail before sync completes  
- **Then** the order shows a queued/pending-sync state; after successful sync it shows as submitted  

---

## Out of scope this pass

J4–J9 stories deferred (including payment-rail depth). No Flutter feature implementation from these stories until the build gate clears.
