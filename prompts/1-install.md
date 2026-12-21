# Step 2: install the four tools

Paste this into Antigravity's agent panel:

```
Set up this folder as my reel studio. Read AGENTS.md first.

Check which of these I already have, and install only what's missing, one
command at a time so I can approve each:
1. Node.js 22 or newer
2. FFmpeg
3. Python 3.10 or newer
4. HyperFrames (npm install -g hyperframes)
5. Whisper (pip install -U openai-whisper)
6. Edge TTS (pip install -U edge-tts)

Use what fits my computer: Homebrew on a Mac, winget on Windows, apt on Linux.
When everything is in, run tools/check.sh (on Windows, run each tool with
--version instead) and show me the result as a short table.
Then make the folder work/ and run "hyperframes init" inside it as work/reel.
```

The first Whisper run downloads its speech model (a few hundred megabytes),
once.
