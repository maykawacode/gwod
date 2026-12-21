# Lunar Lander

A standalone, single-file HTML5 arcade game inspired by Atari's 1979 classic — zero dependencies, no build step, and no local server required.

Navigate the lunar module through low-G space inertia and touch down gently on flat landing ledges without running out of fuel.

## Playing

Just open `index.html` directly in any modern browser.

## Controls

| Key | Action |
|---|---|
| **S** or **Enter** | Start the game, start the next approach, or play again |
| **← / →** or **A / D** | Rotate lander (clamped to ±90°) |
| **↑**, **W**, or **Space** | Fire main thruster |
| **P** | Pause / resume |
| **M** | Mute / unmute audio |

## Landing & Scoring

Narrower ledges score higher (`2X` through `5X`). The camera automatically cuts to a close-up view when descending near the surface.

- **Perfect landing** (vertical speed ≤ 6, horizontal speed ≤ 8, tilt ≤ 7°): `50 × multiplier` points + `300` bonus fuel.
- **Safe landing** (vertical speed 7–10, horizontal speed ≤ 8, tilt ≤ 7°): `50 × multiplier` points + `200` bonus fuel.
- **Hard landing** (vertical speed 11–17, horizontal speed 9–14, or tilt 8°–14°): Major systems damaged, crew marooned — `15 × multiplier` points and no fuel change.
- **Crash** (too fast, badly tilted, or hitting rough terrain): No survivors — no extra fuel penalty. Running out of fuel ends the game.

## Architecture

Everything lives in [index.html](index.html):
- **Configuration (`CONFIG`)**: Gravity, thrust, fuel burn, landing tolerances, zoom thresholds, and scale all in one place.
- **Synthesized Web Audio**: Deep rocket thruster rumble, low-fuel cockpit alarm (speeds up when critical), landing chime, hard-landing crunch, and crash explosion — generated with no external audio files.
- **Procedural 1979-style terrain**: Shuffled stepped mountain landforms with capped peaks and 7 landing ledges generated fresh for every run.
