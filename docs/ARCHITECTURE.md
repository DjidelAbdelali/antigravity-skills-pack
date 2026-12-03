# Repository Architecture

This repository follows the modular layout of [`cheaper-inference/OmniRoute`](https://github.com/cheaper-inference/OmniRoute), adapted for a cross-agent skills and agents distribution.

```text
antigravity-skills-pack/
├── AGENTS.md                  # Universal agent instructions
├── CLAUDE.md                  # Claude Code instructions
├── GEMINI.md                  # Antigravity / Gemini CLI instructions
├── CONTRIBUTING.md            # Contribution guidelines
├── LICENSE                    # MIT License
├── README.md                  # Overview, quick install & skills catalog
├── SECURITY.md                # Zero-secrets policy
├── THIRD_PARTY_NOTICES.md     # Open-source attributions
├── docs/
│   ├── ARCHITECTURE.md        # This file
│   └── SKILLS.md              # Skill format & usage guide
├── scripts/
│   ├── install.ps1            # Windows installer
│   └── install.sh             # macOS / Linux installer
├── skills/                    # 13 skill packs (95+ skills total)
├── install.ps1                # Root wrapper -> scripts/install.ps1
└── install.sh                 # Root wrapper -> scripts/install.sh
```

## Target Installation Paths
- **Antigravity:** `~/.gemini/config/skills/`
- **Claude Code:** `~/.claude/skills/`
