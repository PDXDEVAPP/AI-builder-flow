#!/bin/bash

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🚀 Starting AI Builder Flow"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Check if we're in the project root
if [ ! -f "backend/main.py" ]; then
    echo "❌ Error: Please run from project root (AI-Builder-Flow/)"
    exit 1
fi

# Start backend
echo "📦 Starting backend server..."
cd backend
source .venv/bin/activate
python -m uvicorn main:app --reload --port 8000 &
BACKEND_PID=$!
echo "   Backend PID: $BACKEND_PID"

# Wait for backend to start
echo "   Waiting for backend to initialize..."
sleep 3

# Check if backend is running
if curl -s http://localhost:8000/health > /dev/null; then
    echo "✅ Backend is running!"
else
    echo "⚠️  Backend may not be fully started yet"
fi

# Open frontend
echo ""
echo "🎨 Opening frontend..."
cd ../frontend

if [ -f "index.html" ]; then
    if command -v open &> /dev/null; then
        open index.html
    elif command -v xdg-open &> /dev/null; then
        xdg-open index.html
    else
        echo "   Please open frontend/index.html manually"
    fi
else
    echo "⚠️  frontend/index.html not found!"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ AI Builder Flow is running!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "   Backend:  http://localhost:8000"
echo "   API Docs: http://localhost:8000/docs"
echo "   Frontend: Open index.html in browser"
echo ""
echo "Press Ctrl+C to stop"
echo ""

# Wait for Ctrl+C
trap "kill $BACKEND_PID 2>/dev/null; echo 'Stopped.'; exit" INT TERM
wait $BACKEND_PID
