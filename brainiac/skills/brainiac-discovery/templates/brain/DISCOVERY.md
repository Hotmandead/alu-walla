# Discovery

**Playbook lives in the `brainiac-discovery` Cursor skill**, not in this file.

If PRODUCT is empty/`TBD`, architecture Profile is `none yet`, or the human
says “run discovery” / “gather requirements” / “make an ERP”:

1. Follow the **brainiac-discovery** skill (`SKILL.md` → `discovery.md`).
2. Ask 1–2 plain-language questions per turn.
3. Write answers into this folder; tick [REQUIREMENTS.md](./REQUIREMENTS.md).
4. Propose a stack only after D0 stories ([ARCHITECTURE_DEFAULTS.md](./ARCHITECTURE_DEFAULTS.md)), unless they ask early.

Journey statuses: `draft` → `persona-ready` → `client-validated` → `build-ready`.
Feature code needs `build-ready` or a waiver in [STORIES.md](./STORIES.md).
