# THE COMPASS — what every remote key does, in every scenario, in every app

  LOCKED 2026-12-09 by Barticus ("the entire system is designed for the remote ... do we have a
  global rules system for what each remote key actually does in every scenario, and are we sticking
  to it?"). Amends CONTROLS.md's KEYBOARD block on the record. Cited by W14.

## 0. THE ANSWER TO THE QUESTION HE ACTUALLY ASKED

  NO, WE DID NOT HAVE ONE, AND NO, WE WERE NOT STICKING TO IT.

  Four laws each held a fragment of a key map, written on four different days, and they disagree:
  CONTROLS.md says the arrows change the bet; KGCONTROLS.md, CONTROLS-BAR.md and THE-RING.md say the
  arrows walk the bar. The four diagonal buttons appear in no law at all — zero mentions anywhere in
  docs/law. BACK does not exist as a verb; the only closer is ESC, a key no television remote owns.
  And the one playable build, W13, follows the map that lost (input.zig: UP/RIGHT = bet_up,
  DOWN/LEFT = bet_down, ESC = close-or-quit), because it was written before the bar existed.

  So this file is the missing organ: ONE meaning table, and the device maps are derived from it.
  Never the reverse. A per-device meaning table is how a system arrives at the contradiction above.

## 1. THE SHAPE OF THE PAD, AND WHY IT IS THIS SHAPE

  NINE KEYS. Four cardinals, one middle, four corners.

    CARDINALS MOVE.        ↑ ↓ ← → walk focus inside a surface, and cross to the neighbouring
                           surface at an edge. They never commit, never pay, never clear.
    THE MIDDLE ACTS.       OK presses whatever holds focus. It never moves.
    THE CORNERS ARE THE   BACK, INFO, MUTE, CONNECT. Same four meanings in every KSD app, forever.
    SYSTEM'S.

  That is the whole law. Everything below is the working-out of it.

  The corners are not four arbitrary conveniences. Two of them name an ORGAN and two name a
  universal duty, which is why they can be constant across the whole system without poaching
  anybody's authority (OWNERSHIP LAW):

    ↖ BACK      the app's own retreat — a universal duty, every app has a level to go back to
    ↗ INFO      the focused thing's details — a universal duty, every app has a thing
    ↙ MUTE      ksound, the sole loudness governor — the machine never touches the mixer itself.
                (The BAR's pill is SOUNDS: bed and volume. The CORNER is silence, instantly, and it
                is never conditional. Two states, not one — SOUNDS §7.)
    ↘ CONNECT   knetd, the state of the world — link, session, and what is not reachable

  ONE CORNER, WHOLE SYSTEM: a person learns these four once, in any KSD app, and they are true in
  the machine, in kmedia, in kfiles, in the shell. That is the global rules system. An app may add
  verbs; an app may not repurpose a corner.

## 2. REMOTE FIRST — the ranking, stated once

    REMOTE   the reference device. If a rule works on a keyboard and fails on a remote, the remote
             wins and the keyboard map is the thing that changes.
    TOUCH    the same meanings, delivered as direct hits. A pill IS its meaning; a corner button in
             the chrome IS that corner. Touch adds no verb.
    KEYBOARD the dev convenience: it carries the same meanings and nothing else. It is not allowed
             to invent a verb the remote cannot express, because then the machine has two truths.

  AND THE TEST OF A GREAT REMOTE MAP: THE MACHINE IS COMPLETE ON SIX KEYS — four cardinals, the
  middle, and BACK. Everything else (1..8, the three shortcut corners) is an accelerator, never a
  requirement. A rule that needs a seventh key to reach a feature has hidden that feature.

## 3. THE MEANING TABLE — every key, every scenario

  Contexts are the states the machine can be in. A state not on this list does not ship; if a new
  one is needed it is added HERE first, with a full column, before it is built.

  CELLS:  M move a cursor — focus, or a pill's own value   E cross to another surface
          A act on focus   A! fast-forward   A⟳ toggle   E✕ retreat / close
          · deliberate null   (blank) = not reachable from that key in that state

  ```
  CONTEXT      idle   spin   count   feature   INFO   Lpeek   Rpeek   var    pending  disc
  ─────────────────────────────────────────────────────────────────────────────────────────
  ↑             ·      ·      ·       ·         M      M       M       M      ·        ·
  ↓             ·      ·      ·       ·         M      M       M       M      ·        ·
  ←             M      ·      ·       ·         ·      ·       E→      M      ·        ·
  →             M      ·      ·       ·         ·      E←      ·       M      ·        ·
  OK            A      A!     A!      A!        ·      A       A       A      ·        ·
  ↖ BACK        E✕     ·      ·       ·         E✕     E       E       ·      ·        ·
  ↗ INFO        A      ·      ·       ·         A⟳     A       A       ·      ·        ·
  ↙ MUTE        A      A      A       A         A      A       A       A      A        A
  ↘ CONNECT     E      ·      ·       ·         ·      E       E       ·      ·        E
  ```

  "idle" is SPIN holding focus — focus lands there every time the bar arrives (KGCONTROLS §3).
  "var" is a pill that owns a variable holding focus: PRICE, RUNGS, SOUNDS or SETTINGS. On SPIN, ↑/↓
  are deliberate nulls; on PRICE they walk the price ladder; on RUNGS the ways ladder; on SOUNDS the
  volume; on SETTINGS the day's interval (DAY.md §3). The pill keeps focus throughout — his ruling, and it deletes a
  whole level of navigation (STAKE.md §1, KGCONTROLS §3).

  THE CELLS THAT NEED A SENTENCE, because a table is a summary and these are the decisions:

    ↑ / ↓ on SPIN — · DELIBERATE NULLS, and honest ones: SPIN holds no variable and nothing above
      the bar is focusable. His ruling then filled the gap that a "read the numbers" key was going
      to fill — the bet is permanently, front and centre above SPIN (KGCONTROLS §4.1) — so the †
      banner-focus proposal I had drafted is WITHDRAWN. The one thing it was for, a blind player
      asking for the figures, was answered later the same day without any key at all: the balance is
      always on the glass at the bottom-left, mirrored in braille, announced on every change, and read
      in full from the INFO page (KGCONTROLS §4.0b). THAT QUESTION IS CLOSED.

    ↑ / ↓ on a variable pill (var) — M. They walk that pill's own values and THE PILL KEEPS FOCUS:
      the price ladder under PRICE, the ways ladder under RUNGS, volume under SOUNDS, the three paces
      under SPEED. "up or down moves that variable
      while staying on the same pill on the mainPillsBar" — his words, and they delete a level:
      no stepper surface, nothing to commit, nothing to cancel, because the value is live the moment
      it is shown.

    OK in count — A! FAST-FORWARD THE COUNT-UP to the exact final number, in one jump, never a
      partial, AND END THE WINNER SOUND on the same press (SOUNDS §6). One press, one ending: two
      timers agreeing to be lucky is not a design. The SPIN pill relabels PLAY ON for the duration,
      same seat, same token.

    OK on PRICE / RUNGS — A: one press, one step up the ladder. A person pressing a button labelled
      PRICE or RUNGS expects it to do something, and "step up" is the only honest thing it can do.
      The stake and THE FIGURE update in the same frame (STAKE.md §5).
    OK on SOUNDS — A: the source picker — OFF, or one of the user's kmedia playlists. Volume is ↑/↓;
      the source is a choice, and choices are pressed.

    ↖ BACK in spin — · YOU CANNOT CANCEL A SPIN. The stake is in and the result is determined. BACK
      here is a deliberate null, not an oversight, and the machine does not pretend otherwise.

    ↖ BACK in pending — · YOU CANNOT WALK AWAY FROM A PENDING WIN. Leaving is refused, with the
      reason in words ("PENDING — NOT CONNECTED"), until the win clears or voids. A player who
      walks away from money they have won, because the door was open, is a failure of ours.

    OK in pending — · NO KEY CLEARS A PENDING WIN. Nothing on the pad can make an unproven result
      pay (CORRECT-WEIGHT §2). The authority clears it or it stays pending. This cell is the one
      that keeps the whole proof machinery honest.

    ↗ INFO in spin / feature / count — · REFUSED, with the hard-stop tell. A panel does not go over
      a spin, and it does not go over the answer the player is reading.

    ↘ CONNECT in spin / feature / count — · REFUSED, same reason, same tell. A peek never covers a
      lit link (THE-RING §6), and CONNECT is a peek.

    ↘ CONNECT in disc — E. This is the key a player presses when the banner says NOT CONNECTED: it
      opens the link and pool detail so the reason has a page. It is the one corner that works
      precisely when the world has fallen over.

    ↙ MUTE — A in every single cell, with no exception anywhere in the system. It toggles ksound,
      it is sticky and remembered, it never moves focus and it never opens or closes anything. If
      any future refinement makes MUTE conditional, that refinement is wrong.

    ← in Lpeek — · HARD STOP. The left peek is the far end of the ring (THE-RING §4). The tell is
      the bar's own 2 px nudge, not a beep.

    ↗ INFO in Lpeek — A EXPANDS the peek into full INFO: same content, bigger page. The peek is the
      glance; INFO is the reading.

## 4. THE INVARIANTS — this is the "are we sticking to it" part

  Ten rules a build is tested against. Each one is falsifiable, which is the point.

    G1  ONE KEY, ONE MEANING, PER CONTEXT. A key doing two things in one state is a bug wearing a
        shortcut's coat.
    G2  CARDINALS NEVER COMMIT. They move a CURSOR: along the bar, or up and down through the
        values a pill holds; at an edge the cursor crosses to the next surface. Landing a cursor on
        a new value changes the value — still movement, not an act, because the bet is live the
        moment it is shown and no key confirms it. No cardinal pays irreversibly or clears.
    G3  THE MIDDLE NEVER MOVES. Aim and commit never share a key.
    G4  THE FOUR CORNERS ARE THE SYSTEM'S. BACK, INFO, MUTE, CONNECT mean the same thing in every
        KSD app. Add verbs; do not repurpose corners.
    G5  EVERY NULL IS WRITTEN DOWN. A key that does nothing here is listed above as a deliberate
        null. An undocumented null becomes "a bug" that someone later "fixes" into a double-binding.
    G6  NO KEY MOVES VALUE, AND NOTHING IRREVERSIBLE HAPPENS ON ONE PRESS. No cash-out, no buy, no
        clear-a-win (MONEY-LINE §4, CORRECT-WEIGHT §2).
    G7  THE MACHINE IS COMPLETE ON SIX KEYS: cardinals, middle, BACK.
    G8  REFUSAL IS LOUD, IGNORANCE IS SILENT — and a refusal has a STATE, not a shout. The pill that
        refused takes the warning tell (amber, a different hairline, a reason in words) and keeps it
        while the condition is true: it never blinks, never times out, and clears on the first press
        that moves the value back inside the balance (STAKE §6, KGCONTROLS §4.0b). A key that does not apply is ignored silently. A key
        REFUSED for a reason gives the tell AND the reason in words. These are different events and
        a player must be able to tell them apart blindfolded.
    G9  BLIND-EQUAL. Every context has a name; the name is brailled and spoken when the context
        becomes current, and every refusal speaks its reason. The context names are the same strings
        the machine prints — one vocabulary, not two.
    G10 REMOTE FIRST (§2).

## 5. THE DEVICE MAPS — derived, never invented

  ```
  MEANING              TV REMOTE          KEYBOARD            TOUCH
  ↑ ↓ ← →              the D-pad          the arrow keys      drag, or the chrome's arrows
  ACT (the middle)     OK                 ENTER               tap the focused thing
  BACK                 ↖                  ESC                 the chrome's back corner
  INFO                 ↗                  I or F1             the chrome's info corner
  MUTE                 ↙                  M                   the chrome's mute corner
  CONNECT              ↘                  C                   the chrome's connect corner
  SPIN (shortcut)      OK on the SPIN pill SPACE               tap SPIN or the reels
  DIRECT BET 1..8      (not on the pad)   1..8                tap a rung on the BET ladder
  FAST-FORWARD         OK again           SPACE again         tap the reels
  ```

  SPACE STAYS SPIN, AND THAT IS LAWFUL: it is a SHORTCUT that carries the SPIN meaning directly, in
  the same class as 1..8 carrying a bet directly — expert speed, never taught, never required. His
  word on it ("for now the space is ok") is the ruling, and the design does not lose anything by it:
  the remote has no SPACE, so the remote player's path is unchanged (walk to SPIN, press the middle),
  and a keyboard player gets the reflex he already has.

  THE KEYBOARD LOSES ONE BINDING AND REGAINS IT AS A SHORTCUT: the arrows stop changing the bet —
  that is the real supersession, and it is amended on the record in CONTROLS.md rather than quietly
  rewritten. The bet is changed by walking to the BET pill and pressing the middle (then ←/→ along
  the rungs), or by 1..8 on a keyboard. Nothing is gained or lost on the remote by any of this; the
  remote never had these keys.

## 6. WHAT WAS WRONG, LISTED SO IT CANNOT COME BACK

    F1  ARROWS CONTRADICTED EACH OTHER across two locked laws, and the running build followed the
        losing one. Fixed by §3 and by the amendment to CONTROLS.md.
    F2  THE FOUR DIAGONALS WERE UNASSIGNED — not one mention in any law, four physical keys on a
        remote we designed. Fixed by §1 and §3.
    F3  BACK HAD NO HOME. ESC is not a remote key. Fixed by ↖.
    F4  ↑ WAS A DEAD KEY on a nine-key pad. It is now a WRITTEN NULL on SPIN and a VALUE KEY on the
        two variable pills: the dead key was never a gap in the map, it was a gap in the LAYOUT, and
        his ruling filled the layout instead (the bet is always visible, so no key need fetch it).
    F5  TWO THINGS CALLED "THE LADDER". Fixed in §7 — and as of his ruling there is no ladder
        SURFACE at all: eight denominations are rungs inside the BET pill, and W15's line/ways
        progression keeps the name THE RUNGS.
    F9  TWO LAWS DISAGREED ON WHERE FOCUS LANDS: CONTROLS-BAR said the bet, KGCONTROLS said SPIN.
        SPIN wins, his ruling implied it, and the bet is reported by THE FIGURE instead of a cursor.
    F6  SPIN HAD TWO OWNERS (SPACE and the middle). Resolved into one MEANING with three carriers
        (§5), which is the only way a meaning table stays true.
    F7  ESC DID TWO JOBS (close, then leave) with no law saying so. Now two BACK presses in the
        same order, on purpose.
    F8  THE ONLY PLAYABLE BUILD IMPLEMENTS THE LOSING MAP. W13's input.zig must be re-mapped to
        this law or it must not be called the machine.

## 7. VOCABULARY FIXED HERE

    THE BET'S EIGHT RUNGS   the denominations (5 .. 1,000), walked with ↑/↓ while BET holds focus.
                            Not a surface and not a ladder: they live inside the pill, and the pill's
                            number is mirrored in THE FIGURE above SPIN.
    THE RUNGS               the line/ways progression (one line .. 243 ways) — W15's subject, nothing
                            to do with a bet size.

  Two surfaces named "ladder" is how a key map acquires a bug in six months, and this law will not
  ship that ambiguity.

## 8. ACCEPTANCE — how a build proves it obeys the compass

    a) six keys only — cardinals, OK, BACK — reach and do everything the machine offers (G7),
       including changing the bet, reading the tables and leaving;
    b) no key, in any state, clears a pending win or moves value (G6), asserted by watching the
       wallet across the whole matrix;
    c) every · cell above behaves as a null in the build, and every REFUSED cell gives the tell and
       the word — the matrix is executed as a table-driven test, not eyeballed;
    d) ↑/↓ on PRICE, RUNGS, SOUNDS and SPEED change the value with focus UNMOVED, and THE FIGURE and the pill show
       the same number in the same frame — no tween in which they disagree;
    e) BACK leaves the machine at the base level and never at any other level;
    f) MUTE toggles in every one of the ten contexts;
    g) the context names are identical in the braille/voice stream and on the glass (G9);
    h) the corners mean the same four things in the machine, kmedia, kfiles and the shell — proven
       by running the same corner test against each app's own table, not by reading their source.
