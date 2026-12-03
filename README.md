<div align="center">

# Antigravity Skills & Agents Pack

**13 skill packs · 82 sub-skills · 95 total skills · Antigravity & Claude Code ready.**

[![Antigravity](https://img.shields.io/badge/Antigravity-Ready-e5ac82?style=for-the-badge&labelColor=20211c)](https://github.com/DjidelAbdelali/antigravity-skills-pack)
[![Claude Code](https://img.shields.io/badge/Claude_Code-Compatible-e5ac82?style=for-the-badge&labelColor=20211c)](https://github.com/DjidelAbdelali/antigravity-skills-pack)
[![Total Skills](https://img.shields.io/badge/Total_Skills-95-e5ac82?style=for-the-badge&labelColor=20211c)](#skills-catalog)
[![Safe Installer](https://img.shields.io/badge/Installer-DryRun_%2B_Backup-e5ac82?style=for-the-badge&labelColor=20211c)](#quick-install)
[![License](https://img.shields.io/badge/Scaffolding-MIT-e5ac82?style=for-the-badge&labelColor=20211c)](LICENSE)

*Complete skill & agent pack with safe cross-platform installers (`--dry-run`, target selection, and automatic `.bak` backups outside `skills/` before overwriting).*

</div>

---

<div align="center">

## At a Glance

<table>
  <tr>
    <td align="center" width="25%"><b>13</b><br/><sub>top-level skill packs</sub></td>
    <td align="center" width="25%"><b>82</b><br/><sub>pack sub-skills</sub></td>
    <td align="center" width="25%"><b>95</b><br/><sub>total skills</sub></td>
    <td align="center" width="25%"><b>2</b><br/><sub>targets (Antigravity &amp; Claude Code)</sub></td>
  </tr>
</table>

</div>

---

## Quick Install

> **Safe by default.** Existing skills are **never overwritten** unless you pass `--force` (`-Force` in PowerShell), which creates a timestamped backup in `skills-backups/` first.

### Windows (PowerShell)
```powershell
git clone https://github.com/DjidelAbdelali/antigravity-skills-pack.git
cd antigravity-skills-pack
.\install.ps1 -Target both -Skills all -DryRun
.\install.ps1 -Target both -Skills all
```

### macOS / Linux
```bash
git clone https://github.com/DjidelAbdelali/antigravity-skills-pack.git
cd antigravity-skills-pack
chmod +x install.sh
./install.sh --target both --skills all --dry-run
./install.sh --target both --skills all
```

---

<a id="skills-catalog"></a>

## Skills & Agents Catalog (`13` Packs · `95` Skills)

| Skill / Pack | Contents | Prerequisites & Notes |
| :--- | :--- | :--- |
| **`reverse-api-engineer`** | `SKILL.md`, `LICENSE` (MIT), `references/` | Python `>=3.11`, `rae` CLI, Playwright / Chromium, network access. **Browser & Session Warning:** Captures browser network traffic (HAR) and may access cookies/tokens/sessions. |
| **`unslop`** | `SKILL.md`, `LICENSE` (CC-BY-4.0), `agents/openai.yaml`, `references/`, `scripts/` | Node.js, Playwright / Chromium, `ffmpeg` (optional), network access (optional). |
| **`omniroute`** | `SKILL.md`, `LICENSE` (MIT) + **46 sub-skills** | OmniRoute CLI / server, Node / Bun. |
| **`crm-release`** | `SKILL.md`, `LICENSE` (MIT) + **36 sub-skills** | Node.js / TypeScript / NestJS / Prisma depending on sub-skill. |
| **`reel-editor`** | `SKILL.md`, `assets/`, `examples/`, `references/`, `scripts/` | Node.js, Playwright, `ffmpeg`, Python. |
| **`youtube-editor`** | `SKILL.md`, `assets/`, `references/`, `scripts/` | Node.js, Playwright, `ffmpeg`, Python. |
| **`cuts-pack`** | `SKILL.md` | Node.js, `puppeteer-core`, `ffmpeg`, `uv`. |
| **`video-editor-reels`** | `SKILL.md` | `ffmpeg`, Python. |
| **`content-creator-repurposer`** | `SKILL.md` | None. |
| **`marketing-campaign-builder`** | `SKILL.md` | None. |
| **`sales-copy-and-outreach`** | `SKILL.md` | None. |
| **`freelance-client-ops`** | `SKILL.md` | None. |
| **`all-antigravity-skills`** | `SKILL.md` | Master index of all 13 packs. |

<details>
<summary><strong>View all 82 sub-skills (`omniroute` + `crm-release`)</strong></summary>

- **`omniroute` (46):** `cli-a2a`, `cli-backup-sync`, `cli-batches`, `cli-chat`, `cli-compression`, `cli-contexts`, `cli-cost-usage`, `cli-eval`, `cli-health`, `cli-keys`, `cli-mcp`, `cli-models`, `cli-plugins-skills`, `cli-policy-audit`, `cli-providers`, `cli-resilience`, `cli-routing`, `cli-serve`, `cli-setup`, `cli-skill-collector`, `cli-tunnel`, `config-codex-cli`, `omni-agents-a2a`, `omni-api-keys`, `omni-auth`, `omni-budget`, `omni-cache`, `omni-cli-tools`, `omni-combos-routing`, `omni-compression`, `omni-context-rtk`, `omni-db-backups`, `omni-github-skills`, `omni-inference`, `omni-mcp`, `omni-models`, `omni-providers`, `omni-proxies`, `omni-resilience`, `omni-settings`, `omni-sync-cloud`, `omni-tunnels`, `omni-usage-logs`, `omni-version-manager`, `omni-webhooks`, `ponytail`.
- **`crm-release` (36):** `ai-elements`, `ai-sdk`, `better-accessibility`, `better-auth-best-practices`, `better-colors`, `better-interface`, `better-layout`, `better-typography`, `better-ui`, `better-writing`, `code-refactor-review`, `create-draft-pr`, `diffs`, `eve`, `ga`, `ga-pr`, `gh-stack`, `install-anti-slop`, `nestjs-best-practices`, `nestjs-trpc`, `no-use-effect`, `nuqs`, `pit-of-success`, `posthog-instrumentation`, `prepare-branch-context`, `prisma-database-setup`, `seo-audit`, `shadcn`, `skill-creator`, `turborepo`, `typescript-advanced-types`, `ux-flow-plan`, `vercel-composition-patterns`, `vercel-react-best-practices`, `web-design-guidelines`, `zero-tech-debt`.

</details>

---

## Repository Architecture

```text
antigravity-skills-pack/
├── .github/workflows/ci.yml       # Verification + Linux/macOS/Windows install tests
├── AGENTS.md
├── CLAUDE.md
├── GEMINI.md
├── CONTRIBUTING.md
├── LICENSE                        # MIT (repo scaffolding only; see THIRD_PARTY_NOTICES.md)
├── README.md
├── SECURITY.md
├── THIRD_PARTY_NOTICES.md
├── docs/
│   ├── ARCHITECTURE.md
│   └── SKILLS.md
├── scripts/
│   └── verify.py
├── skills/                        # All 13 skill packs (95 skills) + agent configs
├── install.ps1
└── install.sh
```
