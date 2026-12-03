# Skills Guide

Each skill lives in `skills/<skill-name>/SKILL.md` and follows the standard `SKILL.md` format:

```markdown
---
name: my-skill
description: When and how the agent should use this skill.
---

# Instructions
...
```

## Pack Structure
- **Standalone skills:** `SKILL.md` only (`content-creator-repurposer`, `cuts-pack`, `freelance-client-ops`, `marketing-campaign-builder`, `sales-copy-and-outreach`, `video-editor-reels`, `all-antigravity-skills`).
- **Asset-backed skills:** `SKILL.md` + `references/`, `scripts/`, `assets/`, `examples/`, or `agents/` (`reel-editor`, `youtube-editor`, `unslop`, `reverse-api-engineer`).
- **Multi-skill packs:** `SKILL.md` master index + `skills/<sub-skill>/SKILL.md` (`omniroute` with 46 sub-skills, `crm-release` with 36 sub-skills).
