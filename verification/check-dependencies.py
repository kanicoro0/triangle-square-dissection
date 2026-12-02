"""Check that the locally installed external packages match the fixed lock."""
import json
from pathlib import Path
import subprocess


def git(package_dir, *args):
    return subprocess.check_output(
        ["git", "-C", str(package_dir), *args], text=True
    ).strip()


def main():
    root = Path(__file__).resolve().parents[1]
    lock = json.loads((root / "lake-manifest.json").read_text(encoding="utf-8"))
    for package in lock["packages"]:
        name = package["name"]
        package_dir = root / lock["packagesDir"] / name
        revision = git(package_dir, "rev-parse", "HEAD")
        if revision != package["rev"]:
            raise SystemExit(f"{name}: {revision} differs from {package['rev']}")
        if git(package_dir, "status", "--porcelain", "--untracked-files=no"):
            raise SystemExit(f"{name}: tracked files differ from the locked checkout")
        print(name, revision)


if __name__ == "__main__":
    main()
