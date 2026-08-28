# ERP path (B-S10)

**When:** Human asks to make / build an **ERP**, mill / factory / ops system, or
similar (“complete operations software”, “business ERP”).

```mermaid
flowchart LR
  ask[User_asks_ERP] --> ref[Read_erp_md_and_optional_loomlogic]
  ref --> themes[Seed_question_themes]
  themes --> disc[Run_discovery_1_2_Qs]
  disc --> name[Name_journeys_for_user_domain]
  name --> stories[D0_stories]
  stories --> arch[Propose_stack]
```

## Agent steps

1. Read this file. If the workspace has `brainiac/instances/loomlogic/`, skim it
   for **structure** (PRODUCT, FLOWS status gate, MODULES Core / packs / add-ons,
   DECISIONS boundaries, REQUIREMENTS, CLIENT conflict parking) — not domain copy.
2. Run the normal [discovery.md](discovery.md) interview. Ask **1–2** questions
   at a time; write answers into **this** project’s `.cursor/brain/`.
3. **Do not** copy Yarn / Weave / Dye / bales / greige into the new product
   unless the user is building a textile mill system.
4. Propose journeys **analogous** to this shape, renamed for their industry:
   - J0 — Login / roles / visibility
   - J1 — Setup masters enough to run a day
   - J2 — Commercial order → confirmed
   - J3+ — Domain ops (receive → process → QC → pack → dispatch / inventory)
5. Suggest **Core vs optional packs vs later add-ons**. Defer Analytics and AI
   assistant until the ops golden path is journey-ready.
6. Still **B-S9**: D0 stories before stack lock (unless they ask to suggest stack
   early). Then follow [architecture.md](architecture.md).

## Question themes

Use these themes (adapt wording; do not dump as a long quiz):

| Theme | Example ask |
|-------|-------------|
| Industry / north star | What operations must the ERP cover day one? |
| Deploy | On-prem single site vs hosted multi-tenant? |
| Devices | Browser only, or floor tablets/phones too? |
| Scale | Roughly how many people will use it? |
| Success metric | What does “complete enough ops ERP” exclude for later (analytics, AI, accounting)? |
| Backup | Prefer automatic scheduled backups with no routine IT clicks? |
| Roles | Park final role/nav matrix until a client meeting, or lock now? |
| Workaround | What do they use today (Excel, WhatsApp, paper)? |

## Anti-patterns

- Pasting a reference product’s FLOWS/STORIES verbatim into a different industry
- Skipping interview because “the reference already answered”
- Proposing multi-tenant SaaS when they said on-prem single site (or the reverse)
- Building Analytics/AI before the operational golden path is journey-ready
