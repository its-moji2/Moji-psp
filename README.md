# MOJI: Open World Survival — PSP build-ready source

This archive contains the MOJI prototype source and build automation.

## What is included
- First-person movement and camera
- Basic 3D outdoor scene
- Collectible trees and rocks
- Wood and stone counters
- HP, hunger, thirst and stamina HUD
- Sprinting and resource gathering
- Makefile for PSPSDK
- GitHub Actions workflow that can compile the project and publish `EBOOT.PBP` as an artifact

## Important status
This is **build-ready source**, not a precompiled game. This environment does not have PSPSDK installed, so no `EBOOT.PBP` has been generated or tested here.

## Build locally
Use Linux or Ubuntu under WSL with PSPSDK installed and available in `PATH`:

```bash
./build.sh
```

If `make` completes successfully, it should create `EBOOT.PBP`.

## Build using GitHub Actions
1. Create a new GitHub repository.
2. Upload the contents of this folder to the repository (keep the `.github/workflows/build.yml` path).
3. Open the repository's **Actions** tab.
4. Select **Build MOJI PSP**, then **Run workflow** (or push to `main`).
5. When the run finishes successfully, open the run and download the `MOJI-EBOOT-PBP` artifact.
6. Extract `EBOOT.PBP` and copy it to:

   `PSP/GAME/MOJI/EBOOT.PBP`

7. Open PPSSPP and launch MOJI from the Games/Homebrew list.

## Controls
- Analog stick: move forward/back and look left/right
- D-pad: move
- CROSS: sprint
- CIRCLE: gather the closest tree or rock

## Current limitations
This prototype does not yet contain villages, NPC routines, animals, doors, crafting menus, building placement, saving, or a streamed large world. Those are planned systems, not implemented features. The game must be tested in PPSSPP after a successful build.

## If the build fails
The GitHub Actions log will show the exact compiler or toolchain error. Save or copy that log so the source can be corrected against the actual error.
