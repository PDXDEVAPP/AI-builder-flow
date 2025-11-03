# Setup Guide

## Prerequisites

- Python 3.10 or higher
- pip (Python package manager)
- Web browser (Chrome, Firefox, Safari, Edge)

## Quick Setup (2 Minutes)

### Step 1: Install Backend Dependencies

```bash
cd AI-Builder-Flow/backend
pip install -r requirements.txt
```

### Step 2: Configure Environment (Optional)

```bash
# Copy example env file
cp ../.env.example .env

# Edit .env and add your API keys (optional)
nano .env
```

### Step 3: Start Backend

```bash
python -m uvicorn main:app --reload --port 8000
```

You should see:
```
🚀 AI Builder Flow API v2.0 Starting...
📝 API Documentation: http://localhost:8000/docs
```

### Step 4: Open Frontend

```bash
# From another terminal
cd AI-Builder-Flow/frontend
open index.html  # Mac
# or
start index.html  # Windows
# or
xdg-open index.html  # Linux
```

## Using FREE Local AI (Ollama)

No API keys needed! Run AI models locally:

```bash
# Install Ollama
curl https://ollama.ai/install.sh | sh

# Pull models (one-time)
ollama pull llama3:8b      # 4.7GB - Fast & capable
ollama pull mistral        # 4.1GB - Good for tasks
ollama pull llava          # 4.7GB - Vision support

# Verify
ollama list
```

Then in your workflow:
- Set Provider: `ollama`
- Set Model: `llama3:8b`
- No API key needed!
- 100% free!
- Runs offline!

## Using Cloud AI Models

### OpenAI (GPT-4, GPT-3.5)

1. Get API key: https://platform.openai.com/api-keys
2. Add to `backend/.env`:
   ```
   OPENAI_API_KEY=sk-proj-your-key-here
   ```
3. Restart backend

### Anthropic (Claude)

1. Get API key: https://console.anthropic.com/
2. Add to `backend/.env`:
   ```
   ANTHROPIC_API_KEY=sk-ant-your-key-here
   ```
3. Restart backend

### Groq (Ultra-Fast)

1. Get API key: https://console.groq.com/
2. Add to `backend/.env`:
   ```
   GROQ_API_KEY=gsk_your-key-here
   ```
3. Restart backend

## Docker Setup (Alternative)

```bash
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop all services
docker-compose down
```

## Troubleshooting

### Backend won't start

```bash
# Check Python version
python --version  # Should be 3.10+

# Install dependencies again
pip install --upgrade -r requirements.txt

# Check for errors
python -m uvicorn main:app --reload
```

### Frontend shows "Disconnected"

- Make sure backend is running on port 8000
- Check browser console (F12) for errors
- Verify http://localhost:8000/health returns OK

### "Model not found" error

```bash
# For Ollama models
ollama pull llama3:8b

# For cloud models
# Add API keys to backend/.env
```

## Next Steps

- Read [API_REFERENCE.md](API_REFERENCE.md) for API details
- See [DEPLOYMENT.md](DEPLOYMENT.md) for production deployment
- Check out example workflows in the frontend

## Support

- API Documentation: http://localhost:8000/docs
- Health Check: http://localhost:8000/health
- Analytics: http://localhost:8000/api/analytics
