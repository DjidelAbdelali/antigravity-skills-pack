# Repository Architecture

```text
antigravity-skills-pack/
├── .github/
│   └── workflows/
│       └── ci.yml                 # Verification + Linux/macOS/Windows install tests
├── AGENTS.md                      # Universal agent instructions
├── CLAUDE.md                      # Claude Code instructions
├── GEMINI.md                      # Antigravity / Gemini CLI instructions
├── CONTRIBUTING.md                # Contribution guidelines
├── LICENSE                        # MIT (repo scaffolding only; see THIRD_PARTY_NOTICES.md)
├── README.md                      # Overview, prerequisites, security notes & install
├── SECURITY.md                    # Zero-secrets policy
├── THIRD_PARTY_NOTICES.md         # Attributions, URLs, licenses & modifications
├── docs/
│   ├── ARCHITECTURE.md            # This file
│   └── SKILLS.md                  # Skill format & verification rules
├── scripts/
│   └── verify.py                  # Automated repository verification script
├── skills/
│   ├── reverse-api-engineer/      # MIT (kalil0321)
│   │   ├── LICENSE
│   │   ├── SKILL.md
│   │   └── references/
│   └── unslop/                    # CC-BY-4.0 (Damir Sokolovsky)
│       ├── LICENSE
│       ├── SKILL.md
│       ├── agents/
│       ├── references/
│       └── scripts/
├── install.ps1                    # Windows PowerShell installer
└── install.sh                     # macOS / Linux installer
```

## Target Installation Paths
- **Antigravity:** `~/.gemini/config/skills/`
- **Claude Code:** `~/.claude/skills/`
