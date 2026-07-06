#!/bin/bash
# HidayahHub — Quick Setup Script
# Run: bash setup.sh

echo ""
echo "╔══════════════════════════════════════════╗"
echo "║   HidayahHub — Setup Script              ║"
echo "║   Quran & Hadith AI Platform             ║"
echo "╚══════════════════════════════════════════╝"
echo ""

# ── BACKEND ──────────────────────────────────────────
echo "▸ Setting up backend..."
cd backend

python3 -m venv venv
source venv/bin/activate

pip install -r requirements.txt --quiet

echo ""
echo "✓ Backend dependencies installed"
echo ""

# Check for data files
if [ ! -f "Data/quran_hadith.index" ] || [ ! -f "Data/metadata.pkl" ]; then
  echo "⚠ FAISS index not found. Running generate_embeddings.py..."
  echo "  (This takes 5–15 minutes on CPU — runs only once)"
  echo ""
  python generate_embeddings.py
else
  echo "✓ FAISS index found — skipping embedding generation"
fi

echo ""
echo "▸ Starting FastAPI backend on port 8000..."
uvicorn main:app --reload --port 8000 &
BACKEND_PID=$!
echo "✓ Backend running (PID: $BACKEND_PID)"

# ── FRONTEND ─────────────────────────────────────────
cd ../frontend
echo ""
echo "▸ Setting up frontend..."
npm install --silent
echo "✓ Frontend dependencies installed"
echo ""
echo "▸ Starting React app on port 3000..."
npm start &

echo ""
echo "╔══════════════════════════════════════════╗"
echo "║  ✓ HidayahHub is running!                ║"
echo "║                                          ║"
echo "║  Frontend: http://localhost:3000         ║"
echo "║  Backend:  http://localhost:8000         ║"
echo "║  API Docs: http://localhost:8000/docs    ║"
echo "╚══════════════════════════════════════════╝"
echo ""

wait
