# AGENTS.md

Instructions for AI coding agents (**Antigravity**, **Claude Code**, **Codex**, **Gemini CLI**) working in this repository.

## Repository Layout
- `skills/` — Self-contained skill packs (`<skill-name>/SKILL.md` + optional `references/`, `scripts/`, `assets/`, `agents/`).
- `scripts/` — Cross-platform installers (`install.ps1`, `install.sh`).
- `docs/` — Architecture and skill authoring documentation.

## Rules
1. Never commit secrets, API keys, tokens, `.env` files, or personal local paths (`C:\Users\<name>`). Always use `~` for home paths.
2. Every skill folder under `skills/` must contain a valid `SKILL.md` with YAML frontmatter (`name`, `description`).
3. Keep third-party packs attributed in `THIRD_PARTY_NOTICES.md`.
