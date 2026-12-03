import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SKILLS_DIR = os.path.join(ROOT, "skills")

errors = []


def check_frontmatter(skill_dir_name: str, skill_md_path: str) -> None:
    text = open(skill_md_path, encoding="utf-8").read()
    m = re.match(r"^---\s*\n(.*?)\n---", text, re.S)
    if not m:
        errors.append(f"Missing YAML frontmatter: {skill_md_path}")
        return
    fm = {}
    for line in m.group(1).splitlines():
        if ":" in line and not line.startswith(" ") and not line.startswith("-"):
            k, v = line.split(":", 1)
            fm[k.strip()] = v.strip().strip('"').strip("'")
    name = fm.get("name", "")
    desc = fm.get("description", "")
    if not name:
        errors.append(f"Missing 'name' in frontmatter: {skill_md_path}")
    elif name != skill_dir_name:
        errors.append(f"Frontmatter name '{name}' != folder '{skill_dir_name}' in {skill_md_path}")
    if not desc:
        errors.append(f"Missing 'description' in frontmatter: {skill_md_path}")


def check_personal_paths() -> None:
    bad_patterns = [
        r"C:\\Users\\",
        r"C:/Users/",
        r"/Users/[A-Za-z0-9_.-]+",
        r"/home/[A-Za-z0-9_.-]+",
        r"~/Downloads",
        r"~\\Downloads",
    ]
    for r, ds, fs in os.walk(ROOT):
        if ".git" in ds:
            ds.remove(".git")
        for f in fs:
            if not f.endswith((".md", ".ps1", ".sh", ".py", ".yml", ".yaml", ".json", ".mjs", ".js")):
                continue
            if f == "verify.py":
                continue
            fp = os.path.join(r, f)
            rel = os.path.relpath(fp, ROOT)
            txt = open(fp, encoding="utf-8", errors="ignore").read()
            for pat in bad_patterns:
                if re.search(pat, txt):
                    errors.append(f"Personal path pattern '{pat}' found in {rel}")


def main() -> int:
    if not os.path.isdir(SKILLS_DIR):
        errors.append("Missing skills/ directory")
    else:
        for d in sorted(os.listdir(SKILLS_DIR)):
            dp = os.path.join(SKILLS_DIR, d)
            if not os.path.isdir(dp):
                continue
            sk = os.path.join(dp, "SKILL.md")
            if not os.path.isfile(sk):
                errors.append(f"Missing SKILL.md in skills/{d}")
            else:
                check_frontmatter(d, sk)
    check_personal_paths()

    if errors:
        print("VERIFICATION FAILED:")
        for e in errors:
            print(" -", e)
        return 1
    print("VERIFICATION PASSED: all checks succeeded.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
