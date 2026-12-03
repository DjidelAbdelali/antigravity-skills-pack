<div align="center">

# Antigravity Skills Pack

**2 license-verified skills · 2 upstream packs linked · Antigravity & Claude Code ready.**

[![Antigravity](https://img.shields.io/badge/Antigravity-Ready-e5ac82?style=for-the-badge&labelColor=20211c)](https://github.com/DjidelAbdelali/antigravity-skills-pack)
[![Claude Code](https://img.shields.io/badge/Claude_Code-Compatible-e5ac82?style=for-the-badge&labelColor=20211c)](https://github.com/DjidelAbdelali/antigravity-skills-pack)
[![Bundled Skills](https://img.shields.io/badge/Bundled_Skills-2-e5ac82?style=for-the-badge&labelColor=20211c)](#skills-catalog)
[![Upstream Packs](https://img.shields.io/badge/Upstream_Packs-2-e5ac82?style=for-the-badge&labelColor=20211c)](#upstream-packs)
[![License](https://img.shields.io/badge/Scaffolding-MIT-e5ac82?style=for-the-badge&labelColor=20211c)](LICENSE)

*Clean, portable skill pack with safe cross-platform installers (`--dry-run`, target selection, and automatic `.bak` backups before overwriting).*

</div>

---

<div align="center">

## At a Glance

<table>
  <tr>
    <td align="center" width="25%"><b>2</b><br/><sub>verified bundled skills</sub></td>
    <td align="center" width="25%"><b>2</b><br/><sub>upstream packs linked</sub></td>
    <td align="center" width="25%"><b>2</b><br/><sub>targets (Antigravity &amp; Claude Code)</sub></td>
    <td align="center" width="25%"><b>3</b><br/><sub>OS tested in CI (Linux / macOS / Windows)</sub></td>
  </tr>
</table>

</div>

---

## Quick Install

> **Safe by default.** Existing skills are **never overwritten** unless you pass `--force` (`-Force` in PowerShell), which creates a timestamped `.bak.*` backup first.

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

<details>
<summary><strong>Installer options (`--target`, `--skills`, `--dry-run`, `--force`)</strong></summary>

- `--target` / `-Target`: `antigravity`, `claude`, or `both`
- `--skills` / `-Skills`: `all` or a comma-separated list (`reverse-api-engineer,unslop`)
- `--dry-run` / `-DryRun`: preview every action without modifying files
- `--force` / `-Force`: back up any existing skill to `<skill>.bak.<timestamp>` and reinstall

</details>

---

<a id="skills-catalog"></a>

## Bundled Skills & Prerequisites

| Skill | License | Prerequisites | Security / Access Notes |
| :--- | :--- | :--- | :--- |
| **`reverse-api-engineer`** | MIT (`kalil0321`) | Python `>=3.11`, `rae` CLI, Playwright / Chromium, network access | **Browser & Session Warning:** Captures real browser network traffic (HAR) and may access cookies, tokens, and authenticated user sessions. Only run on trusted sites and never commit captured outputs. |
| **`unslop`** | CC-BY-4.0 (Damir Sokolovsky) | Node.js (`snapshot.mjs`, `story.mjs`), Playwright / Chromium, `ffmpeg` (optional for video/capture), network access (optional for external assets) | Reads/renders local UI code and screenshots; no external account auth required. |

---

<a id="upstream-packs"></a>

## Referenced Upstream Packs (Install from Source)

To keep this repository small and avoid duplicating nested third-party repositories, install these MIT-licensed packs directly from their upstream sources:

- **OmniRoute (`46` skills)** — https://github.com/cheaper-inference/OmniRoute (`MIT`, Diego Souza / Cheaper Inference)
- **Comp AI CRM (`36` skills)** — https://github.com/trycompai/crm (`MIT`, Comp AI)

---

## Repository Architecture

```text
antigravity-skills-pack/
├── .github/workflows/ci.yml       # Verification + Linux/macOS/Windows install tests
├── AGENTS.md                      # Universal agent instructions
├── CLAUDE.md                      # Claude Code instructions
├── GEMINI.md                      # Antigravity / Gemini CLI instructions
├── CONTRIBUTING.md                # Contribution guidelines
├── LICENSE                        # MIT (repo scaffolding only; see THIRD_PARTY_NOTICES.md)
├── README.md                      # Overview, prerequisites, security notes & install
├── SECURITY.md                    # Zero-secrets policy
├── THIRD_PARTY_NOTICES.md         # Attributions, URLs, licenses & modifications
├── docs/
│   ├── ARCHITECTURE.md            # Detailed architecture
│   └── SKILLS.md                  # Skill format & verification rules
├── scripts/
│   └── verify.py                  # Automated repository verification script
├── skills/
│   ├── reverse-api-engineer/      # MIT (kalil0321)
│   └── unslop/                    # CC-BY-4.0 (Damir Sokolovsky)
├── install.ps1                    # Windows PowerShell installer
└── install.sh                     # macOS / Linux installer
```

---

## Licensing

- The MIT License in [`LICENSE`](LICENSE) applies **only** to the original scaffolding, documentation, installers, and CI files in this repository.
- Bundled third-party skills under `skills/` remain under their own licenses (`MIT` for `reverse-api-engineer`, `CC-BY-4.0` for `unslop`), detailed in [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).
