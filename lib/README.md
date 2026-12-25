# lib/ — the house pack, vendored

`pill_skin.kig` here is a byte-identical copy of `KidulWM/src/ui/pill_skin.kig`, the
same copy kmedia and kidul-browser carry. The house rule is bytes AND pin together:

    PACKET_PIN  theme-linkage-20261213-house-pack-glow
    sha256      2321bef1e1c2728da9ab97c84c19732bbb637d7ba589b398ae1daeb2d42a7903
    source      KidulWM/src/ui/pill_skin.kig  (the origin; this file is a copy of it)
    files       lib/pill_skin.kig, kmedia/src/pill_skin.kig, kidul-browser/src/pill_skin.kig

Re-cut 2026-12-13: the origin fixed one word ("portrait" -> "peek", the vocabulary law) on 12-12 and
the copies here still carried the old text, so the pin named a hash no copy in the tree actually had.
That is the failure this block exists to catch, and it caught nothing — nobody re-hashed. The copies are
now re-vendored from the origin and the pin is cut from the origin's bytes.

Re-hash with `sha256sum lib/pill_skin.kig KidulWM/src/ui/pill_skin.kig` before citing
this figure — a comment edit changes the hash and a stale hash reads as a lie the next
time it is checked.

`dm.kig` is the shim that lets the unmodified bytes say `@import("dm").c`, exactly as
`kmedia/src/dm.kig` does. `c.zig` + `cairo.h` are the cImport chain behind it.

## Why it is here

`docs/law/CONTROLS-BAR.md` §5: the machine's control bar wears the SYSTEM pills pack,
not a game palette, so "a player's colour follows them into the game". A pack may carry
the same nine keys under `[colors]`; there is never a tenth.

## Prove it (do this before claiming the link)

    ~/dev/aig/kig-out/bin/kig build run

    packet pin   theme-linkage-20261210-house-pack-glow
    pillsbar_color #017343          <- the house emerald, from the system theme
    pillsbar_bg   #0A0A0B @ 0.93
    fill alpha    0.30 (flat)
    glow          on
    transparency  bars

Then prove the FILE path, not just the ramp (the styles law's "two proofs"):

    mkdir -p /tmp/packhome/.config/kidulwm
    printf '[colors]\npillsbar_color = "#ff00ff"\n' > /tmp/packhome/.config/kidulwm/theme.toml
    HOME=/tmp/packhome ~/dev/aig/kig-out/bin/kig build run

`pillsbar_color` must answer `#FF00FF`. If it answers emerald, the reader is not
reaching the file and every bar in the game is themed by accident.

Note: changing `HOME` invalidates zig's global cache path, so that second run compiles
from scratch (about a minute). That is the build system, not the reader.
