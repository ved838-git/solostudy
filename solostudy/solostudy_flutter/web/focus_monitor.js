// CalmStudy AI — 100% Local On-Device Focus Guard (MediaPipe Face Landmarker)
// Zero video frames ever leave the user's browser.

const MEDIAPIPE_ESM =
  'https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@0.10.14/+esm';
const MEDIAPIPE_WASM =
  'https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@0.10.14/wasm';
const FACE_LANDMARKER_MODEL =
  'https://storage.googleapis.com/mediapipe-models/face_landmarker/face_landmarker/float16/1/face_landmarker.task';

const SAMPLE_INTERVAL_MS = 200; // 5 FPS throttled loop for low CPU
const LOOK_AWAY_YAW_DEG = 25;
const LOOK_AWAY_THRESHOLD_MS = 15000; // > 15s continuous out-of-focus -> gentle beep + 2 options
const BLINK_SCORE_THRESHOLD = 0.6;
const FATIGUE_THRESHOLD_MS = 2500; // > 2.5s eyes closed

let audioCtx = null;

function playGentleBeep() {
  try {
    const AudioContextClass = window.AudioContext || window.webkitAudioContext;
    if (!AudioContextClass) return;
    if (!audioCtx) audioCtx = new AudioContextClass();
    if (audioCtx.state === 'suspended') {
      audioCtx.resume();
    }

    const now = audioCtx.currentTime;
    // Soft, pleasant two-tone calm beep (520Hz -> 660Hz) so it gets attention without startling
    [
      { freq: 520, start: now, dur: 0.16 },
      { freq: 660, start: now + 0.19, dur: 0.22 },
    ].forEach(({ freq, start, dur }) => {
      const osc = audioCtx.createOscillator();
      const gain = audioCtx.createGain();
      osc.type = 'sine';
      osc.frequency.setValueAtTime(freq, start);
      gain.gain.setValueAtTime(0.001, start);
      gain.gain.exponentialRampToValueAtTime(0.16, start + 0.025);
      gain.gain.exponentialRampToValueAtTime(0.001, start + dur);
      osc.connect(gain);
      gain.connect(audioCtx.destination);
      osc.start(start);
      osc.stop(start + dur + 0.02);
    });
  } catch (_) {}
}

let faceLandmarker = null;
let mediaStream = null;
let pollTimer = null;
let lastVideoTime = -1;

let lookAwaySince = null;
let fatigueSince = null;
let distractedTriggered = false;
let fatigueTriggered = false;

let onDistractedCb = null;
let onFatigueCb = null;
let onStatusCb = null;

function setPillStatus(text, isAmber = false) {
  const label = document.getElementById('focus-guard-label');
  const dot = document.getElementById('focus-guard-dot');
  if (label) label.textContent = text;
  if (dot) {
    if (isAmber) {
      dot.classList.add('amber');
    } else {
      dot.classList.remove('amber');
    }
  }
  if (typeof onStatusCb === 'function') {
    onStatusCb(text);
  }
}

async function ensureFaceLandmarker() {
  if (faceLandmarker) return faceLandmarker;

  const vision = await import(MEDIAPIPE_ESM);
  const filesetResolver = await vision.FilesetResolver.forVisionTasks(
    MEDIAPIPE_WASM
  );

  // Try GPU first for lowest CPU usage; fall back cleanly to CPU if WebGL is unavailable.
  for (const delegate of ['GPU', 'CPU']) {
    try {
      faceLandmarker = await vision.FaceLandmarker.createFromOptions(
        filesetResolver,
        {
          baseOptions: {
            modelAssetPath: FACE_LANDMARKER_MODEL,
            delegate,
          },
          runningMode: 'VIDEO',
          outputFaceBlendshapes: true,
          outputFacialTransformationMatrixes: true,
          numFaces: 1,
        }
      );
      return faceLandmarker;
    } catch (err) {
      if (delegate === 'CPU') throw err;
    }
  }
  return faceLandmarker;
}

function extractYawDegrees(matrixData) {
  if (!matrixData || matrixData.length < 16) return 0;
  // MediaPipe facialTransformationMatrixes are 4x4 column-major matrices.
  const r02 = matrixData[8];
  const r22 = matrixData[10];
  return (Math.atan2(r02, r22) * 180) / Math.PI;
}

function getBlendshapeScore(categories, name) {
  if (!Array.isArray(categories)) return 0;
  const item = categories.find((c) => c.categoryName === name);
  return item ? item.score : 0;
}

function resetTimers() {
  lookAwaySince = null;
  fatigueSince = null;
  distractedTriggered = false;
  fatigueTriggered = false;
}

