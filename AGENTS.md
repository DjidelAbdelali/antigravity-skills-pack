# AGENTS.md

Instructions for AI coding agents (**Antigravity**, **Claude Code**, **Codex**, **Gemini CLI**) working in this repository.

## Repository Layout
- `skills/` — Verified third-party skills (`skills/<name>/SKILL.md` + own `LICENSE`).
- `scripts/verify.py` — Automated audit script (YAML frontmatter, naming, links, personal paths).
- `install.ps1` / `install.sh` — Cross-platform installers with `--target`, `--skills`, `--dry-run`, and backup-safe `--force`.
- `docs/` — Architecture and skill documentation.

## Rules
1. Never commit secrets, API keys, tokens, `.env` files, or machine-specific home, user, or download paths.
2. Every skill folder under `skills/` must contain `SKILL.md` (with `name` matching the folder name) and an explicit `LICENSE`.
3. No nested `SKILL.md` files (`skills/*/*/SKILL.md` is forbidden).
4. Keep third-party attributions accurate in `THIRD_PARTY_NOTICES.md`.
