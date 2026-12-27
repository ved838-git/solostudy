# CalmStudy AI — Vernacular, Panic-Proof PDF Study Companion

An adaptive, distraction-free study tool designed to turn dense English study PDFs into calm, 40–45 minute learning sprints in your native language. Built to reduce exam-eve anxiety through bite-sized audio explanations, confidence-ramping practice questions, and 100% local on-device focus tracking.

---

## Key Features

- **Analogy-First Native Explanations:** Converts dense English textbook/lecture PDFs into simple, intuitive explanations in regional languages (Hindi, Bengali, Tamil, Telugu, Marathi, English) instead of robotic literal translations.
- **Built-in Neural Text-to-Speech:** Listen hands-free to every concept chunk with natural regional voices (`edge-tts`).
- **Density-Aware Micro-Chunks & Adaptive Q&A:** Automatically detects heavy/formula-dense sections and pauses to inject low-stakes confidence questions before moving to exam-level recall—preventing information overload.
- **Privacy-First Focus Guard (100% Local):** Uses in-browser **MediaPipe Face Landmarker** to detect look-aways or fatigue and gently pause/rewind audio. Zero video frames ever leave your device (includes a full camera-off mode).

---

## Tech Stack

- **Backend:** Python, FastAPI, PyMuPDF (`fitz`), `edge-tts`
- **AI Layer:** Gemini API / LLM with structured JSON outputs
- **Frontend:** HTML, CSS, Vanilla JavaScript
- **Computer Vision:** MediaPipe Face Landmarker (`@mediapipe/tasks-vision`, WebAssembly)

---

## Quick Start

```bash
# 1. Clone the repository
git clone https://github.com/ved838-git/solostudy.git
cd solostudy

# 2. Set up the Python virtual environment
python -m venv .venv
.venv\Scripts\activate  # Windows
# source .venv/bin/activate  # macOS/Linux

# 3. Install dependencies
pip install fastapi uvicorn pymupdf edge-tts python-multipart google-genai

# 4. Run the FastAPI backend
uvicorn backend.main:app --reload
```
