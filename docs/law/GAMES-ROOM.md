# THE GAMES ROOM — the seat, the door, the size

Barticus, 2026-12-19: *"this version of this game will never be online ONLY 'a public profiles 1of3-5 games' in
the games Play pill ... they should not be able to see anything except only what they need ... 'isolate NOT
suffocate' could be a motto!"*

## The seat

    kpoke   cued   restricted   /usr/local/bin/kpoke-kgames        (bill.kush)

- **cued**: absent until the Play pill asks for it; dead after exit; kushd respawns nothing.
- **restricted**: public uid, `PR_SET_NO_NEW_PRIVS`, capability bounding set cut. A game cannot gain
  privilege, cannot become root, cannot touch an organ.
- the face **cues** this act; it never forks it. A fork would inherit the conductor (uid 990) — a game must
  be born as the public seat.
- the whole brig (namespaces, a bound root, no network interface at all) is the next piece of kushd work:
  `kushd/docs/public-profile.md` §2. Tonight the game is identity-walled, not yet visibility-walled, and the
  doc says so rather than implying otherwise.

## The door

`/usr/local/bin/kpoke-kgames` is the whole door: set the sound palette, exec the game. The jungle plate and
the mark are EMBEDDED in the binary, so there is no art path to lose on the drive.

## The sound — three steps, in order

1. `$XDG_RUNTIME_DIR/ksound.sock` — `play <abs path> <gain>`. The loudness governor plays the clip, so a game
   never owns a stream and ksound stays the sole governor (house law).
2. `/usr/bin/pw-play --volume=<g> <path>` — the fallback, because the drive's ksound (2026-11-01) predates the
   clip verb and answers `ERR`. `pw-cat` + the `pw-play` symlink were installed on the drive for this, and
   verified to load against the drive's own libs (libpipewire 1.6.9; sndfile, vorbis, FLAC, opus, mpg123 all
   present).
3. Silence — if neither exists. A game with no sound must still play; a missing speaker is never a crash.

Palette: `/usr/local/share/kidulgames/sfx`, 14 clips, 826K, read-only data. `W13_SFX_DIR` points at it.

## The size — the number he asked for

Measured tonight:

| thing | size |
|---|---|
| kpoke (jungle machine, plate + mark embedded) | 11 MB |
| kreef (the earlier reef game) | 6.1 MB |
| the shared sound palette | 826 KB |
| the 2x card sheet (all 13 faces, for a card game) | 1.1 MB |

So a KPoke-class game is **~8–11 MB** with its own artwork inside it, and a card game is **~8–12 MB** (vector
faces, one sheet, the same sfx palette).

**Five games — three KPokes, Poker, Patience — ≈ 55 MB total**, plus 826 KB of shared sound. The drive has
**25 GB free**: this is a quarter of a percent of it. Games are not a space problem; the LLM he ruled out is.

## Adding a game

1. one line in `bill.kush` — `kname cued restricted /usr/local/bin/kname-kgames`
2. one launcher (the same three exports)
3. its art embedded in its own binary, never a shared asset directory
4. its own save under `/home/<uid>/games/<name>/`
5. `run.sh` green before it is copied to the drive — the ledger proof and the mark pin travel with the binary

Nothing about adding a game touches another game's process, seat or files. That is the whole point of one act
per game rather than one "games host" that runs them all.
