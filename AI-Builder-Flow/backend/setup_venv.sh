#!/usr/bin/env bash
set -euo pipefail

# Create a virtual environment in backend/.venv and install requirements
# Usage: ./setup_venv.sh [python-executable] [venv-dir]
# Example: ./setup_venv.sh /opt/homebrew/bin/python3.11 .venv

PREFERRED_PYTHONS=(python3.11 python3.10 python3.9 python3)
USER_PYTHON="${1:-}"
VENV_DIR="${2:-.venv}"
REQ_FILE="requirements.txt"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

choose_python() {
  if [ -n "$USER_PYTHON" ]; then
    echo "$USER_PYTHON"
    return
  fi
  for p in "${PREFERRED_PYTHONS[@]}"; do
    if command -v "$p" >/dev/null 2>&1; then
      echo "$p"
      return
    fi
  done
  # fallback
  echo "python3"
}

PYTHON_EXEC="$(choose_python)"

if ! command -v "$PYTHON_EXEC" >/dev/null 2>&1; then
  echo "Error: $PYTHON_EXEC not found on PATH. Install Python 3.11 or pass a python path." >&2
  exit 2
fi

PY_VERSION_STR="$($PYTHON_EXEC -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')"
PY_MAJOR="${PY_VERSION_STR%%.*}"
PY_MINOR="${PY_VERSION_STR##*.}"

echo "Using python: $PYTHON_EXEC (version $PY_VERSION_STR)"

# pydantic-core currently provides prebuilt wheels for <=3.11 on many platforms.
# Python 3.12+ / 3.13 may trigger a source build requiring Rust. Detect and warn.
if [ "$PY_MAJOR" -ge 3 ] && [ "$PY_MINOR" -ge 12 ]; then
  cat <<'MSG'
Warning: Detected Python >= 3.12. Some packages (pydantic-core) may try to compile native code
and require the Rust toolchain to be installed (cargo/rustc). To avoid this, either:

1) Install Python 3.11 and re-run this script using that executable. Example with Homebrew:

   brew install python@3.11
   /opt/homebrew/opt/python@3.11/bin/python3.11 -m venv .venv
   source .venv/bin/activate
   pip install -r requirements.txt

   Or run this script explicitly with the new python:
   ./setup_venv.sh /opt/homebrew/opt/python@3.11/bin/python3.11

OR

2) Install Rust toolchain so packages can be built from source:

   curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
   # then restart your shell so `cargo` is on PATH

After installing Python 3.11 or Rust, re-run this script.
MSG
  exit 3
fi

if [ -d "$VENV_DIR" ]; then
  echo "Virtualenv directory '$VENV_DIR' already exists. Skipping creation."
else
  echo "Creating virtual environment in $VENV_DIR..."
  "$PYTHON_EXEC" -m venv "$VENV_DIR"
  echo "Virtual environment created."
fi

# Activate the venv for the remainder of the script
# shellcheck source=/dev/null
source "$VENV_DIR/bin/activate"

echo "Upgrading pip and setuptools..."
pip install --upgrade pip setuptools wheel

if [ -f "$REQ_FILE" ]; then
  echo "Installing dependencies from $REQ_FILE..."
  pip install -r "$REQ_FILE"
  echo "Dependencies installed."
else
  echo "Warning: $REQ_FILE not found in $SCRIPT_DIR. Nothing installed." >&2
fi

echo "Done. To activate the environment later run:"
echo "  source $VENV_DIR/bin/activate"