function inspectFrame(video) {
  if (!faceLandmarker || !video || video.readyState < 2) return;

  const nowMs = performance.now();
  if (video.currentTime === lastVideoTime) return;
  lastVideoTime = video.currentTime;

  let result;
  try {
    result = faceLandmarker.detectForVideo(video, nowMs);
  } catch (_) {
    return;
  }

  const hasFace =
    Array.isArray(result.faceLandmarks) && result.faceLandmarks.length > 0;

  let yawDeg = 0;
  if (
    hasFace &&
    Array.isArray(result.facialTransformationMatrixes) &&
    result.facialTransformationMatrixes.length > 0
  ) {
    yawDeg = extractYawDegrees(result.facialTransformationMatrixes[0].data);
  }

  let blinkLeft = 0;
  let blinkRight = 0;
  if (
    hasFace &&
    Array.isArray(result.faceBlendshapes) &&
    result.faceBlendshapes.length > 0
  ) {
    const categories = result.faceBlendshapes[0].categories;
    blinkLeft = getBlendshapeScore(categories, 'eyeBlinkLeft');
    blinkRight = getBlendshapeScore(categories, 'eyeBlinkRight');
  }

  const isAudioPlaying =
    window.calmAudio && typeof window.calmAudio.isPlaying === 'function'
      ? window.calmAudio.isPlaying()
      : false;

  const lookingAway = !hasFace || Math.abs(yawDeg) > LOOK_AWAY_YAW_DEG;
  const eyesClosed =
    hasFace &&
    blinkLeft > BLINK_SCORE_THRESHOLD &&
    blinkRight > BLINK_SCORE_THRESHOLD;

  const roundedYaw = Math.round(yawDeg);

  // Even while audio is paused, show real-time face & eye tracking telemetry in the local pill
  if (!isAudioPlaying) {
    resetTimers();
    if (!hasFace) {
      setPillStatus('Focus Guard: No face in frame (100% Local)', true);
    } else if (eyesClosed) {
      setPillStatus('Focus Guard: Eyes closed detected (100% Local)', true);
    } else if (lookingAway) {
      setPillStatus(
        `Focus Guard: Turned away (${roundedYaw}°) • 100% Local`,
        true
      );
    } else {
      setPillStatus(
        `Focus Guard: Focused (${roundedYaw}°) • 100% Local • No Video Uploaded`,
        false
      );
    }
    return;
  }

  // Signal 1: Out-of-Focus / Look-Away (> 15s continuously while audio is playing)
  if (lookingAway) {
    if (lookAwaySince === null) lookAwaySince = nowMs;
    const elapsedSec = ((nowMs - lookAwaySince) / 1000).toFixed(1);
    setPillStatus(
      !hasFace
        ? `Focus Guard: Out of focus (${elapsedSec}s / 15s) • 100% Local`
        : `Focus Guard: Looking away (${roundedYaw}°, ${elapsedSec}s / 15s) • 100% Local`,
      true
    );
    if (!distractedTriggered && nowMs - lookAwaySince >= LOOK_AWAY_THRESHOLD_MS) {
      distractedTriggered = true;
      lookAwaySince = null;
      playGentleBeep();
      if (typeof onDistractedCb === 'function') {
        onDistractedCb();
      }
      return;
    }
  } else {
    lookAwaySince = null;
    distractedTriggered = false;
  }

  // Signal 2: Drowsiness / Zoning Out (both eyes blink > 0.6 for > 2.5s while playing)
  if (eyesClosed) {
    if (fatigueSince === null) fatigueSince = nowMs;
    const elapsedSec = ((nowMs - fatigueSince) / 1000).toFixed(1);
    setPillStatus(
      `Focus Guard: Eyes closed (${elapsedSec}s) • 100% Local`,
      true
    );
    if (!fatigueTriggered && nowMs - fatigueSince >= FATIGUE_THRESHOLD_MS) {
      fatigueTriggered = true;
      fatigueSince = null;
      if (typeof onFatigueCb === 'function') {
        onFatigueCb();
      }
      return;
    }
  } else {
    fatigueSince = null;
    fatigueTriggered = false;
  }

  if (!lookingAway && !eyesClosed) {
    setPillStatus(
      `Focus Guard: Focused (${roundedYaw}°) • 100% Local • No Video Uploaded`,
      false
    );
  }
}

export async function startFocusGuard(onDistracted, onFatigue, onStatus) {
  stopFocusGuard();
  onDistractedCb = onDistracted;
  onFatigueCb = onFatigue;
  onStatusCb = onStatus;

  if (!navigator.mediaDevices || !navigator.mediaDevices.getUserMedia) {
    return 'Webcam access requires a secure browser context (http://localhost or https).';
  }

  const container = document.getElementById('focus-guard-container');
  const video = document.getElementById('focus-guard-video');
  if (!container || !video) {
    return 'Focus Guard preview element was not found.';
  }

  try {
    setPillStatus('Focus Guard: Requesting local webcam...', true);
    container.classList.add('active');

    mediaStream = await navigator.mediaDevices.getUserMedia({
      video: { width: 320, height: 240, facingMode: 'user' },
      audio: false,
    });
    video.srcObject = mediaStream;
    await video.play();

    setPillStatus('Focus Guard: Loading MediaPipe face model...', true);
    await ensureFaceLandmarker();
    resetTimers();
    setPillStatus(
      'Focus Guard: Active (100% Local • No Video Uploaded)',
      false
    );

    pollTimer = window.setInterval(() => inspectFrame(video), SAMPLE_INTERVAL_MS);
    return null;
  } catch (err) {
    stopFocusGuard();
    return `Could not start Focus Guard: ${err?.message || err}`;
  }
}

export function stopFocusGuard() {
  if (pollTimer !== null) {
    window.clearInterval(pollTimer);
    pollTimer = null;
  }

  if (mediaStream) {
    for (const track of mediaStream.getTracks()) {
      track.stop();
    }
    mediaStream = null;
  }

  const video = document.getElementById('focus-guard-video');
  if (video) {
    video.pause();
    video.srcObject = null;
  }

  const container = document.getElementById('focus-guard-container');
  if (container) {
    container.classList.remove('active');
  }

  resetTimers();
}

window.calmFocusGuard = {
  start: startFocusGuard,
  stop: stopFocusGuard,
};
