# THE BED AND THE REVEAL — music, landings, and who owns the silence

  LOCKED 2026-12-09 by Barticus. Cited by W16 (the settle). Bounded by MONEY-LINE.md (no purchases,
  no "unlock this track") and by ksound's ownership: KSOUND IS THE SOLE LOUDNESS GOVERNOR AND PLAYS
  ONE THING AT A TIME. This law does not mix. It schedules.

## 0. HIS BRIEF, VERBATIM

  "the MUTE you are using can become 'Sounds' so we can add playlists from the users kmedia playlists
  'if they choose to add them' & we play that in the background 'as ksound only does 1 sound at a
  time' it needs to 'pause the media' or fade it & bring in the sounds of the landings --1,2,3,4 &
  5 for each reels landing '& then 'if winner - make winners sound' coins falling into the slot
  machine sounds/fireworks sounds etc & then have a 'play on button in focus, so a single top stops
  the winners sounds & then goes back the user track 'just like the 'alarms setting we already have
  wired into ksounds priorities' we do a high priority for the 'revealSounds' & fade it back to the
  music when finished >>>>> SO must be aware of when the landings actually happen on screen 'so a
  finished loop' or whatever & it is timed from start to finish -> & the music knows that it needs to
  fade out now, 'because the landing is in "526MS" etc SO the music is off for the 'big reveal' >>>> &
  results follow"

## 1. THREE CLASSES OF SOUND, AND ONLY THREE

    BED      music. The user's kmedia playlist, if they choose to add one. Lowest priority, always
             duckable, never blocking, never surprised.
    REVEAL   the landings (1..5, one per reel), then the win if there is one (coins into the slot,
             fireworks). High priority: it preempts the bed, and it owns the silence.
    UI       the pills. Short, dry, single ticks. It never ducks anything and never has to; a UI sound
             that needs to duck the bed is a UI sound that is too long.

  ksound's priority ladder already has an alarm class wired into it. REVEAL IS A NEW CLASS ON THAT
  SAME LADDER, BELOW THE ALARM AND ABOVE EVERYTHING ELSE. This law adds a class; it does not
  renumber the ladder, because two priority numbers in one house is how an alarm gets quieter than a
  jingle.

## 2. THE MACHINE DOES NOT MIX. IT PUBLISHES A SCHEDULE.

  ksound plays one thing at a time, so the machine's job is not to blend audio — it is to say, in
  advance, exactly when each sound starts and when the bed goes quiet. That is a SCHEDULE, and it is
  emitted at result time, when the stops are already known.

  THE CLOCK IS THE FRAME TIMELINE. Not a wall clock, not sleeps: the reveal's own animation timeline
  — the same monotonic frame clock the reels are drawn on. Audio cues are scheduled against it, so
  the picture and the sound cannot drift apart by a frame, let alone by a "roughly half a second".
  A hard-coded "sleep 500 then play" is the exact bug this law exists to prevent, because 500 ms is
  never what the animation actually took.

## 3. THE DUCK — and the fade must be FINISHED before the first landing

  The order is fixed and it is the whole point:

    1. DUCK      the bed fades out over its fade time, starting at (first landing − fade).
    2. SILENCE   at least one clear frame with the bed at zero, BEFORE the first landing frame.
    3. LANDINGS  five cues, each at its own reel's stop time.
    4. WIN       if there is one: coins, fireworks — after the fifth landing, never during it.
    5. RESUME    the bed fades back in, at the position it left, when the reveal ends or is ended.

  WHY THE SILENCE IS NOT OPTIONAL: the click of a reel landing is the machine telling the truth about
  the result. Under music it is a texture; in silence it is an event. The duck is not politeness, it
  is the punctuation, and a fade still running at the first stop means the machine mumbled its own
  result.

  AND THE NUMBER HE SAID — "the landing is in 526 ms" — IS NOT A CONSTANT. 526 is whatever that
  reveal's timeline says it is, per pack, per speed. The schedule reads it; nothing hard-codes it.
  A pack that changes the stop timing changes the schedule with it, automatically, because both come
  from the same timeline.

## 4. THE FIVE LANDINGS — one cue per reel, and a length law

  Five cues, five times, in reel order. Not a burst, not one composite sound: the player is being
  told WHEN each reel stopped, and that is information.

  BECAUSE KSOUND PLAYS ONE THING AT A TIME, A LANDING CUE LONGER THAN THE GAP TO THE NEXT CUE IS A
  BUG: it gets cut, and a cut sound is a wrong sound. So the pack must declare each landing sound's
  length, and the machine validates it:

    A PACK IS INVALID IF ANY LANDING SOUND IS LONGER THAN THE GAP TO THE NEXT LANDING CUE
    (or, for the fifth, longer than the gap to the win cue).

  That check belongs in the pack loader, at load time, and it fails the pack — not at 3 a.m. in a
  venue with the CEO watching a reel land mid-click.

