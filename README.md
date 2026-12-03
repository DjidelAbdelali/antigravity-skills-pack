# Antigravity Skills & Agents Pack

A ready-to-use collection of **13 skill packs (95+ skills with sub-skills)** and agent configurations for **Antigravity** and **Claude Code**.

## Architecture

```text
antigravity-skills-pack/
├── README.md
├── install.ps1                    # Windows PowerShell installer
├── install.sh                     # macOS / Linux installer
└── skills/
    ├── all-antigravity-skills/
    │   └── SKILL.md               # Master index of all skills
    ├── content-creator-repurposer/
    │   └── SKILL.md
    ├── crm-release/
    │   ├── SKILL.md
    │   └── skills/                # 36 full-stack skills (NestJS, Prisma, React, shadcn, AI SDK...)
    ├── cuts-pack/
    │   └── SKILL.md               # 20+ vertical motion-graphics effects
    ├── freelance-client-ops/
    │   └── SKILL.md
    ├── marketing-campaign-builder/
    │   └── SKILL.md
    ├── omniroute/
    │   ├── SKILL.md
    │   └── skills/                # 46 AI gateway & routing skills (cli-*, omni-*)
    ├── reel-editor/
    │   ├── SKILL.md
    │   ├── assets/
    │   ├── examples/
    │   ├── references/
    │   └── scripts/
    ├── reverse-api-engineer/
    │   ├── SKILL.md
    │   └── references/
    ├── sales-copy-and-outreach/
    │   └── SKILL.md
    ├── unslop/
    │   ├── SKILL.md
    │   ├── agents/
    │   ├── references/
    │   └── scripts/
    ├── video-editor-reels/
    │   └── SKILL.md
    └── youtube-editor/
        ├── SKILL.md
        ├── assets/
        ├── references/
        └── scripts/
```

## Quick Install

### Windows (PowerShell)
```powershell
git clone https://github.com/DjidelAbdelali/antigravity-skills-pack.git
cd antigravity-skills-pack
.\install.ps1
```

### macOS / Linux
```bash
git clone https://github.com/DjidelAbdelali/antigravity-skills-pack.git
cd antigravity-skills-pack
chmod +x install.sh && ./install.sh
```

This installs all skills into:
- `~/.gemini/config/skills/` (Antigravity)
- `~/.claude/skills/` (Claude Code)

## Included Skills & Agents

### Video & Content Creation
- `cuts-pack` — Vertical Reels & Shorts with 20+ code-rendered motion effects
- `reel-editor` — Talking-head Reels, TikToks & Shorts editor
- `video-editor-reels` — Dynamic short-form video editing
- `youtube-editor` — Long-form `1920x1080` YouTube editing pipeline
- `content-creator-repurposer` — Multi-platform content repurposing

### Marketing, Business & UI
- `marketing-campaign-builder` — Campaign planning and structuring
- `sales-copy-and-outreach` — Sales copy and outreach workflows
- `freelance-client-ops` — Freelance client management
- `unslop` — UI polish and redesign (React, Tailwind, HTML/CSS) + `agents/openai.yaml`

### Technical Packs & Open-Source Credits
- `omniroute` — Universal AI gateway & 46-skill catalog (`cheaper-inference/OmniRoute`)
- `crm-release` — Twenty/CRM 36-skill engineering pack
- `reverse-api-engineer` — Private HTTP API reverse-engineering to typed clients
- `all-antigravity-skills` — Master index of all installed skills
