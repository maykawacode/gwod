# Cable TV

An interactive single-file monochrome vector retro basement TV & 21-channel rotary cable box — zero build step, native Canvas 2D vector art, synthesized Web Audio, and a persistent YouTube IFrame API player embedded inside the 4:3 CRT screen.

## Running

YouTube embeds require an `http://` or `https://` origin (opening `index.html` directly via `file://` triggers YouTube Error 153). Play via GitHub Pages or start a local static server from the repository root:

```bash
python3 -m http.server 8000
```

Then open `http://localhost:8000/cable-tv/index.html`.

## Controls

| Input | Action |
|---|---|
| **← / →**, click/scroll dial, or **◀ / ▶** | Change channel (1–21) |
| **0–9** | Type a channel number (1–21) directly |
| **↑ / ↓**, or click/scroll **VOL** knob | Adjust volume (0–10) |
| **P** or click **PWR** | Power TV on / off |
| **M** | Mute / unmute audio |
| **Q** | Quit back to the basement launcher |

## Customizing Channels

Edit the `CHANNELS` array near the top of [index.html](index.html) (`ch: 1..21`). Paste any YouTube video ID or URL (`watch?v=...`, `youtu.be/...`, `embed/...`, including `&t=` start timestamps) into `video`. Add `fit: 'letterbox'` for widescreen films so they letterbox cleanly inside the 4:3 CRT.