## 5. THE WIN — after the fifth, not over it

  Coins into the slot, fireworks: the celebration begins when the last landing has been heard, never
  over the top of it. The win sound's length is the count-up's length, or the shorter of the two —
  and both end at the same moment by construction (§6), not by two timers agreeing to be lucky.

## 6. PLAY ON — the pill that ends the celebration, and one press ends BOTH

  While the win is being presented, the SPIN pill RELABELS TO PLAY ON. Same pill, same seat, same
  CFC token, a different word — not a new pill appearing from nowhere, because a control that
  materialises at the moment of maximum excitement is a control nobody aimed at.

  ONE PRESS ENDS BOTH THE SOUND AND THE COUNT. The winner sound stops, the count-up jumps to its
  exact final figure, the bed fades back in. Audio and picture end together or the player has two
  different endings and trusts neither.

  THIS IS THE SAME PRESS AS THE MIDDLE BUTTON'S FAST-FORWARD (REMOTE §3, "OK in count"). It is one
  action seen from two sides: the sound's skip and the picture's skip are not two features.

## 7. THE JUKEBOX — SOUNDS, and why the corner is still MUTE

  The pill formerly called MUTE becomes SOUNDS, because it now does more than one thing:

    ↑ / ↓     VOLUME RUNGS — it asks ksound. The machine never scales audio itself, ever: ksound is
              the governor, and a second volume stage in an app is how a machine ends up quiet at 3
              and deafening at 4.
    OK        THE SOURCE: OFF, or one of the user's kmedia playlists — added only if they choose.
              Remembered per machine, not per session; a bed that resets every boot is a decision
              made on the player's behalf.
    the pill  shows the current source in words: OFF, or the playlist's name.

  AND ↙ THE CORNER STAYS MUTE. Two different things, and this is the trap:

    ↙ MUTE (corner)     SILENCE EVERYTHING, instantly, sticky, including the reveal and the win.
                        The panic silence. It is never conditional, in any context, ever.
    SOUNDS → OFF        NO BED. The machine's own sounds — landings, win, pills — continue.
                        "I don't want your music, I do want to hear the machine".

  A person who mutes with the corner must see it on the pill, and a person who sets OFF must not be
  silently muted by a remembered corner press. Two states, shown as two states.

  AND A PLAN RUNNING IN THE BACKGROUND MAKES NO SOUND AT ALL — no bed, no landings, no win, no ticks
  (DAY.md §5). ksound plays one thing at a time and Granny is watching the news: a background spin
  that clicks is a slot machine in the lounge. The background path does not even reference the sounder,
  and that is checked by construction, not by hope.

## 8. THE BED'S FOUR MANNERS

    IT RESUMES WHERE IT LEFT OFF. Position preserved, no restart from zero: a track jumping back to
    its first bar after every spin is a jump scare, not a feature.
    IT NEVER STARTS MID-REVEAL. The bed is only ever brought in during a gap the machine owns.
    IT IS NEVER DUCKED FOR A UI SOUND. Tick sounds sit on top or they do not happen; the bed is not
    pumped every time a pill is focused.
    IT NEVER AUTOPLAYS ANYTHING THE USER DID NOT ADD. Empty source is silent, and silent is a valid
    and dignified default.

  AND ONE QUESTION THIS LAW DELIBERATELY LEAVES OPEN, for the licence and not for us: whether a
  licensed jurisdiction permits user-chosen music during play at all. That is the regulator's pack
  to answer, and CORRECT-WEIGHT's fence applies — we build the mechanism now, we do not decide the
  legality of its use in a jurisdiction we are not licensed in.

## 9. WHAT THIS DOES NOT DO

  No mixing, no effects chain, no crossfade engine, no per-app volume stage. The machine emits
  schedules; ksound plays them and owns the ladder. It adds no pill to the bar beyond renaming one
  (KGCONTROLS §3), it moves no money, and it changes no maths.

## 10. ACCEPTANCE — measured, not heard

    a) the duck is COMPLETE and at least one clear frame of silence precedes the first landing frame
       — measured on the frame timeline, per spin, over a corpus, not by ear;
    b) five landing cues fire at their five stop times, and none is cut short (§4's length law
       enforced at pack load);
    c) the win cue begins after the fifth landing and ends at the same frame the count-up ends, or
       on the PLAY ON press — measured, both sides, one number;
    d) PLAY ON ends sound AND picture on one press, and the bed resumes at its preserved position;
    e) ↙ MUTE silences the reveal mid-flight and is sticky; SOUNDS → OFF leaves the machine audible;
       the two are distinguishable on the glass and in braille;
    f) the machine never calls a mixer: it emits a schedule, and a grep of the app finds no gain
       scaling anywhere outside ksound's API;
    g) a pack whose landing sound exceeds its gap is REJECTED at load, with the offending cue named.

