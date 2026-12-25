# L1 — THE PACK'S OWN ROOM: proof

Docket 2026-12-16 "THE 76% VEIL BLINDS EVERY SKIN". Implemented 2026-12-19. Law: `docs/law/GAMES-TEMPLATE.md`
§4.1 (the stack) and §4.2 (the veil is dead).

    kpoke --theme <pack>/theme.json     a pack's manifest, which may name its own plate
    kpoke --scene <path.png>            the plate directly, for proofs

Both doors land in `render.setScene`, so a manifest and a flag cannot disagree about what "a scene" is.

## 1. WHAT WAS ACTUALLY WRONG (measured, not assumed)

The docket was written the same evening the veil was killed, so half of it was already fixed when this
pass began — checked, not trusted:

  the 76% veil           DEAD since 2026-12-16. `render.draw`: the screen is clear (alpha 0) around the
                         chrome and 91% black under it; the flat 76% black is gone, and `drawGameFrame`
                         paints nothing.
  the cairo image import NOT dead: `vendor/cairo.kig` already declares `cairo_image_surface_create_from_png`,
                         `cairo_set_source_surface`, `cairo_image_surface_get_width/height` and
                         `cairo_surface_status`. The docket's "the app has no cairo image import" was the
                         app's lack of a LOADER, not the binding's lack of a door.
  a pack theme            `render.loadTheme` existed and parsed shape/ink/beds — and NOTHING CALLED IT.
                         `grep -rn loadTheme src/` found the definition and its own comment. A pack could
                         not reach the glass at all: the loader was dead code with a good haircut.
  the veil as a pack value superseded by §4.2, which rules the veil out entirely. The pack's own dial is
                         now `scene_alpha`, default 1.0 (full strength); a pack that wants its own weather
                         over its own room sets it, and that is a design choice, not a default.

So the work was: a scene field, a loader that keeps one surface, a fit, the manifest wired to the glass, a
loud refusal, and a frame measured against its own plate.

## 2. WHAT LANDED

`src/render.kig`

  `Theme.scene` / `scene_fit` / `scene_alpha` — the plate is a pack value, not a constant.
  `coverRect` / `containRect` — pure fit maths, no pixels, so the two shapes (plate, canvas) meet in one
      testable place. cover = fill and crop (the default: a room with letterbox bars is a picture frame);
      contain = whole plate, theme floor in the bars.
  `loadScene` — ONE surface, loaded once, refused once: a bad path is remembered as `refused`, so a
      missing plate cannot flood the log at 60 Hz.
  `setScene` — the single door for both the manifest and the command line.
  `resolvePackPath` — a pack is a DIRECTORY: `"scene": "room.png"` means the file beside the manifest,
      never one in whatever directory the process started in.
  `paintScene` — full strength (`cairo_paint`) under everything; the gradient room is the FALLBACK, an
      alternative and never a layer (a scene under a wash is the veil again, with extra steps).
  `loadTheme` — parses `scene`, `scene_fit`, `scene_alpha`, and prints the refusal when a manifest names a
      plate that will not open.

`src/main.kig` — `--theme PATH` and `--scene PATH`, both spellings (`--x v`, `--x=v`), one mapper, and any
unknown flag stays fatal. Two new tests in `render.kig` (230/230 pass, was 228).

## 3. THE MEASUREMENTS

A plate at canvas size (the skins are 1920x1080), painted at full alpha, compared pixel for pixel against
the source PNG. `luma = 0.2126R + 0.7152G + 0.0722B`.

### 3.1 the exact-luma plate — `l1-plate-bands-source.png` -> `l1-scene-plate-bands.png`

Three flat bands of known luma in the left margin (x < 370, outside the machine's own rule at x=370):

    band A  x  10..110   source 117.0   rendered 117.00   delta +0.00
    band B  x 130..230   source  25.0   rendered  25.00   delta +0.00
    band C  x 250..350   source 200.0   rendered 117.46   delta -82.54  <- NOT the plate's fault

Band C sits under the machine's own light, and the corner under the top band's fade. That is chrome over
the plate, which the law allows. Where nothing paints over it, the plate is the source, to the hundredth.

### 3.2 the cave skin — `cave-scene-1x.png` -> `l1-scene-cave-idle.png` (the docket's own test)

The docket: "a rendered frame from that pack measures the scene's side strip within 10 luma of the
composed PNG".

    side strip   x 120..194   source 121.4   rendered 130.6   DELTA 9.2 luma   (limit 10)
    mid-left     x  40..320   source 113.5   rendered 117.1   delta 3.6
    corner       x   0..120   source  25.6   rendered  23.1   delta 2.5
    per-pixel, clean box (40,400)-(320,700): median 0.00, p1 0.00 — most pixels are EXACT;
      the outliers are the machine's lights painted over them, not the plate being dimmed.

The strip's +9.2 is the rail's light, not a veil: the same plate is 117.00-exact in §3.1 where no rail
crosses it. The docket's 10-luma bar passes on the strip and by a mile everywhere else.

### 3.3 the refusal is loud and the fallback is the theme's room

    kpoke --scene /nope/x.png
      kpoke: scene '/nope/x.png' refused — cairo will not open it (missing, or not a PNG). The theme's room stands.
    kpoke --theme /nope/theme.json
      kpoke: theme '/nope/theme.json' refused (missing, unreadable, or not JSON) — house dress stands.

`l1-scene-refused-idle.png` is pixel-identical to the no-flag baseline in the left band (max diff 0.00):
a refused plate leaves the room standing and nothing half-painted behind it.

### 3.4 both doors, one room

`--theme testdata/cave-pack/theme.json` (which names `"scene": "room.png"`, resolved beside the manifest)
against `--scene docs/art/skins/cave-scene-1x.png`: mean |diff| 0.02 luma over the left band, max 8.49 —
the same room, with the ribbon's light at a different phase between the two runs.
`l1-scene-manifest-idle.png` vs `l1-scene-cave-idle.png`.

## 4. THE GATE

`./run.sh` — green through step 7 (the glass on Wayland, 30 frames closed):

    1.  w7 byte-identical, layout.kig + reel_motion.kig pins held
    1b. the house mark: three copies agree
    2.  230/230 tests pass
    2b. the drawn lines are the paid lines
    4.  17 proof frames at 1920x1080
    5.  200-spin session, ledger BALANCED
    5b. 6 illegal presses, 0 failures
    7.  glass: closed after 30 frames

AND A STALE PIN, FOUND ON THE WAY IN: `run.sh` step 1 was RED before this pass touched anything, because
the 2026-12-18 "pots: parked at home" commit changed `layout.kig` (`pot_show_looping = false`) and did not
re-cut `LAYOUT_SHA`. A proof command that dies at step 1 proves nothing downstream, and everything after it
in this tree had been unproven since that commit. Re-cut from the bytes on disk, with the reason in the
comment.

## 5. WHAT A PACK NOW IS

    <pack>/
      theme.json     { "scene": "room.png", "scene_fit": "cover", "scene_alpha": 1.0, ... shape, inks, beds }
      room.png       1920x1080 (any size: cover fits it)

The licence/provenance gate for a shipped scene is the art-tier gate (`docs/law/GAMES-TEMPLATE.md` 8-10 and
the raster-import tier rules): a scene that ships in a pack carries its provenance and its licence, and its
8-year-old verdict, exactly like a card face. That gate is NOT loosened by this loader — the loader will
happily open any PNG a path gives it, which is precisely why the pack manifest that grants the path is the
thing the gate vets.
