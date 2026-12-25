# THE KG WIDGETS — the games' own walls, and the peek census

  Frozen 2026-12-10, ruled by Barticus in the room while the halo went in. This is a SPEC awaiting
  build: no worker builds a panel from imagination. Where this document is silent, ask.

## 0. THE PEEK CENSUS (read this before deleting anything)

  THE PEEKS BELOW THE USERSHOME BAR ARE NOT SIDE PEEKS AND ARE NOT TOUCHED. They are the house's
  "a peek of what is that direction", already over-used on purpose, and they are 100% needed.

  Only the ORIGINAL side peeks are surplus to the games. The cut is SURGICAL:
    - the games stop ASKING for a side peek, and
    - nothing else is edited, because a peek's neighbours are load-bearing.
  The side-peek code in KidulWM is not deleted on the strength of a design note. It dies when a CENSUS
  says nothing on KSD asks for it. Deleting on hope is how a house loses a wall it still needed.

## 0b. THE PAIR IS KIDULWM'S OWN — RULED 2026-12-17

  Barticus, in the room: "needs to be the same kwidgets on the Kidul landing &
  userHome on KSD ... its the exact same kwidgets we use over there", and on size:
  "same size !!!".

  So the Time & Temp pair in the games is NOT a games-side rendering. `lib/kwidgets/`
  is KidulWM's own tree, copied verbatim, and `lib/kwidgets/host.kig` does nothing but
  hand it the same Style, the same two state holders and the same data sources the
  shell hands it (/sys/class/net, the kweather cache, libc's clock), then call the
  same `paintPair`. The seat and the factor come from KidulWM's own `place()`, which
  is scale-invariant — 1920x1080 at 1x in the cabinet is the same rectangle as
  3840x2160 at 2x on the TV.

  Consequences, so no one re-litigates them:
    - a games-side lookalike is forbidden, even for a fit test (docs/brain/NOTES.md §2b);
    - a weather column with no cache shows its moon and waits. A fake number is worse
      than a blank one;
    - the trial switch is the script verb `kwidgets 0` / `kwidgets 1`;
    - proof of the port is commit 390069a, and the KSD test is the authority on data.

  This sits ABOVE §2's KG walls: those are the games' own panels, this is the pair the
  house already paints on every UserHome.

## 1. WHAT A KG WIDGET IS

  A KG widget is not a peek and not a control. It is a PRINT SURFACE, in the kwidgets sense: the game
  publishes a value, the widget renders it, no focus, no navigation, no refusal logic. It never says
  "not now, the reels are turning" — because it is not asking for anything. It is the wall of a room,
  not a door.

## 2. THE TWO WALLS, AND THE SIDE THAT FELL OUT OF THE DESIGN

  He did not have to choose the sides: the moon decided them.

  LEFT — THE WORLD. The weather kwidget stays where it is, above. Under it, at the same sizing, a
    MINI FANART BANNER of the pack, and under the banner the winning cycles:
      highest win this moon cycle (proven in the moon itself)
      wins this session / last moon / ever
      the pack's honesty line: max win and RTP, stated plainly
      spins and biggest win this session
  RIGHT — THE PLAYER. A userLogo: the little name or mark they chose for their whole system.
      Then their Time & details: session time, spins, net for the session,
      and the balance — see §4, because it is not shown like other numbers.

## 3. MOON TIME IS HOUSE TIME

  Lunar time is how Kidul does business: release cycles, artist and creator payment cycles, and the
  tides that actually pull the house. It is more precise than months, and it is the house's own story,
  so ANY time-related figure in the games is stated in moon cycles first. "Highest win per moon cycle"
  is therefore not a gimmick — it is the house's ledger of the current pull.

## 4. KCHIPS, AND THE KEY

  The player's money is not on the wall for anyone walking past to read. The balance is shown ONLY when
  the kidulKey is in and pressed: Kasino's Kchips, revealed deliberately, one gesture, by the person
  holding the key.
  Kcoins convert to KCHIPS on entering the Kasino (the betting games — Granny's games). Outside it,
  Kchips are not the unit and are not shown.

## 5. THE BEACON IS THE WARNING, AND IT LEARNS ONE NEW SPEED

  The beacon already is the house's "something is wrong" light: offline goes orange, and nobody has to
  be taught that. The games add no second language, only a rule about WHEN it lights:
    WHEN MONEY IS AT STAKE, THE TIME TO ORANGE IS CUT TO INSTANT. A verified connection lost while a
    spin is live is not a warning after the fact — it flashes at once.
  The beacon is a feature of the games now, not just chrome around them.

## 6. ONE WITNESS, ONE VOICE

  Every number on both walls and every sound the machine makes come from ONE source: the machine
  publishes an event once per settlement, carrying the values the glass shows and the sounds that go
  with them. The walls render those values; the sound engine plays those sounds. The picture and the
  jingle cannot disagree, because they are the same fact read twice.

## 7. SCOPE — KISS, AND THE OLD MACHINE IS THE TEST

  Simple old-school games, done better than anyone: cards and numbers, the language everyone already
  reads; bingo is the idea that made this rule. The 3D spectacle belongs to the devs and artists who
  add packs later. What we ship must run on old machines and cost few resources, and the better we do
  that, the more of the world it runs on.

## 8. NOT IN THIS SPEC

  The dramatised KCoin fill (ninth ruling §7: explicitly undecided) and any bingo or card pack build.

## THE 1/2 KWIDGET (Barticus, 2026-12-17)

- `kwidgets.PairMode = { full, half }`. `half` is a CLIP at the big number's own floor
  (`halfCut` = time_baseline + line_gap * 0.55): the beacon, the moon, the time and the temp are the
  SAME painter KSD uses, so the half pair cannot drift from the full one. The date block and the
  hi/lo + condition glyph fall outside the clip.
- `paintPair` still means FULL, everywhere it always did. The cabinet calls `host.paintHalf`; nothing
  else changes. `kwidgets.Seat` reports `half_bottom`, the measured y where the digits end — rails
  hang off that number, never off a guess.
- It is named for reuse: "i think we may need them in a couple other places".
