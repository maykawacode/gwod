# Guys without dates club

A retro basement rec-room arcade suite — zero dependencies, no build step, native Canvas 2D art, and synthesized Web Audio.

**Play online:** https://maykawacode.github.io/gwod/

## Inside the Basement

Open [index.html](index.html) and hover the room (or press **1–4**) to pick a game. Press **Q** inside any game to fade back to the basement.

- `[1]` **Asteroids** ([asteroids/index.html](asteroids/index.html)) — Sit-down cocktail table
- `[2]` **Lunar Lander** ([lunar-lander/index.html](lunar-lander/index.html)) — Stand-up cabinet
- `[3]` **Feed the Fish** ([feed-the-fish/index.html](feed-the-fish/index.html)) — Basement bar & aquarium
- `[4]` **Cable TV** ([cable-tv/index.html](cable-tv/index.html)) — 21-channel rotary cable box & built-in CRT

## Running Locally

Start any local static server from this folder so Cable TV's YouTube embeds run over `http://localhost` (rather than `file://`):

```bash
python3 -m http.server 8000
```

Then open `http://localhost:8000/`.
