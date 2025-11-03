# 🚀 AI Builder Flow

> Multi-model AI workflow orchestration platform with visual builder

![Version](https://img.shields.io/badge/version-2.0.0-blue)
![License](https://img.shields.io/badge/license-MIT-green)
![Python](https://img.shields.io/badge/python-3.10+-blue)

## ✨ Features

- ✅ **Multi-model AI Support** - OpenAI, Anthropic, Ollama (FREE), Groq
- ✅ **Visual Workflow Builder** - Drag-and-drop interface
- ✅ **15+ Node Types** - Triggers, AI models, actions, control flow
- ✅ **Real-time Execution** - WebSocket-based live updates
- ✅ **Cost Tracking** - Monitor spending per execution
- ✅ **Chain of Thought** - See AI reasoning at each step
- ✅ **Privacy Levels** - Choose cloud or local processing

## 🚀 Quick Start

### Option 1: Standalone (Easiest)

```bash
# 1. Install dependencies
cd backend
pip install -r requirements.txt

# 2. Start backend
python -m uvicorn main:app --reload --port 8000

# 3. Open frontend
cd ../frontend
open index.html
```

### Option 2: Docker

```bash
docker-compose up -d
```

### Option 3: With FREE Local AI (Ollama)

```bash
# Install Ollama
curl https://ollama.ai/install.sh | sh

# Pull models (FREE!)
ollama pull llama3:8b
ollama pull mistral

# Start app
cd backend && python -m uvicorn main:app --reload
```

## 📖 Documentation

- [Setup Guide](docs/SETUP_GUIDE.md) - Detailed installation
- [API Reference](docs/API_REFERENCE.md) - API endpoints
- [Deployment](docs/DEPLOYMENT.md) - Production deployment

## 🎯 Usage

1. **Start Backend**: `cd backend && python -m uvicorn main:app --reload`
2. **Open Frontend**: Open `frontend/index.html` in browser
3. **Create Workflow**: Drag nodes from palette
4. **Connect Nodes**: Click output → Click input
5. **Execute**: Click "Execute" button
6. **Watch**: Real-time execution with logs

## 🏗️ Architecture

```
Frontend (HTML/JS) ←→ WebSocket ←→ Backend (FastAPI)
                                        ↓
                                   AI Router
                                        ↓
                    ┌──────────────────┴──────────────────┐
                    ↓                  ↓                   ↓
                 OpenAI          Anthropic              Ollama
                (Cloud)           (Cloud)              (Local)
```

## 📊 Project Stats

- **Total Code**: 3,200+ lines
- **Backend**: 1,000+ lines (Python)
- **Frontend**: 1,400+ lines (HTML/JS/React)
- **Node Types**: 15+ implemented
- **AI Models**: 15+ supported
- **Cost**: $0 with Ollama!

## 🤝 Contributing

Contributions welcome! Please read CONTRIBUTING.md first.

## 📄 License

MIT License - see LICENSE file for details

## 🙏 Acknowledgments

- FastAPI - Modern Python web framework
- React - Frontend framework
- Ollama - Free local AI models
- OpenAI, Anthropic, Groq - AI providers
