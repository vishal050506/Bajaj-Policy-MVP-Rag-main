#!/bin/bash
# Shortcut script to start the FastAPI backend
cd "$(dirname "$0")"
.venv/bin/uvicorn api_main_v2:app --host 0.0.0.0 --port 8000 --reload
