# THE MARK — two candidates open (2026-12-19)

Barticus, in the room, same evening:

> *"on the emerald with the keyhole cuts 'try with a bigger keyhole' 'not huge' BUT bigger & make sure it is
> 'centered-up/down/left/right' ... it looks a little funny now at the smaller sizes BUT if the keyhole is
> more dominant 'not too much' but is more obvious at a small size 'it could be a keeper'"*

> *"can you also try the original emerald on the MISO/kidulstuff/gem....emerald...png upside down & then with
> the keyhole in that one >> that shading on the inside is really good 'a couple sections "too white" BUT the
> shading on the inside of the original is next level & i want to see if we can make it look like our logo
> with & with out the keyhole"*

## A. SHIPPED — the house mark, keyhole enlarged and centred

`mark-keyhole-138.png` is the master's current cut: the keyhole is 35% taller (223 -> 309 px on the 645 x 929
master) and sits on the STONE'S OWN CENTRE instead of 23 px low. Method, and the reason it is safe: the old
hole was measured (flood-fill from the centre), scaled 1.38 about its own centre, re-placed on the stone's
alpha bbox centre, punched with a darkened inner wall, and the asset re-embedded.

Re-pinned in the same series because the house mark is ONE mark in FIVE places + the drive:

    KidulWM  src/ui/assets/kidul/emblem.png + emblem-master.png   (src/ui/emblem.kig PINNED_SHA256)
    kidul-browser  src/assets/kidul/emblem.png                    (src/Emblem.kig  PINNED_SHA256)
    kmedia   src/player/assets/emblem.png                          (src/player/emblem.kig PINNED_SHA256)
    kidulgames W8-app  src/assets/kidul/emblem.png                 (kcontrols.mark_pin + run.sh MARK_PIN)
    the KSD drive/usr/local/share/kidul/mark.png                        (the one file every app reads)

Old bytes kept as `src/assets/kidul/emblem-orig.png` in the game tree and `emblem-master-orig.png` beside the
master. `run.sh` proves the parity: "emblem.png … (three copies agree)".

## B. CANDIDATE — the MISO emerald, upside down

Source: `/run/media/dad/MISO_EFI/kidulStuff/Gem 02 — Kite-Cut Emerald.png`, 2048 x 2048 RGBA with a
transparent ground, sha256 `0d2fe372…d5294`. Copied in as `miso-emerald-source.png`.

- **A** `miso-A-no-keyhole.png` — rotated 180, highlights given a soft knee above 0.70 luma (the "couple of
  sections too white"), NO keyhole.
- **B** `miso-B-keyhole.png` — the same stone with the house keyhole at 30% of the stone's height, dropped 3%
  to sit on the VISUAL centre (the stone widens at the base, so the geometric centre reads high).
- **C** `miso-C-keyhole-big.png` — keyhole at 36%.

`emerald-study.png` (first pass, unkneed) and `emerald-study2.png` (A/B/C/D with a size ladder from 128 down to
16 px) are the sheets to judge.

THE HONEST READ, for the record: the MISO stone's internal shading is the best emerald art we have, but as a
LOGO it is busy — below about 40 px the stepped facets turn the mark into noise and the keyhole has to fight
them. C holds up best of the MISO three. Our own vector mark still wins on silhouette at 16 px, and it is the
only one that is ours and vector-crisp. Not ruled: his eye decides.
