#!/usr/bin/env bash
# One-command test run. Uses the active Python (create/activate a venv first if you like).
set -euo pipefail
cd "$(dirname "$0")/.."
PY="${PYTHON:-python3}"
export NO_PROXY="${NO_PROXY:-127.0.0.1,localhost}"
"$PY" -m pip install -q -e ".[dev]"
"$PY" -m pytest -q "$@"
