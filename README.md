# Reels Studio

A free studio for animated reels on your own computer. Open this folder in
**Google Antigravity**, and its agent makes your reels with four free tools:

| Tool | What it does here |
|---|---|
| **HyperFrames** | the animations: titles, shapes, 3D type, every move on screen |
| **FFmpeg** | the cuts: trims your clips, joins them, exports the MP4 |
| **Whisper** | the captions: turns your voice into words with their exact times |
| **Edge TTS** | the narration, if you'd rather not record your own voice |

Nothing here costs money. Antigravity has a free plan, and the four tools are
free and open source. The cuts, the captions and the render all run on your computer.

## The setup, in four steps

### 1. The folder

Download this folder (green **Code** button, then **Download ZIP**) and unzip
it, and rename it `Reels Studio` if you like. It already has the three folders
inside it:

```
Reels Studio/
  raw videos/        your clips and your voice recordings
  style reference/   2 or 3 viral reels whose style you want
  export/            your finished reels land here
```

Open **Antigravity**, then drag the folder into it (or **File > Open Folder**).

### 2. The four tools

Paste [`prompts/1-install.md`](prompts/1-install.md) into the agent panel.
It checks what you already have and installs the rest. Each install is a
command it asks you to approve: click **Accept** on each one.

### 3. Your style (the trick)

Drop 2 or 3 viral reels into `style reference/`. Then paste
[`prompts/2-style-sheet.md`](prompts/2-style-sheet.md). The agent studies
their transitions, animations and sound, frame by frame, and writes your style
sheet into `.agents/rules/reel-style.md`.

That file is a **rule**: Antigravity reads it before every reel, so every reel
you make follows it. Check it in **Customizations > Rules**.

### 4. Your reel

Put your voice recording in `raw videos/` (or write a script and let Edge TTS
read it). Then paste [`prompts/3-render.md`](prompts/3-render.md) with the file
name. Ask for changes in plain words ("bigger captions", "a pop on every new
word", "a different font"), then say **render**. Your reel is in `export/`.

## What's in here

| File | What it is |
|---|---|
| `AGENTS.md` | how the agent works in this folder: which tool does what, where files go |
| `.agents/rules/reel-style.md` | your style sheet, a rule every reel follows (filled in by step 3) |
| `prompts/` | the three prompts, one per step |
| `tools/check.sh` | checks the four tools are installed (Mac and Linux) |

## Good to know

- **Antigravity's free plan** has a weekly limit on the agent. A reel takes a
  handful of requests; if you hit the limit, it resets the next week.
- **Edge TTS** uses Microsoft Edge's online voices, so it needs the internet.
  Everything else works offline once installed.
- **Use reels you have the right to use** as style references. The agent copies
  their style (timing, moves, sound), never their footage.
- Your clips, references and renders are in `.gitignore`, so they never end up
  on GitHub if you put your studio there.

MIT licence.
