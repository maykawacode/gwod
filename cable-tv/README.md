# Cable TV

An interactive single-file retro basement TV & 21-channel rotary cable box — zero build step, native Canvas 2D vector art, synthesized Web Audio, and a hybrid HTML5 MP4 / YouTube player inside the 4:3 CRT screen.

## Running

Play online on GitHub Pages, or start a local static server from the repository root:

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

Edit the `CHANNELS` array near the top of [index.html](index.html) (`ch: 1..21`). Paste either a direct `.mp4`/`.webm` stream URL (such as Archive.org for ad-free playback) or any YouTube URL/ID into `video`. Optional properties: `start` (seconds) to begin partway into an episode, and `fit: 'letterbox'` for widescreen films.
