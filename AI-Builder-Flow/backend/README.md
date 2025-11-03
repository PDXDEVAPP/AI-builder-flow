# Backend - Setup

This folder contains the FastAPI backend for AI Builder Flow.

## Create a virtual environment and install dependencies

Run the included script which will:
- create a virtual environment at `backend/.venv` (unless it already exists)
- activate it and upgrade pip
- install packages from `backend/requirements.txt`

From the project root (macOS / zsh):

```bash
cd AI-Builder-Flow/backend
./setup_venv.sh
```

To use a specific Python executable or a different venv directory:

```bash
./setup_venv.sh /usr/bin/python3.10 .env
```

After the script finishes, activate the environment with:

```bash
source .venv/bin/activate
```

If you prefer to install manually:

```bash
# create venv
python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
```
