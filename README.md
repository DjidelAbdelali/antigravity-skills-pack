<div align="center">

# Antigravity Skills & Agents Pack

**One repository. 13 skill packs · 95+ total skills · Antigravity & Claude Code ready.**

[![Antigravity](https://img.shields.io/badge/Antigravity-Ready-e5ac82?style=for-the-badge&labelColor=20211c)](https://github.com/DjidelAbdelali/antigravity-skills-pack)
[![Claude Code](https://img.shields.io/badge/Claude_Code-Compatible-e5ac82?style=for-the-badge&labelColor=20211c)](https://github.com/DjidelAbdelali/antigravity-skills-pack)
[![Skills](https://img.shields.io/badge/Skills-95%2B-e5ac82?style=for-the-badge&labelColor=20211c)](#skills-catalog)
[![Zero Secrets](https://img.shields.io/badge/Secrets-None-e5ac82?style=for-the-badge&labelColor=20211c)](#quick-install)

*Curated skills for vertical video editing, UI unslop, API reverse-engineering, full-stack CRM engineering, and universal AI routing — installed in one command.*

</div>

---

<div align="center">

## At a Glance

<table>
  <tr>
    <td align="center" width="25%"><b>13</b><br/><sub>top-level skill packs</sub></td>
    <td align="center" width="25%"><b>82</b><br/><sub>pack sub-skills</sub></td>
    <td align="center" width="25%"><b>2</b><br/><sub>platforms (Antigravity &amp; Claude Code)</sub></td>
    <td align="center" width="25%"><b>1-Step</b><br/><sub>Windows / macOS / Linux install</sub></td>
  </tr>
</table>

</div>

---

<a id="quick-install"></a>

## Quick Install

> **Zero configuration required.** Run the installer for your OS to copy all skills into `~/.gemini/config/skills/` (Antigravity) and `~/.claude/skills/` (Claude Code).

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

---

## Repository Architecture

```text
antigravity-skills-pack/
├── AGENTS.md                      # Universal agent instructions
├── CLAUDE.md                      # Claude Code instructions
├── GEMINI.md                      # Antigravity / Gemini CLI instructions
├── CONTRIBUTING.md                # Contribution guidelines
├── LICENSE                        # MIT License
├── README.md                      # Overview, quick install & catalog
├── SECURITY.md                    # Zero-secrets policy
├── THIRD_PARTY_NOTICES.md         # Open-source attributions
├── docs/
│   ├── ARCHITECTURE.md            # Detailed repo architecture
│   └── SKILLS.md                  # Skill format & usage guide
├── scripts/
│   ├── install.ps1                # Windows PowerShell installer
│   └── install.sh                 # macOS / Linux installer
├── skills/
│   ├── all-antigravity-skills/    # Master index of all installed skills
│   ├── content-creator-repurposer/
│   ├── crm-release/               # 36 full-stack engineering sub-skills
│   ├── cuts-pack/                 # 20+ vertical motion-graphics effects
│   ├── freelance-client-ops/
│   ├── marketing-campaign-builder/
│   ├── omniroute/                 # 46 AI gateway & routing sub-skills
│   ├── reel-editor/               # Talking-head Reels, TikTok & Shorts
│   ├── reverse-api-engineer/      # Private HTTP API reverse-engineering
│   ├── sales-copy-and-outreach/
│   ├── unslop/                    # UI polish & redesign (+ agent config)
│   ├── video-editor-reels/
│   └── youtube-editor/            # Long-form 1920x1080 YouTube pipeline
├── install.ps1                    # Root Windows installer
└── install.sh                     # Root macOS / Linux installer
```

---

<a id="skills-catalog"></a>

## Skills & Agents Catalog

### Video Production & Content
| Skill | What it does | Included |
| :--- | :--- | :--- |
| **`cuts-pack`** | Vertical `9:16` effects (`16-broll-split`, `01-reel-halo-spin`, `03-word-match-cut`, `20-ios-notif-stack`) | `SKILL.md` |
| **`reel-editor`** | Talking-head & selfie Reels/TikToks/Shorts with motion graphics | `SKILL.md`, `assets/`, `examples/`, `references/`, `scripts/` |
| **`video-editor-reels`** | Dynamic short-form Reels editing workflows | `SKILL.md` |
| **`youtube-editor`** | Long-form horizontal `1920x1080` YouTube editing pipeline | `SKILL.md`, `assets/`, `references/`, `scripts/` |
| **`content-creator-repurposer`** | Multi-platform content repurposing | `SKILL.md` |

### Engineering, AI & UI
| Skill / Agent | What it does | Included |
| :--- | :--- | :--- |
| **`omniroute`** | Universal AI gateway, free-tier routing, combos, MCP, A2A & RTK compression | `SKILL.md` + **46 sub-skills** |
| **`crm-release`** | Full-stack NestJS, tRPC, Prisma, React, shadcn, AI SDK & Git workflows | `SKILL.md` + **36 sub-skills** |
| **`reverse-api-engineer`** | Reverse-engineer private website HTTP APIs into typed clients | `SKILL.md`, `references/` |
| **`unslop`** | Turn AI-looking UI into designed interfaces + OpenAI agent config | `SKILL.md`, `agents/openai.yaml`, `references/`, `scripts/` |

### Marketing & Operations
| Skill | What it does | Included |
| :--- | :--- | :--- |
| **`marketing-campaign-builder`** | Campaign planning, angles, and launch structure | `SKILL.md` |
| **`sales-copy-and-outreach`** | High-converting sales copy and outreach scripts | `SKILL.md` |
| **`freelance-client-ops`** | Client onboarding, proposals, and delivery ops | `SKILL.md` |
| **`all-antigravity-skills`** | Master index of all skills in one `SKILL.md` | `SKILL.md` |

<details>
<summary><strong>View sub-skill packs breakdown (82 sub-skills)</strong></summary>

- **`omniroute` (46 sub-skills):** `cli-a2a`, `cli-backup-sync`, `cli-batches`, `cli-chat`, `cli-compression`, `cli-contexts`, `cli-cost-usage`, `cli-eval`, `cli-health`, `cli-keys`, `cli-mcp`, `cli-models`, `cli-plugins-skills`, `cli-policy-audit`, `cli-providers`, `cli-resilience`, `cli-routing`, `cli-serve`, `cli-setup`, `cli-skill-collector`, `cli-tunnel`, `config-codex-cli`, `omni-agents-a2a`, `omni-api-keys`, `omni-auth`, `omni-budget`, `omni-cache`, `omni-cli-tools`, `omni-combos-routing`, `omni-compression`, `omni-context-rtk`, `omni-db-backups`, `omni-github-skills`, `omni-inference`, `omni-mcp`, `omni-models`, `omni-providers`, `omni-proxies`, `omni-resilience`, `omni-settings`, `omni-sync-cloud`, `omni-tunnels`, `omni-usage-logs`, `omni-version-manager`, `omni-webhooks`, `ponytail`.
- **`crm-release` (36 sub-skills):** `ai-elements`, `ai-sdk`, `better-accessibility`, `better-auth-best-practices`, `better-colors`, `better-interface`, `better-layout`, `better-typography`, `better-ui`, `better-writing`, `code-refactor-review`, `create-draft-pr`, `diffs`, `eve`, `ga`, `ga-pr`, `gh-stack`, `install-anti-slop`, `nestjs-best-practices`, `nestjs-trpc`, `no-use-effect`, `nuqs`, `pit-of-success`, `posthog-instrumentation`, `prepare-branch-context`, `prisma-database-setup`, `seo-audit`, `shadcn`, `skill-creator`, `turborepo`, `typescript-advanced-types`, `ux-flow-plan`, `vercel-composition-patterns`, `vercel-react-best-practices`, `web-design-guidelines`, `zero-tech-debt`.

</details>

---

## Credits & Attribution

- **OmniRoute** skills catalog from [`cheaper-inference/OmniRoute`](https://github.com/cheaper-inference/OmniRoute)
- **CRM Release** engineering skills from Twenty/CRM (`.agents/skills`)
- **Reverse API Engineer** from `reverse-api-engineer`
- **Unslop**, **Cuts Pack**, **Reel Editor**, and **YouTube Editor** by their respective open-source authors
