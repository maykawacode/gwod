# Feed the Fish

A standalone, single-file HTML5 monochrome vector arcade game — zero dependencies, no build step, and no local server required.

Drop fish food into the basement-bar aquarium to keep the oversized barracuda fed without fouling the water or clogging the filter.

## Playing

Just open `index.html` directly in any modern browser.

## Controls

| Key | Action |
|---|---|
| **S** or **Enter** | Start the game or play again |
| **← / →** or **A / D** | Move the fish-food shaker |
| **Space** or **↓** | Drop a food pellet |
| **P** | Pause / resume |
| **M** | Mute / unmute audio |

## Gameplay & Scoring

- **Lead your drops**: The barracuda lunges for pellets sinking in front of its jaw (`+10` pts, scaling to `+20` at streak 3+ and `+30` at streak 6+, refilling `+24%` hunger and slightly restoring water quality).
- **Bubbler updraft**: Rising bubbles near the middle of the tank lift and scatter pellets off-target.
- **Filter suction & rotting waste**: Pellets sucked into the left filter intake (`-12%` water) or left uneaten on the beer bottle/sand (`-8%` water) foul the tank and reset your streak.
- **Game over**: Letting `HUNGER` or `WATER` reach `0%` ends the run.

## Architecture

Everything lives in [index.html](index.html):
- **Configuration (`CONFIG`)**: Tank layout, filter/bubbler currents, barracuda speed/scale, and meter thresholds in one place.
- **Synthesized Web Audio**: Shaker rattle, water plop, barracuda jaw chomp, ambient bubble blips, foul buzz, and warning beeps — generated with no external audio files.
- **Monochrome vector Canvas**: Basement bar, rippling tank surface, sand/pebbles, filter, bubbler, tilted longneck beer bottle, and an animated oversized barracuda.
