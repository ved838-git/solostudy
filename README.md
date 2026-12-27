# CalmStudy AI — Vernacular, Panic-Proof PDF Study Companion

An adaptive, distraction-free study web application built on **Serverpod (Dart) + Flutter Web** designed to turn dense English study PDFs into calm, 40–45 minute learning sprints in your native language. Built to reduce exam-eve anxiety through bite-sized audio explanations, confidence-ramping practice questions, and 100% local on-device focus tracking.

---

## Key Features

- **Analogy-First Native Explanations:** Converts dense English textbook/lecture PDFs into simple, intuitive explanations in regional languages (**Hindi, English, Bengali, Tamil, Telugu, Marathi**) using **Gemini 2.5 Flash** structured JSON outputs—never robotic literal translations.
- **Built-in Neural Text-to-Speech:** Pure-Dart **Edge Neural TTS** (`hi-IN-SwaraNeural`, `en-IN-NeerjaNeural`, `bn-IN-TanishaaNeural`, `ta-IN-PallaviNeural`, `te-IN-ShrutiNeural`, `mr-IN-AarohiNeural`) with cached `/api/audio/...` streaming and automatic browser Web Speech fallback.
- **Density-Aware Micro-Chunks & Adaptive Q&A:** Chunks study PDFs into 300–450 word concepts, scores Concept Density (`Light`, `Moderate`, `Deep Concept`), persists sessions & chunks in **PostgreSQL**, and automatically triggers a gentle 2-step Q&A drawer (Confidence Check -> Exam Question) after heavy concepts.
- **Privacy-First Focus Guard (100% Local):** Uses in-browser **MediaPipe Face Landmarker** (`@mediapipe/tasks-vision`, WebAssembly, 5 FPS) to detect look-aways (> 4s -> gentle 10s rewind pause) and drowsiness (> 2.5s -> quick intuition wake-up check). Zero video frames ever leave your device (opt-in toggle, OFF by default).

---

## Tech Stack

- **Backend & Hosting:** Dart, **Serverpod 4.2** (`solostudy_server`), PostgreSQL ORM (`.spy.yaml`), Serverpod WebServer & **Serverpod Cloud**
- **AI Layer:** Gemini 2.5 Flash REST API (multimodal PDF extraction + structured JSON study payloads)
- **Neural TTS:** Pure-Dart Microsoft Edge Neural TTS WebSocket synthesizer + Web Speech API fallback
- **Frontend:** **Flutter Web** (`solostudy_flutter`) served directly from Serverpod's `FlutterRoute`
- **Computer Vision:** MediaPipe Face Landmarker (`@mediapipe/tasks-vision`, 100% local in browser via `focus_monitor.js`)

---

## Quick Start (Local Development)

### 1. Prerequisites
- **Flutter SDK** (includes Dart)
- **Serverpod CLI:** `dart pub global activate serverpod_cli`
- **Docker Desktop** (optional locally since Serverpod 4 includes embedded PostgreSQL)

### 2. Clone & Configure API Key
```bash
git clone https://github.com/ved838-git/solostudy.git
cd solostudy/solostudy/solostudy_server
```
Create a `.env` file in `solostudy/solostudy_server/.env` (copy from `.env.example`):
```env
GEMINI_API_KEY=your_gemini_api_key_here
```
*(Or add `geminiApiKey` under `shared:` in `config/passwords.yaml` / Serverpod Cloud secrets.)*

### 3. Build Web App & Run Serverpod
```bash
# Build Flutter Web into solostudy_server/web/app
serverpod run flutter_build

# Start Serverpod (auto-applies PostgreSQL migrations)
dart bin/main.dart --apply-migrations
```
Open **http://localhost:8082** in your browser!

### 4. Deploy to Serverpod Cloud
```bash
# Activate Serverpod Cloud CLI (if not installed)
dart pub global activate serverpod_cloud_cli

# From solostudy/solostudy_server:
serverpod run flutter_build
serverpod cloud launch
```
Set your `GEMINI_API_KEY` secret in the Serverpod Cloud console (or via `scloud secret create`), and your full-stack CalmStudy AI website is live!
