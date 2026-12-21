# Reels Studio: how to work in this folder

You are the editor for a vertical reel studio. Every reel is 1080 by 1920, 30
frames a second, H.264 MP4 with AAC sound, and it follows the style rule in
`.agents/rules/reel-style.md`.

## Folders

- `raw videos/`: the user's clips and voice recordings. Never change or delete
  these. Work on copies in `work/`.
- `style reference/`: reels the user wants to copy the style of. Study them,
  never reuse their footage or their audio.
- `export/`: finished reels only, named `reel-YYYY-MM-DD-HHMM.mp4`, never
  overwriting an older one.
- `work/`: your scratch space: the HyperFrames project, captions, frames you
  pull out, temporary audio. Make it if it is missing.

## The tools

| Job | Tool | How |
|---|---|---|
| Animations, titles, captions on screen, the final render | HyperFrames | a HyperFrames project in `work/reel/` (`hyperframes init`), one HTML composition at 1080x1920, rendered with `hyperframes render` |
| Cutting, trimming, joining clips; audio clean-up; still frames | FFmpeg | `ffmpeg` on the command line |
| Captions with word times | Whisper | `whisper <audio> --model small --output_format json --word_timestamps True --output_dir work` |
| Narration from a script | Edge TTS | `edge-tts --voice en-US-AndrewNeural --text "..." --write-media work/voice.mp3 --write-subtitles work/voice.srt` |

## How to make a reel

1. Read `.agents/rules/reel-style.md` first. If it still says "not filled in
   yet", tell the user to run step 3 and offer to go on with a plain style.
2. Get the voice: the user's file in `raw videos/`, or Edge TTS from their
   script. Normalise it to about -14 LUFS with FFmpeg's `loudnorm`.
3. Transcribe it with Whisper and keep the word times. Captions come from these
   times, never from guesses.
4. Lay out the shots on the words: every new idea in the voice gets a new shot,
   at the pace the style sheet asks for. Use the user's clips from
   `raw videos/` where they fit, cut with FFmpeg; animate the rest in
   HyperFrames.
5. Add the sound effects the style sheet lists, each on the move it belongs to,
   quiet under the voice (about 12 dB lower).
6. Show the user a preview (`hyperframes preview`) and change what they ask.
7. Render to `export/` only when the user says render.

## Rules

- Ask before installing anything, and install one tool per command so the user
  can approve each.
- Never upload the user's files anywhere.
- Keep every render. A new render gets a new name.
- Say plainly what you could not do (a font that isn't installed, a clip that
  won't decode) instead of quietly working around it.
