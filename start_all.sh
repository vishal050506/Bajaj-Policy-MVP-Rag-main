#!/bin/bash
# Start both Backend and Frontend together
cd "$(dirname "$0")"

echo "🚀 Starting Backend on http://localhost:8000..."
.venv/bin/uvicorn api_main_v2:app --host 0.0.0.0 --port 8000 --reload &
BACKEND_PID=$!

echo "🚀 Starting Frontend on http://localhost:3000..."
cd frontend && npm start &
FRONTEND_PID=$!

trap "kill $BACKEND_PID $FRONTEND_PID 2>/dev/null; exit" INT TERM EXIT
wait
