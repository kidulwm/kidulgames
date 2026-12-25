THE TWO SKINS — provenance, and what they are drawn against

  SKIN 1  THE UNDERWATER CAVE ....... cave.json   + cave-scene-1x.png   (proof: cave-proof-skin.png)
  SKIN 2  THE JUNGLE TEMPLE ......... jungle.json + jungle-scene-1x.png (proof: jungle-proof-skin.png)

  Both composed by work/W13-surface/tools/gamescreen.py v3+ against the MACHINE'S OWN DUMP
  (W13_DUMP_HOLES=1 kpoke > docs/game-screen-geometry.json), which since the corner law reads:

    frame  1180x696  @370,200     THE CARDS' OWN BBOX — .frame = grid, so the machine's border IS
                                  the outer cards. Squares, drawn BY THE ENGINE, published in the dump
    window 1204x720 @358,188      SQUARE (r0)  pools 1180x80 @370,8 and 570x80 @370,104
    grid   1180x696  @370,200                  bar   1536x80 @192,960 (cap r40, own frame, +4 out)
    seats  307x80 inset 5, cap r35             NUM   MEGA 299x40, MINI/MAXI 153x28

  ONE BORDER, ON THE CARDS (2026-12-16, Barticus: "hug the left side of the cards on reel0 & the
  right side of the cards on reel4 ... make the borders that we want 'top pills & machine' to just
  touch the edge of the cards all around the machine & bring the top pills in to that length too"
  — and of the old screen-wide border: "you have a border around the outside of most of the area &
  that should go as its taking crucial space up top").

  So the layout has NO frame_* constants any more: init builds .frame = grid. The engine paints the
  machine's border exactly on the outer cards, the cabinet draws the metal on the same rect, and a
  vertical run up from either side meets the outer cap of every pill in one line — measured at
  y=48 and y=140, first ink at x370 and last at x1550, the pills' own caps.

  The window's own rim is retired from the sheet: a rim hung round the reel window (358..1562) sits
  12 px outside the card border — a second border, floating, eating the top. One machine, one border.

  ONE PIXEL, ON THE CARDS (2026-12-16, second reading the same hour: "that is close BUT your edge of
  cards & what i see on screen are off by about 8px all the way around >>> i can see the background
  inside the borders for about 8px" — then, once the 16 px rim was gone: "that 8px is the length of
  the pills ATM 'it looks off BUT it is not' it is good 'the mini & maxi size is good' BUT the
  machines actual border is about 16px to long ... it the machines borders that are too big all
  round" — and on the fixed glass: "YES !!!!!").

  THE BORDER WAS NOT THE MACHINE'S. Three faults, all of them a line that was not on the geometry:
    1. the engine's rim (drawThemeHardware) was stroked round l.window — 358..1562 x 188..908 — and
       hung a further rim_w OUTSIDE that, so the machine's border floated 12-15 px out in the art
       with the background showing between it and the cards. It is stroked on l.frame now (the grid,
       the cards' own edge), one 1 px rule, path half a pixel in, no second softer rule. window_rim
       now DEFAULTS TRUE — it defaulted false and no pack ever set it, so the app had no machine
       border at all.
    2. the sheet's reel-window rim still ran at window-2 = 355..1565: the previous pass gated it on
       a flag and BOTH THEMES SET THAT FLAG, so it kept drawing. Deleted outright, and the flag is
       gone from both themes — a theme key that resurrects a border is a trap, not a feature.
    3. the reel bed (93% black) covered the grid edge to edge and painted over the sheet's cabinet,
       which was drawn underneath on the same numbers. The bed is inset 1 px now, and the sheet's
       hole is cut at the FRAME, not the window, so the metal on the cards' edge survives the cut
       instead of being erased inside the glass.

  ONE INK, ONE WEIGHT (2026-12-16, Barticus: "that is correct around the machine now !!! just match
  the borders around the bars to that color & thickness"). The machine's rule is the engine's 1 px
  stroke_hi — gold 0.85, 0.80, 0.62. Every sheet frame is now that same ink at that same weight:
  both themes' stroke and stroke_hi are the gold, rim_w is 1, hot is false, and frame() paints the
  body alone when the highlight is off. The dark `lo` underlay was always rim+2 wide, so rim_w 1
  still produced a 3 px band and no pill could ever match a hairline; with no inner rule to sit
  against, there is nothing for an underlay to underlay.

  MEASURED on the delivered cards (luma, 1 px each):
    machine border  370 / 1549 across, 200 / 895 down — the cards' first and last pixel, 1 px, 202
    pills           first ink 370, last ink 1549 — the SAME columns as the border, both rows
    and NOTHING between them: the pixel inside the border is 0-5 (the bed), not art.

  THE STACK LIFTED: the numbers block moved up the 16 the old frame's margin took (jp_y 24 -> 8,
  jp_row2_y 120 -> 104, message band 164 -> 148 so it still clears the cards), and the machine rose
  28 with it (window_y 216 -> 188, grid 200..896). machine_gap 24 -> 52: the 64 px of clear glass
  between the machine's foot and the bar is banked for the taller bar and the button's skin border.

  THE BAR KEEPS ITS LENGTH: 1536 on 192..1728, deliberately wider than the machine's 1180 — the
  machine is the cards, the bar is the machine's furniture ("the bottom Bar stays as long as it is").

  THE BAR HAS ITS OWN FRAME since the same pass — the bar's capsule hung 4 px outside its rect,
  because a stroke drawn ON the rect is half covered by the engine's opaque sleeve (measured: rows
  1038-1043 stayed at luma 22). It wraps the sleeve end to end — the bar is wider than the machine
  on purpose, so its frame is cut off at the bar's own caps (192/1728), not the machine's.

  AIR, RE-CUT 2026-12-16 at Barticus's eyes ("the numbers ... come over the border around the top
  of the machine", "the bottom bar ... has no room for a border below it"): jp_row2_y 132 -> 120 so
  the MINI/MAXI row ends at 200 with 16 px of air before the reel window at 216; bar_y 976 -> 960
  and machine_gap 40 -> 24, so the window never moved (960-24-720 = 216, cells still 232 whole) and
  the bar's foot at 1040 leaves 16 px inside the frame; frame_y 16 -> 8 and frame_h 1068 -> 1048,
  because 16+1068 put the frame's foot at 1084 — four pixels BELOW a 1080 canvas, i.e. the machine's
  bottom border was drawn off the screen.

  The cabinet is drawn ON the engine's frame rect, never beside it. The earlier composer invented
  content+16 while the engine's frame sat at 160/8 — two parallel borders 32 px apart.

  The hole is cut on that window rect and nothing else: the add 0.16-0.84 scrim is the reels'
  shadow, the top band (flat to y200, falling to 0 by y380) is where the three numerals live, and
  there is NO bottom band any more — a dim behind the bar's translucent sleeve smeared across the
  bar's own controls ("some shading goes over the Button"), so the sleeve is the darkness.
  Measured after composing: pool bands 61-67 luma, side strips 117 (cave) / 45 (jungle), corners
  9-25 (dark BY LAW — the side margins are the sheet's NO-CUT widget band, not a hole).

PROVENANCE (the art gate's five, answered)

  model        image_generate (nous build, fal backend), landscape 16:9, upscale pass on
  prompts      the two prompts are stored verbatim in docs/art/skins/prompts.txt
  plates       2048x1152 PNG, sha256 in SHA256SUMS (candidates were: cave a/b, jungle a/b)
  licence      generated for KidulWorks on the house's own account — no third-party art, no stock,
               no scan; ships GPL-3.0-or-later with the repo like every other house asset
  child gate   no text, no logos, no UI, no faces looking out, no teeth, no threat: the cave is a
               lit cavern with corals and pebbles; the jungle is a ruin with carved stone figures
               (bas-relief, not faces of characters), ferns, vines and fireflies. Answered on the
               RENDER (vision pass), not on the prompt: see VERDICTS below.
  danger line  not applicable — a scene is a room, not a symbol; the symbols stay vector (tier 1)

VERDICTS (vision pass, per candidate — the gate that rejects baked-in UI)

  cave-a, jungle-a (round 1)  REJECTED: both plates painted their own black panel + a bottom
                              control bar, i.e. UI baked into the art. The machine cannot restyle
                              or translate a painted panel, and the painted panel is where the
                              reels and the bar must go.
  cave-b, jungle-b (round 2)  ACCEPTED: no panel, no frame, no text; centre calm; art to all four
                              corners. Kept as cave-plate.png / jungle-plate.png.
  composite pass               numbers legible (87,612 / 4,380 / 12,950), frames meet the pills,
                              the glass and the cabinet inside 1 px, the room reads at the sides.

  THE HUMAN VERDICT IS BARTICUS'S AND IS OUTSTANDING — a generated image nobody looked at is
  output, not art. These are CANDIDATES at his eyes, not shipped law.

THE FINDING THAT IS NOT ART (measured, for the docket)

  render.draw() paints one flat 76% black over the whole canvas before anything else ("so the
  desktop, or whatever the game's own theme lays on top, reads through it"). On a scene that
  reads THROUGH it means 24%: the cave's side strip lands at luma 117 x 0.24 = 28 and its corners
  at 25 x 0.24 = 6, which on a TV at four metres is the "all I saw was black" defect again with a
  new cause. The two proofs are therefore both kept:

    <skin>-proof-idle.png  the engine as it is today (veil in): the honest current glass
    <skin>-proof-skin.png  the veil retired (ink only): the skin as designed

  Recommendation, not a ruling: the veil becomes a pack value — 0.76 for the bare template,
  ~0.24 when the pack carries a scene — and the scene is drawn by the app, not left to the
  desktop. That is a machine change and it is docketed, not made at 3am.

  CHROME ON TOP, A PACK IS A BACKGROUND (2026-12-16, law GAMES-TEMPLATE §4 — Barticus: "all of this
  'the Cards, pills & bottomBar' ALL would look good with a semi transparent back ground ... SO the
  background can be any background & what we have here sits over the top 'me could even have a moving
  sceen in the background' ... That means we take control of ALL the borders").

  THE TWO SKINS ARE NOW BACKGROUND PLATES. This file's pool_frames / bar_frame / window_rim are false in
  both themes: cave-scene-1x.png and jungle-scene-1x.png carry the art and NOTHING ELSE — no pill frames,
  no bar frame, no rim. Every border on the screen is the engine's: the machine's rule on 370/1549 x
  200/895, the three pills' hairlines on their own rects, the bar's hairline on its own rect outset four.
  A skin cannot put a line in the wrong place any more, because a skin puts no lines anywhere.

  THE VEIL IS DEAD. render.draw painted one flat 76% black over the whole canvas (2026-12-10); the window's
  screen is clear now (alpha 0 outside the chrome) and 91% black under the cards, the pills and the bar —
  one weight for all three. The window hands the compositor SHM ARGB8888 (was XRGB8888, which threw the
  alpha away), and window_render.Frame.draw zeroes the buffer first, because the shm buffers rotate and
  last-buffer's machine would otherwise show through the clear.

  PROOF, over a MOVING background: l0-proof-tank-f6.png and l0-proof-tank-f15.png are the engine's own
  frame — the exact ARGB buffer the surface hands to the compositor — laid over two frames of an
  underwater scene, six frames apart. The water and the fish read at FULL strength around the machine and
  at 9% through the cards, the pills and the bar; the machine's rule measures luma 202 on BOTH frames and
  the bar's hairline 198 on both. A background that moves the border is drawing it; this one cannot.

  (Live-panel note: the host's compositor has no layer-shell wallpaper tool installed and no IPC socket,
  so the moving plate was proven by compositing the committed buffer rather than by a screengrab of a
  wallpaper behind the window. The window's own alpha is in the buffer; a screengrab of it over the
  desktop's black wallpaper proves nothing either way.)

  THE BUTTON OWNS THE LINE IT BREAKS (2026-12-16, law §4b). BOB'S BALL wears a gold ring four pixels out
  from its edge; the bar's outline is cut out of that ring's disc and the ring is cut to the space outside
  the bar's outline, so each border is transparent exactly where the other is and the eye reads one stroke:
  straight, arch, straight — over the button and under it. The ring IS the button's border, so the ball drops
  its own dark rim (two contours four pixels apart read as two lines, not one), and the ball is SOLID: at
  the pill's 55% glass the bar's bed edge ghosted a straight step across the green face, and a seam through
  a button reads as a line crossing it. l0-proof-button-mask-4x.png is the gold ink alone, 4x: the straight
  lines stop and become the arch at both ends, and nothing crosses the button. (Superseded minutes later,
  same day: the clip itself was the last 1% of the seam — §4c below makes the whole outline ONE stroke,
  and that is what ships. The paragraph stays as the record of why clipping had to go.)

  THE FOUR POINTS MAKE ONE STROKE (2026-12-16, second pass, law §4c). Barticus, on the first cut: "the
  straight line needs to be cut where it meets the button's border ... it needs to be px perfect because any
  gap or overlap 'even it the colors' will be seen, so the cut of the line needs to be 'as perfect as
  possible' on all 4 points where the 2 borders meet". Clipping one stroke out of another is compositing,
  not geometry: cairo antialiases a clip, so the shared pixel is painted twice at partial coverage and the
  join keeps a light seam. The second cut stops there being two strokes. The bar's outline is ONE path —
  top edge, off the line at the ring's centreline, over the button, back onto the line at the same number,
  corner, bottom edge, the same detour underneath — stroked once with a ROUND join. The chord is solved
  from the same ring the ball wears, sqrt(r² − dy²), so the two cannot disagree: on the cave's own numbers
  the four junctions are x = 896.05 and x = 1022.95 at y = 955.5 and y = 1044.5, and two new tests assert
  each one lies on the circle to 1e-9 and IS the arc's own endpoint. 197/197 tests pass.

  l0-proof-junctions-8x.png is the four joins at 8x in one strip (top-left, top-right, bottom-left,
  bottom-right): the line touches the curve with no gap pixel and no doubled pixel, and the weight is the
  same either side. l0-proof-button-mask-4x.png is the gold ink alone at 4x — the straight lines stop and
  become the arch at both ends and nothing crosses the button.

  AND THE BALL IS UNFOCUSED INK UNTIL THE WALK ARRIVES (law §4c, second ruling of the same minute): "the
  button itself needs to turn 'unfocused text color' & ONLY green when in focus". The sphere's body takes
  base = the bar's unfocused type ink at rest and house emerald in focus; the light core and the sunken
  foot are the same arithmetic on that base, so the lit ball is byte-for-byte the 2026-12-15 ball and the
  resting one is that shading re-skinned. Measured on the glass: the ball's centre pixel is (0,98,54) with
  the focus on the button and (100,103,83) with the walk two seats away, while the ring stays (217,204,158)
  and the word's brightest pixel is unchanged in both states — the word keeps the focused ink at all times,
  because a grey word on a grey ball reads as a dead button. l0-proof-bar-ring.png is the glass with the
  focus on the button; l0-proof-unfocused.png is the same glass with the walk on Lines: sand ball, gold
  arch, bright word. l0-proof-spin-word.png is mid-spin: the word is no longer blanked by the `.spin`
  branch, it rides the ball's own breath.

  THREE PLATES, A TIDE, A PRESS (2026-12-16, third pass, law §4c). Barticus, in the room: "every new thing
  brings some extra things BUT its really starting to look professional".

  THE THREE PLATES. Times and Lines used to paint a plate only while they held the focus, so two thirds of
  the bar's colour was a focus flag that vanished when you walked away. Both are now painted every frame
  with the SAME banded shading the focused pill wears, re-skinned to the bar's unfocused type ink, and
  `lit` (which was the ball's own boolean) is what turns them emerald. Measured on the glass at the same
  pixel: the Lines plate is luma (49,47,41) at rest and (12,44,27) with the focus on it. The word keeps the
  focused ink in all three states — the ball's own words were ruled that way minutes earlier, and sand on
  sand read as a dead pill. l0-proof-pills-rest.png is the bar with the focus on the button (green ball,
  two sand plates); l0-proof-pills-focus.png the same bar with the focus walked right (sand ball, green
  Lines plate).

  THE TIDE. The beads used to go DARK one at a time and the bays ran a travelling spotlight; he asked for
  the inverse, so the whole walk is now lights ON: outward from the lead bead through the row and on
  through the bay's marks to the screen's edge, every ball staying lit behind it, the ends holding for a
  beat, and then the tide draining from the ends inward with rank 0 finishing its fade exactly on the
  third reel's landing. One rank scale, thirteen a side, in balls.kig (`walkLight`), with the outbound beat
  derived from `walk_home_ms` so the two legs cannot drift. Measured at the turn (t = 1 630 ms): a row bead
  goes (74,70,61) at rest to (104,101,87) at full light, and a bay mark from (42,40,34) to (2,119,72).
  Nothing on the bar toggles any more: every ball is a 150 ms fade between its glass and its full light,
  and a test steps the whole walk in 5 ms frames proving no ball moves more than 0.12 of a light in a step.
  That is what kills the "weirdness in the flow" — there is no off.

  THE PRESS. The button used to breathe (two dips to 0.14) on the same clock. It is now at alpha 1.0 for
  the entire spin, and the press is MOTION instead: the ball and its word drop 4.5 px on the hit and spring
  back through a hair of up-travel, settled inside 260 ms, and then it does not move again until the spin
  ends. `pressDip` is a damped spring, tested for the over-travel — a ramp would have been a fade by another
  name. The word rides the same offset (a sphere that moves and lettering that floats is two objects).

  THE GAP. The lead bead is 1.22x the row's radius and used to sit 0.94 pitches out — measured edge gap
  4 px where the row leaves 11. The gap is now a property of the ROW (pitch - 2r) and the lead bead's
  centre is solved from it, so its edge leaves the row's own gap: (16 + 9.6 + 19.5) / 41.6 = 1.085 pitches.
  Measured after the change: 10 px at y = 1000 against the row's 11 (one pixel of raster between two
  different-sized circles). On the "maybe room for another ball next to the BUTTON": with the gap uniform
  the lead bead's inboard edge is 36 px from the ring; a standard bead plus one gap needs 42. It is 6 px
  short. Two standard beads would fit exactly (85 px of space) but only if the lead bead drops its 1.22
  size — that is Barticus's call, not mine to spend.

  199/199 tests pass (two new: the lead bead's gap is the row's to 1e-12 at every radius; and the button's
  press must over-travel). l0-proof-tide.png is the glass at the turn of the tide, every light on.

  ALL BORDERS GO, AND THE FOCUSED PLATE WEARS THE BALL'S LIGHT (2026-12-16, fourth pass). Barticus:
  "100% your best pill shading yet on the 'unfocused pills' ... BUT now we need the 'focused green' to be
  brighter -> the same as big green button ... & all borders GO & the flowingBalls become the borders
  around the info parts".

  THE TWO WEIGHTS. The stops were never the problem — the WEIGHT was. The plate is glass at 0.55 while the
  ball is solid at 1.0, so the same emerald came out at half the luma: measured on the glass, the focused
  plate read green 103 at its top against the ball's 143. The focused plate now wears the BALL'S four stops
  (0.0 / 0.18 / 0.62 / 1.0) at 0.75 — its profile 146 / 121 / 98 / 84 / 70 against the ball's
  144 / 139 / 125 / 107 / 95 down the centreline. The head band is 18% and not the ball's 26% because a
  sphere's core is small and a pill stretches it across the whole width. THE UNFOCUSED BRANCH IS UNTOUCHED,
  byte for byte: same three stops, same 0.0 / 0.48 / 1.0 positions, same 0.86 / 0.52 / 0.30 bands, glass at
  0.55 — that shading is the keeper, and it is now also the house's "home pill" weight. The darker emerald
  he liked (0.62 / 0.34 / 0.14) is kept as `kcontrols.paintHomePill` + `home_emerald_bands` for other
  places, callable rather than remembered.

  NO BORDER ON THE BAR. `kcontrols.BAR_FRAME = false` — the frame block stays in `paintBar`, unreachable,
  with its geometry intact (outset 4.5, one pixel, path half a pixel in, the arch at spin_ball_r + 4.5,
  round joins at every junction). The ball's ring rides the same const, because the bar's frame and the
  arch over the button are ONE stroke — straight, arch, straight. Verified on the glass: the four rows at
  the bar's foot that carried the pale-gold rule now carry zero pixels of it. The top row's one-pixel rule
  goes the same way, `render.TOP_PILL_RULES = false`, stroke kept as the measured geometry.

  WHAT IS NOT DONE, AND WHY. The machine's own border is not engine chrome — it is the SKIN's plate art
  (cave-plate.png), generated rather than drawn, so "all borders go" needs a borderless plate cut or a mask
  ring before the ball string can stand on the machine's edge. That is the next pass, with the string's
  cluster (bright - emerald - bright) and the lap speed taking a smooth rate from the segment and the win.

  THE BAR'S CENTRING IS NOT DONE EITHER, and the reason is measured: the bar is already dead-centre on the
  glass horizontally (192..1728, centre 960) and 52 px below the machine's foot, with 40 px of glass under
  it (960 + 80 = 1040, glass 1080). Making that 46/46 means `bar_y` 954; making it 52/52 means 948. BUT
  `bar_y` is the layout's anchor — `window_y = bar_y - machine_gap - window_h` and the grid hangs off the
  window — so moving it 6 px drags the machine, the docked badge and the CFC band with it, and three tests
  carry taste constants (8, 40, 52) that then fail. Tried 948, measured the failures, reverted in the same
  session rather than ship a machine re-anchored on arithmetic. It is one layout pass with him in the room,
  and the two numbers he has to rule on are: does the machine ride up 12 px (948, 52/52), or does it stay
  and the bar come up 6 (954, 46/46, and `window_y` stops being derived from the bar)?

  ONE BALL, ONE PHASE — THE FLOW IS SIZE (2026-12-16, fifth pass). Barticus: "make all balls the same size &
  all work together 'not a separate bigger ball' ... so even gaps the whole way ... they should be idle at 2/3
  size - then when 'light up' they also grow to full size & then fade down to 1/3 when darker & then they come
  back to 2/3rds size while they wait to 'light up again' ... they all flow together".

  THE LEAD BEAD IS RETIRED AS A SPECIES. `balls.lead_scale` 1.22 -> 1.0, which makes `leadPitchFor` exactly
  1.0 for every radius: it keeps its SEAT (one more ball between the row and the button, so the walk still
  starts inboard of everything) and nothing else. Measured at rest on the glass: every ball 20-21 px across
  the whole bar, including both lead beads, on a 42 px pitch — one radius of air between every pair.

  THE SIZE IS THE FLOW. Every ball runs the SAME pulse and the pulse travels, one rank behind the one
  inboard of it: idle 2/3 of the row radius, full at full light, down through 1/3 and darker than glass
  behind the wave, then back up to 2/3 and waiting. `balls.beadPhase` runs two identical pulses per spin —
  the outward wave from the press and the home wave that ends on the third reel's landing — so nothing on
  the bar has a state of its own. Measured frame by frame: 380 ms after the press the two lead beads are 32
  px (full) with their neighbours at 24; at 880 ms the bulge has moved out to the middle of the row and the
  lead beads are back at 21; at 1 480 ms the row is asleep and the wave is in the logo bays; at 2 280 ms it
  is coming home. Size and light move together: `beadRadius` and `beadPhaseAlpha` are both driven by the
  one phase, so a ball can never be big and dim or small and bright.

  THE PRESS DOES NOT WOBBLE (Barticus: "the button press not so much"). The old curve sprang back through a
  7% over-travel, which on a solid emerald ball reads as a bounce. Now: down 5 px in 24 ms, 40 ms resting at
  the bottom, one clean ease-out by 230 ms, dead on zero and monotonic on both legs — and the test asserts
  the monotonicity instead of demanding an overshoot.

  STILL OPEN: the bay marks (the small beads at the logos) still ride the old `walkLight` tide and brighten
  without changing size. They are marks, not balls, and he has not ruled on them yet.

  THE WALK IS LOCKED TO THE BUTTON, AND IT IS ALL LIGHT (2026-12-16, sixth pass). Barticus: "lock the Button
  with the closest ball -> so the both light up at the same time & then on the left side of the Button, it
  walks 1 by 1 left & on the right side, it walks right 1 by 1 until done, then comes back inwards/the
  oposite way, until the ball closest to the Button on either side 'synced' light up & stops & the balls
  breath once after the full process is complete" — and, arriving mid-build, "the action to 'Light up' is the
  thing that the timing goes off -> so bigger & brighter NOT darker as part of the timing anywhere".

  NO DARK BEAT AT ALL. The 1/3 trough is retired (`size_dark`, `walk_dark_hold_ms` gone): a ball rises to
  full and settles back to its idle 2/3, and nothing on the bar ever gets smaller or dimmer than idle. That
  removes the second thing moving, which is what made the eye read the walk as skipping.

  THE START IS THE PRESS. `walk_start_ms` 150 -> 0, so the two lead beads begin their rise on the press's own
  frame, together, mirrored. Measured on the glass 60 ms in: both lead beads at 25 px while every other ball
  is still 21.

  THE STOP IS THE SYNC. `walkSyncMs()` = walk_home_ms - breath_ms (2 280 ms) is the frame the two nearest
  balls are lit together; rank 0's home pulse now peaks there, and `walkBackGapMs()` is solved from it. Then
  the BREATH: one 420 ms sine swell of the whole bar, every ball identical, landing at rest exactly on the
  third reel's landing (2 700 ms) — so the walk ends in a breath instead of in a stop, and the engine's sync
  law is untouched.

  THE BAR IS 12 UP (Barticus: "try 12px up higher 'closer to the machine'"). bar_y 960 -> 948 and
  machine_gap 52 -> 40, so `window_y` stays 188 and NOTHING above the bar moved: the reel window, the grid,
  the jackpots and the docked badge are all still exactly where they were. Air on the glass is now 40 above
  the bar and 52 below it. `above` (the top air) stays 4 px as it always was. The next ruling he has already
  named — peg the bar to the machine's foot and shrink the machine when the glass has no room — is NOT built.
  The measurement that motivates it: with bar_y 948 and the gap kept at 52 the machine rises to 176 and the
  jackpot row's foot (184) lands 8 px inside the window's top, so the machine cannot ride up without giving
  its own height back. The gap is what absorbed the 12 px this time; the shrink is the answer for a glass
  that has no gap left to give.

  THE BORDER IS BALLS (2026-12-16, seventh pass). Barticus: "we need the 'moving border' to see if it is
  correct, i think it could be correct BUT i wont know until we actually have the balls as the borders for
  the machine ... get the balls on there & i have a good look at it".

  The machine's border is no longer a 1 px rule with balls beside it: it is 80 balls hung on the frame's
  own edge, the same beads as the bar, on the SAME clock. The rule stays underneath at a quarter of its ink
  as the thread they hang on. The path starts at the bottom centre — the button's own column — and runs
  both ways at once: along the frame's foot, up the sides, across its head, meeting at the top centre.
  `ringRank` is `min(i, n-1-i)`, so ball i and ball n-1-i are one rank at mirrored points: the two fronts
  are exact mirrors, and the border ranks begin at 13, straight on from the outermost logo mark.

  ONE BEAT, DERIVED: the beat is no longer a constant. `walkGapMs(ranks)` gives the outward run 56% of the
  runway between the press and the sync frame, and the return takes what is left — 87.7 ms at the bar's 13
  ranks (the 90 ms the row has always walked), 21.5 ms out / 14.0 ms home with the border's 53. At the head
  the two fronts therefore arrive together and the breath lands on reel 3 exactly as before.

  MEASURED ON THE GLASS (the frame is 370..1550 x 188..884, beads on a 46.9 px pitch): at 500 ms the lit
  run on the frame's foot is x 608..1312, sixteen beads, every one of them mirrored about 960; at 1300 ms
  the same run is along the head, 561..1359, again exact; at 1900 ms the light is at the two bottom
  corners. Corners carry exactly one bead, and ball 0 and ball 79 flank the button's column by half a pitch
  each. No bead touches the jackpot strip: the head of the ring sits on 188, four px under the numbers.

  THE KNOB HE IS JUDGING: at 80 balls a 150 ms fade spans seven ranks, so the front is seven balls wide —
  a runner, not a strobe. A wider front means fewer, bigger border balls (`border_r`); one ball at a time
  means the ring count has to come down to about a dozen a side. The count is one number off the perimeter,
  so that is a single change.

  SMALLER, CLOSER, AND NO LINE (2026-12-16, eighth pass). Barticus: "bottom bar walk is perfect !!! However
  the balls on the machine are way too far apart, they need to be much closer together & NO line showing
  between the balls just a gap & the individual balls should be much smaller ... we will still have to make
  the Button a little smaller ... only about 6px max smaller".

  RADIUS 18 -> 11, PITCH 2.6r -> 2.2r. The frame's perimeter is 3752 px, so the ring goes from 80 balls on
  a 46.9 pitch to 155 on a 24.2 pitch. A ball at rest is 14.7 px across (two thirds of its 22 lit), the gap
  between two of them 9.5 px: a string of studs, not rivets with a hand's width between them.

  NO LINE. Two things were drawing one, and neither was the border:
    * THE WINDOW SHEEN. `vGradient(white, 0.03 -> 0)` over the window's top fifth was painting a 12 px bar
      of SOLID white — rows 188..199, 1204 px wide, every pixel 255,255,255 — sitting exactly where the
      machine's head of balls hangs. (Measured; it is the "line between the balls" he could see, and it was
      in every proof since the skin landed.) SHEEN = false: bands, not patterns, from here on.
    * THE CARD BLOCK'S OUTSIDE RULE. The 10% white rectangle stroked on the grid's own edge rendered pure
      white — 255,255,255 at x=369, a 1 px thread the frame's whole height, straight through the gaps
      between the side balls. Removed with the border it belonged to. The interior column lines stay: they
      measure 12/255, which is their ink, and they are inside the reels, not between the balls.
    * The reel bed also goes edge to edge now (inset 1 -> 0), so the sheet's baked cabinet rule cannot show
      under the balls either.

  THE BUTTON: six pixels off the diameter, exactly as he asked — 172 -> 166, radius minus three, taken off
  the top so the ring's reserve and the glass floor are untouched and the mass sits three lower. Its centre
  is unchanged at 987.5, i.e. it is no longer pinched against the floor by the 7 px reserve and the ring
  reads clear of the glass.

  WHAT IS UNDER REVIEW NOW: at 155 balls the derived beat is 11.7 ms a rank and the 150 ms fade spans
  thirteen ranks, so roughly 30% of the border is inside the wave at any instant — measured 47 of 155 balls
  above the lit threshold mid-run. That is a wide, soft tide rather than one ball running. The knob is
  `walkFadeMs(ranks)`, not the count: clamp the fade to a few gaps and the border tightens to a runner while
  the bar, at 87.7 ms a rank, stays on the 150 he has already called perfect.

