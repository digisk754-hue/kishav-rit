# RESQ AI — Tamil Nadu Flood Assessment & Response System

Beginner-friendly, full-stack prototype for **PromptWars × TechSpark** focused on **Tamil Nadu, India** (Northeast Monsoon Oct–Dec, Cyclone, and Riverine flood disasters).

## Architecture
```mermaid
flowchart LR
    FE["React + Vite + Tailwind + Leaflet + Recharts (EN / தமிழ்)"] -->|REST JSON| API["FastAPI + SQLAlchemy (SQLite)"]
    API --> CV["YOLOv8 (People/Vehicles) + OpenCV Muddy-Water Heuristic"]
    API --> AGT["4-Agent Orchestrator (Vision -> Damage -> Geo -> Planning)"]
    AGT --> LLM["GeminiProvider (Env Key) / RuleBasedFallback"]
    API --> PDF["ReportLab Bilingual PDF + Annotated MP4"]
```

## Quick Setup (Windows / Mac / Linux)

### 1. Backend (FastAPI + YOLOv8)
```bash
cd backend
pip install -r requirements.txt
uvicorn app.main:app --host 127.0.0.1 --port 8001
```

### 2. Frontend (React + Vite + Tailwind)
```bash
cd frontend
npm install
npm run dev
```
Open `http://localhost:5173`.

## Enabling Gemini AI, Custom Weights & Tamil PDF Font
- **Gemini AI:** Copy `.env.example` to `.env` and set `GEMINI_API_KEY=...`. Without a key, the system runs in **Rule-based Fallback** mode.
- **Building Detection:** COCO has no `building` class. Set `BUILDING_WEIGHTS=path/to/buildings.pt` to enable building detection; otherwise the UI honestly displays `"building detection model not loaded"`.
- **Tamil PDF Font:** Place `NotoSansTamil-Regular.ttf` in `backend/fonts/` so Tamil text renders in exported PDFs.
- **District GeoJSON Boundaries:** Download Tamil Nadu district GeoJSON from DataMeet India (`https://github.com/datameet/maps`) if you want polygon boundaries.
- **Real Sample Flood Photos:** Add copyright-free flood photos from Wikimedia Commons into `backend/sample_data/`.
