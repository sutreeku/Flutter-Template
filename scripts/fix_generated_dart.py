#!/usr/bin/env python3

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GENERATED_DIR = ROOT / "lib/shared/api/generated"

# Matches empty named-parameter constructors:
#
# const SomeModel({
# });
#
# Also handles whitespace and multiline formatting.
EMPTY_CONSTRUCTOR_PATTERN = re.compile(
    r"""
    (?P<prefix>
        \b(?:const\s+)?
        [A-Za-z_$][A-Za-z0-9_$]*
        \s*
    )
    \(
        \s*
        \{
        \s*
        \}
        \s*
    \)
    """,
    re.VERBOSE,
)


def fix_file(path: Path) -> int:
    source = path.read_text(encoding="utf-8")

    fixed, count = EMPTY_CONSTRUCTOR_PATTERN.subn(
        lambda match: match.group("prefix").rstrip() + "()",
        source,
    )

    if count:
        path.write_text(fixed, encoding="utf-8")
        print(f"Fixed {count} empty constructor(s): {path.relative_to(ROOT)}")

    return count


def main() -> None:
    if not GENERATED_DIR.exists():
        print(f"Generated directory not found: {GENERATED_DIR}")
        sys.exit(1)

    total_files = 0
    total_fixes = 0

    for path in GENERATED_DIR.rglob("*.dart"):
        fixes = fix_file(path)

        if fixes:
            total_files += 1
            total_fixes += fixes

    print()
    print(f"Files fixed: {total_files}")
    print(f"Constructors fixed: {total_fixes}")


if __name__ == "__main__":
    main()