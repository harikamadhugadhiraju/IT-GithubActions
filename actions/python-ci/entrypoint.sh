#!/usr/bin/env bash
set -euo pipefail

echo "🔧 Upgrading pip"
python -m pip install --upgrade pip

echo "📦 Installing dependencies from $REQUIREMENTS_FILE"
pip install -r "$REQUIREMENTS_FILE"

if [[ "$LINT_ENABLED" == "true" ]]; then
  echo "🧹 Running flake8 linting"
  pip install flake8
  flake8 .
else
  echo "🧹 Lint skipped"
fi

if [[ "$TEST_ENABLED" == "true" ]]; then
  echo "✅ Running pytest tests"
  pytest
else
  echo "✅ Tests skipped"
fi

echo "🎉 Python CI completed successfully"
