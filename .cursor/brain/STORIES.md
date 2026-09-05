# Stories — Alu Walla

Acceptance stories for journeys marked `persona-ready` in `FLOWS.md`. Format: As a / I need / So that + Given / When / Then.

**Defaults used (agent; confirm on review):** J2 = invite code; J3 = offline queue then sync; J0 = Google/Facebook for both + Provider default-password bootstrap.

---

## Build gate

| Journey | Stories drafted | Failure covered | Build allowed? |
|---------|-----------------|-----------------|----------------|
| J0 Auth | Yes (S0.1–S0.5) | Auth fail, blocked | No — awaiting human story review + ARCH lock |
| J1 Inventory | Yes (S1.1–S1.4) | Invalid kg | No — same |
| J2 Network | Yes (S2.1–S2.5) | Bad code, already linked | No — same |
| J3 Stall order | Yes (S3.1–S3.5) | No supplier, invalid kg, offline queue | No — same |
| J4–J8 | Not yet | — | No |

**Gate rule:** Do not implement Flutter CRUD for a journey until its stories are human-accepted and Architecture Profile is locked in `DECISIONS.md`.

---

## J0 — Auth & role session

### S0.1 Provider signs in with Google
**As a** Provider  
**I need** to sign in with Google  
**So that** I reach Provider home without a separate password.

- **Given** I have a Google account allowed for Provider  
- **When** I choose Google and complete consent  
- **Then** I am authenticated and land on Provider home  

### S0.2 Stall signs in with Facebook
**As a** Stall owner  
**I need** to sign in with Facebook  
**So that** I reach Stall home with the same app binary.

- **Given** I have a Facebook account allowed for Stall  
- **When** I choose Facebook and complete consent  
- **Then** I am authenticated and land on Stall home  

### S0.3 Provider default-password bootstrap
**As a** Provider  
**I need** a default password bootstrap path  
**So that** I can get in when social login is unavailable for setup.

- **Given** bootstrap credentials are configured for Provider  
- **When** I sign in with phone/email + default password  
- **Then** I reach Provider home and can later link social if offered  

### S0.4 Auth failure stays on login
**As a** user (either role)  
**I need** clear failure when OAuth is cancelled or rejected  
**So that** I am not left in a half-logged-in state.

- **Given** I am on the login screen  
- **When** Google/Facebook fails or I cancel  
- **Then** I remain on login with an error; no role home is shown  

### S0.5 Blocked account cannot enter
**As a** Provider (governance)  
**I need** blocked users stopped at auth  
**So that** archived/blocked accounts cannot operate.

- **Given** my account status is blocked  
- **When** I complete an otherwise valid sign-in  
- **Then** access is denied and I see a blocked message  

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

J4–J8 stories deferred. No Flutter feature implementation from these stories until the build gate clears.