## AMENDMENT — 2026-12-10 (THE BED WINS — the priority inverted, and the volume leaves the glass)

  LOCKED by Barticus, in the room. This REVERSES §1 for the bed: the music was lowest and duckable;
  it is now HIGHEST and is not cut for a landing.

  HIS WORDS: "the sound 'is already on the remote' >>>> it has its own button/dial on the remote
  'that controls ksounds volume' >>>> so we dont need another button on screen >>>> & i say this also
  because 'the games will have there own sounds & they actually become a part of the game itself'
  >>>> we can have a rule if someone walks into the Kasino with 'headphones on' eg : a song or
  playlist playing in the background 'that should keep playing until finished' ... the games noises
  fade in after the music stops >>>>> so a priority where the background music is higher than the
  games BUT as soon as the higher proirity sound stops >>> the Kgames sounds play >>>> & if you want
  the music off ASAP 'its already a known button on the remote control'"

  1. NO VOLUME CONTROL ON THE GLASS. ksound is the sole loudness governor and the remote owns it —
     its own button/dial. The bar carries no sound pill (CONTROLS-BAR.md, fifth ruling).
  2. THE BED OUTRANKS THE GAME. A playlist the player started keeps playing to the END OF WHAT WAS
     STARTED. Landings, spins and wins do not interrupt it and are not mixed over it.
  3. THE GAME'S VOICE WAITS. When the bed stops, the game's sounds fade IN and are then the only
     voice: the pack's own sounds are part of the game, not a notification over one.
  4. HOPPING IS ALLOWED. The player can leave the machine to the music player and start another
     playlist; on return the bed is again the higher priority and the game waits.
  5. OFF IS THE REMOTE. "If you want the music off ASAP" — the remote's own button, ksound's mute.
     The glass never grows a second way to do it.

  WHAT THIS COSTS, STATED: the reveal no longer owns the moment by force. A spinning reel is silent
  under music, and that is the ruling — the bet is the player's money and the music is the player's
  choice, and the money does not get to shout over the music.

## AMENDMENT — 2026-12-10 (b) (MUSIC IS A PER-GAME SETTING; THE PLAYER OWNS THE PLAYLISTS)

  "all music is a pergame setting with the media players 'background music' having a higher priority
  'that make the game wait patiently for the music to stop & then fades in >>>>>> so personal playlist
  etc 'all in the media player'"

  1. A game's music is a PER-GAME SETTING: it is chosen for that pack, once, and it is not a control on
     the glass.
  2. THE MEDIA PLAYER'S BACKGROUND MUSIC OUTRANKS THE GAME'S, exactly as §AMENDMENT(a) says: the game
     waits patiently, then fades in when the player's music stops.
  3. PERSONAL PLAYLISTS LIVE IN THE MEDIA PLAYER, never inside a game. The game never grows a playlist
     or a music library; it grows a per-game setting and waits its turn.

## AMENDMENT — 2026-12-20 (SAMPLED MUSIC IS CEREMONY-ONLY)

  "like the song should only play for a ceremony no all the time over the top of the game sounds,
  so WIP" — Barticus, 2026-12-20

  The first cut of the track-sampled sound set took a drum groove from the shamanic journey and laid
  it under every spin as a bed, with strokes lifted from the same passage for the five landings. Heard
  on the glass it was one thing on top of another: the song was playing OVER the machine the whole
  time, and the machine stopped speaking. Reverted the same night.

  1. A SONG IS CEREMONY MATERIAL. A track — ours or a licensed one — is the music of a WIN, played
     once, under the presentation, and it ends with the presentation. It is never a bed, never a
     landing library, never background.
  2. THE MACHINE'S OWN VOICE STAYS THE MACHINE'S: the reel sound, the five landings, the gem and the
     feature strokes come from the house sound set. A pack may replace them with ITS set; it may not
     paste a song's bars into them.
  3. THE REELS DO NOT GO QUIET WHILE THEY LAND (Barticus, 2026-12-20): the rolling sound runs from
     the wind-up through the fifth landing, built from the house reel material — the continuity is the
     machine's, not the song's.
  4. WIP: the timestamps for each ceremony are Barticus's to map, by ear, from the track. Tools exist
     so that mapping is a lookup rather than a hunt:
       python3 tools/sfx_map.py <track> --out docs/SFX-MAP.md     # where the sections and strokes are
       python3 tools/sfx_audition.py 20.512 0.34 --out hit.wav     # render one timestamp at once
  5. Nothing sampled is committed to the drive until a timestamp has been named by a person and heard
     in place. A file that was never chosen has no business shipping.
