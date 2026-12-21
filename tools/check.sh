#!/bin/sh
# Checks that the reel studio's tools are installed and prints one line per tool.
# Mac and Linux. On Windows, run each tool with --version instead.

row() { printf '%-12s %s\n' "$1" "$2"; }
have() { command -v "$1" >/dev/null 2>&1; }
missing=0

if have node; then row "Node.js" "$(node --version)"; else row "Node.js" "MISSING (22 or newer)"; missing=1; fi
if have ffmpeg; then row "FFmpeg" "$(ffmpeg -version 2>/dev/null | head -n 1 | cut -d' ' -f3)"; else row "FFmpeg" "MISSING"; missing=1; fi
if have python3; then row "Python" "$(python3 --version 2>&1 | cut -d' ' -f2)"; else row "Python" "MISSING (3.10 or newer)"; missing=1; fi
if have hyperframes; then row "HyperFrames" "$(hyperframes --version 2>/dev/null | head -n 1)"; else row "HyperFrames" "MISSING (npm install -g hyperframes)"; missing=1; fi
if have whisper; then row "Whisper" "installed"; else row "Whisper" "MISSING (pip install -U openai-whisper)"; missing=1; fi
if have edge-tts; then row "Edge TTS" "installed"; else row "Edge TTS" "MISSING (pip install -U edge-tts)"; missing=1; fi

[ "$missing" -eq 0 ] && echo "All set." || echo "Install what's missing, then run this again."
exit "$missing"
