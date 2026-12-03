# Skills Guide

Each skill lives directly at `skills/<skill-name>/SKILL.md` and must include:
1. Valid YAML frontmatter with `name: <skill-name>` matching the directory name and a non-empty `description`.
2. A `LICENSE` file in `skills/<skill-name>/LICENSE`.
3. Zero nested `SKILL.md` files (`skills/*/*/SKILL.md` is not allowed).
4. Zero personal machine paths or external dependencies outside the skill folder after installation.
