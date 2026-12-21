# Asteroids

A standalone, single-file HTML5 arcade space shooter — zero dependencies, no build step, and no local server required.

Originally inspired by Dan Shiffman's Coding Train p5.js tutorial, refactored into a single self-contained `index.html` using native Canvas 2D and synthesized Web Audio.

Clear every asteroid to finish a level; each level has 50% more asteroids than the last.

## Playing

Just open `index.html` directly in any modern browser.

## Controls

| Key | Action |
|---|---|
| **S** | Start the game, start the next level, or play again after game over |
| **← / →** or **A / D** | Turn |
| **↑** or **W** | Thrust |
| **Space** | Fire |
| **B** | Panic bomb: destroys every asteroid near the ship (one per level) |
| **P** | Pause / resume |
| **M** | Mute / unmute audio |

Large asteroids split in two when shot (10 points each). Partway through each
level an explosive (purple) asteroid appears: hitting it breaks up every
asteroid on screen. Later, a UFO flies across firing at random; shooting it
down is worth 1000 points.

## Architecture

Everything lives in [index.html](index.html):
- **Configuration (`CONFIG`)**: Every gameplay number, speed, size, score, and timing in one place.
- **Synthesized Web Audio**: Classic arcade sound effects (laser, asteroid crunch, deep rocket thrust, explosion, UFO warble, level fanfare, and a 128 BPM breakbeat-synth groove) generated on the fly with no external audio files.
- **Fixed 60 Hz simulation**: Decoupled from display refresh rate so gameplay speed stays identical on 60 Hz, 120 Hz, and 144 Hz screens, with HiDPI/Retina canvas rendering.
- **Flat plain-object state**: Ship, UFO, asteroids, lasers, explosions, and fireworks are simple data objects updated and drawn in one straightforward loop.
