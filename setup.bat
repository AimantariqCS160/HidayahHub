@echo off
echo.
echo ╔══════════════════════════════════════════╗
echo ║   HidayahHub — Setup Script (Windows)   ║
echo ╚══════════════════════════════════════════╝
echo.

:: ── BACKEND ──────────────────────────────────────────
echo Setting up backend...
cd backend

python -m venv venv
call venv\Scripts\activate

pip install -r requirements.txt --quiet
echo Backend dependencies installed.

:: Check FAISS index
if not exist "Data\quran_hadith.index" (
  echo FAISS index not found. Running generate_embeddings.py...
  python generate_embeddings.py
) else (
  echo FAISS index found — skipping generation.
)

echo.
echo Starting FastAPI on port 8000...
start "HidayahHub Backend" cmd /k "uvicorn main:app --reload --port 8000"

:: ── FRONTEND ─────────────────────────────────────────
cd ..\frontend
echo.
echo Setting up frontend...
call npm install --silent
echo Frontend dependencies installed.
echo.
echo Starting React on port 3000...
start "HidayahHub Frontend" cmd /k "npm start"

echo.
echo ╔══════════════════════════════════════════╗
echo ║  HidayahHub is running!                  ║
echo ║  Frontend: http://localhost:3000         ║
echo ║  Backend:  http://localhost:8000         ║
echo ╚══════════════════════════════════════════╝
echo.
pause
