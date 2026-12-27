// CalmStudy AI — Browser Audio, Speech Fallback & PDF File Picker Bridge
(function () {
  const audio = new Audio();
  audio.preload = 'auto';

  let currentMode = 'audio'; // 'audio' | 'speech'
  let speechText = '';
  let speechLang = 'en-IN';
  let speechPlaying = false;
  let objectUrl = null;
  let onProgressCb = null;
  let onEndedCb = null;

  const LANG_BCP47 = {
    Hindi: 'hi-IN',
    English: 'en-IN',
    Bengali: 'bn-IN',
    Tamil: 'ta-IN',
    Telugu: 'te-IN',
    Marathi: 'mr-IN',
  };

  function emitProgress() {
    if (typeof onProgressCb === 'function') {
      if (currentMode === 'audio') {
        const dur = Number.isFinite(audio.duration) ? audio.duration : 0;
        const cur = Number.isFinite(audio.currentTime) ? audio.currentTime : 0;
        onProgressCb(cur, dur, !audio.paused && !audio.ended);
      } else {
        onProgressCb(0, 0, speechPlaying);
      }
    }
  }

  audio.addEventListener('timeupdate', emitProgress);
  audio.addEventListener('loadedmetadata', emitProgress);
  audio.addEventListener('play', emitProgress);
  audio.addEventListener('pause', emitProgress);
  audio.addEventListener('ended', () => {
    emitProgress();
    if (typeof onEndedCb === 'function') {
      onEndedCb();
    }
  });

  function stopSpeech() {
    if ('speechSynthesis' in window) {
      window.speechSynthesis.cancel();
    }
    speechPlaying = false;
  }

  function base64ToBlob(base64, mimeType) {
    const binary = atob(base64);
    const len = binary.length;
    const bytes = new Uint8Array(len);
    for (let i = 0; i < len; i++) {
      bytes[i] = binary.charCodeAt(i);
    }
    return new Blob([bytes], { type: mimeType });
  }

  window.calmAudio = {
    setCallbacks(onProgress, onEnded) {
      onProgressCb = onProgress;
      onEndedCb = onEnded;
    },

    load(audioBase64, fallbackText, language) {
      this.stop();
      speechText = fallbackText || '';
      speechLang = LANG_BCP47[language] || 'en-IN';

      if (objectUrl) {
        URL.revokeObjectURL(objectUrl);
        objectUrl = null;
      }

      if (audioBase64 && audioBase64.length > 0) {
        currentMode = 'audio';
        const blob = base64ToBlob(audioBase64, 'audio/mpeg');
        objectUrl = URL.createObjectURL(blob);
        audio.src = objectUrl;
        audio.load();
      } else {
        currentMode = 'speech';
        audio.removeAttribute('src');
      }
      emitProgress();
    },

    play() {
      if (currentMode === 'audio') {
        return audio.play().catch(() => {});
      }
      if ('speechSynthesis' in window && speechText) {
        stopSpeech();
        const utterance = new SpeechSynthesisUtterance(speechText);
        utterance.lang = speechLang;
        utterance.rate = 0.94;
        utterance.onstart = () => {
          speechPlaying = true;
          emitProgress();
        };
        utterance.onend = () => {
          speechPlaying = false;
          emitProgress();
          if (typeof onEndedCb === 'function') {
            onEndedCb();
          }
        };
        utterance.onerror = () => {
          speechPlaying = false;
          emitProgress();
        };
        window.speechSynthesis.speak(utterance);
      }
    },

    pause() {
      if (currentMode === 'audio') {
        audio.pause();
      } else {
        stopSpeech();
        emitProgress();
      }
    },

    stop() {
      audio.pause();
      try {
        audio.currentTime = 0;
      } catch (_) {}
      stopSpeech();
      emitProgress();
    },

    rewind10s() {
      this.rewind(10);
    },

    rewind(seconds) {
      const delta = Number.isFinite(seconds) && seconds > 0 ? seconds : 10;
      if (currentMode === 'audio') {
        const next = Math.max(0, (audio.currentTime || 0) - delta);
        audio.currentTime = next;
        emitProgress();
      } else if (speechPlaying) {
        this.play();
      }
    },

    seek(seconds) {
      if (currentMode === 'audio' && Number.isFinite(seconds)) {
        const dur = Number.isFinite(audio.duration) ? audio.duration : 0;
        audio.currentTime = Math.max(0, Math.min(seconds, dur));
        emitProgress();
      }
    },

    isPlaying() {
      if (currentMode === 'audio') {
        return !audio.paused && !audio.ended;
      }
      return speechPlaying;
    },
  };

  window.calmPickPdf = function () {
    return new Promise((resolve) => {
      const input = document.createElement('input');
      input.type = 'file';
      input.accept = '.pdf,application/pdf';
      input.style.display = 'none';

      let settled = false;
      const done = (val) => {
        if (settled) return;
        settled = true;
        input.remove();
        resolve(val);
      };

      input.addEventListener('change', () => {
        const file = input.files && input.files[0];
        if (!file) {
          done(null);
          return;
        }
        const reader = new FileReader();
        reader.onload = () => {
          const result = typeof reader.result === 'string' ? reader.result : '';
          const commaIdx = result.indexOf(',');
          const base64 = commaIdx >= 0 ? result.slice(commaIdx + 1) : '';
          done(JSON.stringify({ fileName: file.name, base64 }));
        };
        reader.onerror = () => done(null);
        reader.readAsDataURL(file);
      });

      input.addEventListener('cancel', () => done(null));
      document.body.appendChild(input);
      input.click();
    });
  };
})();
