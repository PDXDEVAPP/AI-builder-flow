# 📥 How to Download Complete AI Builder Flow Project

## 🎯 You Have 3 Options:

---

## ✨ OPTION 1: Auto-Generate Everything (EASIEST!)

### Step 1: Save the Generator Script

```bash
# Copy the content from "generate-complete-project.sh" artifact above
# Save as: generate-project.sh

# Or use this one-liner to download:
curl -o generate-project.sh https://gist.githubusercontent.com/[your-link]
```

### Step 2: Run It

```bash
chmod +x generate-project.sh
./generate-project.sh
```

**This creates ALL files automatically!** ✅

### Step 3: Copy 2 Main Files

You still need to copy these from the chat artifacts:

1. **backend/main.py** (1000+ lines)
   - Scroll up to find "Backend API - main.py" artifact
   - Copy ALL content
   - Replace the placeholder in `backend/main.py`

2. **frontend/index.html** (600+ lines)
   - Scroll up to find "workflow-builder.html" artifact
   - Copy ALL content
   - Replace the placeholder in `frontend/index.html`

### Step 4: Done! 🎉

```bash
cd AI-Builder-Flow/backend
pip install -r requirements.txt
python -m uvicorn main:app --reload --port 8000
```

---

## 💾 OPTION 2: Manual Download (Complete Control)

### What You Need to Download:

| File | Lines | Source | Required |
|------|-------|--------|----------|
| backend/main.py | 1000+ | "backend_main" artifact | ⭐ YES |
| frontend/index.html | 600+ | "workflow-builder.html" artifact | ⭐ YES |
| frontend/src/App.jsx | 800+ | "ai_workflow_builder" artifact | Optional |
| All other files | 800+ | "generate-complete-project.sh" artifact | Auto-generated |

### Step-by-Step:

1. **Create Directory Structure**
   ```bash
   mkdir -p AI-Builder-Flow/{backend,frontend/src,docs,scripts}
   cd AI-Builder-Flow
   ```

2. **Download Backend** ⭐
   - Find "Backend API - main.py" artifact in chat
   - Copy entire content (1000+ lines)
   - Save as `backend/main.py`

3. **Download Frontend** ⭐
   - Find "workflow-builder.html" artifact in chat
   - Copy entire content (600+ lines)
   - Save as `frontend/index.html`

4. **Create Config Files**
   - Use templates from "AI-Builder-Flow-Package.md" artifact
   - Or run the generator script to create them automatically

5. **Install & Run**
   ```bash
   cd backend
   pip install fastapi uvicorn websockets pydantic
   python -m uvicorn main:app --reload --port 8000
   ```

---

## 🌐 OPTION 3: GitHub Method (Best for Sharing)

### If you want to share this project:

1. **Create GitHub Repo**
   ```bash
   git init
   git add .
   git commit -m "Initial commit: AI Builder Flow"
   git remote add origin your-repo-url
   git push -u origin main
   ```

2. **Others Can Clone**
   ```bash
   git clone your-repo-url
   cd AI-Builder-Flow
   cd backend && pip install -r requirements.txt
   python -m uvicorn main:app --reload
   ```

---

## 📋 Quick Reference: What Each Artifact Contains

### In This Chat, You'll Find:

1. **backend_main** → Complete Backend (1000+ lines)
   - FastAPI server
   - All API endpoints
   - WebSocket support
   - AI model router
   - Node executors (15+ types)

2. **workflow-builder.html** → Standalone Frontend (600+ lines)
   - Complete UI in single file
   - No build step needed
   - Works