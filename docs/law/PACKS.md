# THE PACK LAW — a new machine is a new pack, not new code (LOCKED 2026-12-09, Barticus)

    "the actual art will be a work in progress forever — as all a new game will be is new pictures —
     so the most important thing is to have the function & layout exact, and then we just change a
     'cardPack' & it becomes a new game with a new 'soundPack', as they will all want sounds. But the
     maths will be generally the same with only minor tweaks if we think we need them. And ATM AI art
     can be a process in itself to get right, but it does have accidental accidents, so we may get lucky."

## 1. THE ENGINE IS THE PRODUCT

  The engine owns: the cabinet layout, the reel geometry, the spin model, the symbol grid, the win
  evaluation, the feature state machine, the meters, the input, the meters' font, the glass. It is
  fixed, specified, tested, and it does not know what a scallop is. Everything it draws arrives as
  a KEY (a symbol id, a sound id, a card rank and suit), never as art.

  THE CRITICAL PATH IS THEREFORE FUNCTION AND LAYOUT, NOT ART. Art is perpetually in progress and
  must never block a build. A missing or ugly asset degrades to a placeholder and the machine still
  spins, pays and proves its maths.

## 2. A MACHINE IS A PACK DIRECTORY

  A machine — the monthly Kpoke — is a directory, read at startup, containing:

    manifest.json     id, name, version, engine_min_version, maths_variant, author, date
    cardpack/         symbols, scatter, bonus-card faces, meter glyphs, and the KidulCards faces
    soundpack/        every sound the machine makes, named by EVENT not by file whim
    theme/            the cabinet's own tones (frame, glass tint, meter colours) — optional
    provenance/       where the art came from (see §5)

  Pack directories are content, not code. Adding a pack must never require recompiling the engine,
  and the engine must run with ONLY the fallback pack present.

## 3. WHAT A CARD PACK MUST PROVIDE

  Every paying symbol the machine's paytable references, by id, at the tiers the paytable expects;
  the scatter; the bonus-card faces (2x/3x/4x/5x); the meter glyphs; and the KidulCards deck
  (52 + back). Each symbol must render legibly at the reel's smallest size and at 2x scale. Art
  that does not meet the contract is REJECTED BY THE LOADER, not by the eye — a pack either
  validates or it does not load.

## 4. WHAT A SOUND PACK MUST PROVIDE

  Sounds named by EVENT, not by mood: spin_loop, reel_stop_1..5, win_small, win_big, feature_enter,
  word_1, word_2, word_3, card_deal, card_multiplier, meter_click, cashout, idle. "They will all
  want sounds" — so the event list is the contract and the sounds are the wardrobe.
  Rules: no music we do not own, no licensed samples, nothing that needs a platform account.
  Synthesised or CC0 only, with the source noted, because the code is GPL and non-revocable.
  Silence is always legal: every event has a null implementation.

## 5. THE LUCKY-ACCIDENT CLAUSE

  AI art has "accidental accidents", and we may get lucky. So the pipeline must make a lucky
  accident REPRODUCIBLE and a bad one cheap to discard:

    * provenance/records the generator, the model, the prompt, the seed, the date, and the file
      hash for every generated asset;
    * a generated asset is accepted only after a human eyeball (CEO, then Barticus at gate) and a
      contract validation;
    * nothing generated is ever the only copy — the pack keeps the source prompt and seed, so the
      accident can be re-rolled or improved rather than mourned;
    * a lucky accident is not a licence: if the model's terms do not allow the use we intend, the
      asset does not ship, however good it looks.

## 6. THE MATHS IS THE ENGINE's, AND ONLY THE ENGINE's

  Packs are cosmetic and audio. A pack CANNOT change reel strips, weights, paytable values, the
  feature trigger, or the RTP. That is the whole reason one maths certificate can cover twelve
  machines a year.

  A "minor tweak" to the maths is a MATHS VARIANT: a versioned, explicit object in the engine,
  with its own proved RTP and its own certificate. The manifest names the variant it uses. A pack
  that claims a variant the engine does not have is refused.

## 7. WHY THIS IS THE PRODUCT

  Every competitor ships a machine. This ships an ENGINE plus a monthly pack library, where the
  platform fee is zero, the fins are ours, and the only recurring cost is pictures and sound. The
  art being forever unfinished stops being a problem and becomes the recurring gift.
