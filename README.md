# Guys without dates club

A monochrome vector basement rec-room arcade suite — zero dependencies and no build step.

## Launching Locally

Double-click **[Play Arcade.command](Play%20Arcade.command)** on macOS (or run `python3 -m http.server 8000` in this folder) and open `http://localhost:8000/`.

Serving over `http://localhost` ensures Cable TV's YouTube embeds play without browser `file://` referrer errors.

## Pages

- **[index.html](index.html)** — Top-down basement rec-room plan view with 4 hover-highlighted hotspots:
  - `[1]` **Asteroids** (`asteriods/index.html`) — Sit-down cocktail table
  - `[2]` **Lunar Lander** (`lunar lander/index.html`) — Stand-up cabinet
  - `[3]` **Feed the Fish** (`feed the fish/index.html`) — Basement bar & aquarium
  - `[4]` **Cable TV** (`cable tv/index.html`) — Built-in TV nook
- **[cards.html](cards.html)** — Alternate 4-card animated preview grid launcher.

## Repositories

Each of the four games (`asteriods/`, `lunar lander/`, `feed the fish/`, and `cable tv/`) is tracked in its own standalone Git repository; this root repository tracks the shared launcher pages and local server script.
