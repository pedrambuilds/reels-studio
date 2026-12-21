# Step 3: turn viral reels into your style sheet

Drop 2 or 3 reels into `style reference/`, then paste this:

```
Study every video in "style reference" and write my style sheet.

For each reel:
1. Pull a frame every half second with FFmpeg, and a frame at every cut
   (ffmpeg -vf "select='gt(scene,0.3)',showinfo"). Look at the frames.
2. Pull the audio and transcribe it with Whisper, with word times.
3. Measure the sound with FFmpeg: loudness over time (ebur128) and where the
   big hits are.

Then write what they have in common, with numbers, into
.agents/rules/reel-style.md, replacing what's there:
- Pace: seconds per shot at the start, in the middle and at the end.
- Transitions: which kinds (hard cut, whip, zoom punch, slide, match cut),
  how long each takes, and where they fall (on a word, on a beat).
- Animations: how text and shapes come in and go out, easing, overshoot,
  3D or flat, motion blur.
- Captions: words per caption, font style, size, case, colour, position,
  highlight on the spoken word.
- Colour: background, main colours, contrast.
- Sound: music or not, its tempo, the effects (whoosh, pop, riser, bass hit)
  and on what they land, and how loud under the voice.
- The first 3 seconds: exactly what happens, shot by shot.
- The ending: how it ends and how long it holds.

Write it as instructions for yourself ("cut every 1.2 s in the first 5 s"),
not as a description. Keep it under 10,000 characters, and add at the top:
"Follow this for every reel in this folder."
Use the reels only to learn the style. Never copy their footage, audio,
text or logos into my reels.
```

When it's done, open **Customizations > Rules** and check that `reel-style`
is there and set to **Always On**. Every reel you make now follows it. Add more
reels and run this again whenever you want the style to change.
