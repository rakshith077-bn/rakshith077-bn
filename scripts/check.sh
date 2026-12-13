#!/usr/bin/env bash
# Run the same checks as CI: strict build, prose lint, link check.
# Needs: pip install -r requirements.txt, plus vale and lychee (brew install vale lychee).
set -euo pipefail
cd "$(dirname "$0")/.."

echo "1/3 Strict build"
mkdocs build --strict

echo "2/3 Prose (Vale)"
vale sync >/dev/null
vale docs

echo "3/3 Links (lychee)"
lychee --config lychee.toml --root-dir "$PWD/site" "site/**/*.html"

echo "All checks passed."
