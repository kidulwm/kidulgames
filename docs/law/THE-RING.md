# THE RING — the whole glass on the arrow keys, peeks included

  LOCKED 2026-12-09 by Barticus. Amends KGCONTROLS.md §7, CONTROLS-BAR.md §2 and THE-SET.md §7.
  Cited by W14.

## 0. HIS BRIEF, VERBATIM

  "the pillsBar when reaches the far left pill >>>> only on these games as that is the only place
  where we want them now >>> is the far left pill + 1 more movement hops to the peek, for up & down
  movements only that stay CFC'd on the peek, & a right movement hops back to the pillsBar >>>> then
  the peeks can be scrollable to hold a lot more info than on screen at any one time >>>> maybe on
  both sides, so far right hops to the right peek & back, treated like an 'extra pill' with hard
  stops on the peek as the last pill in the pillsBar >>> that way the whole screen is navable from
  the arrow keys >>> with gsi of course"

## 1. ONE GRAPH, AND IT IS DATA

  Navigation is a GRAPH with four neighbours per node, declared in one table, read by the key
  handler, by the pointer, and by the braille output alike. No surface invents its own walking
  rule, and no key is special-cased in a switch somewhere.

  THREE INVARIANTS, and they are tests, not intentions:

    MUTUAL      if A.right is B then B.left is A. A one-way edge is a trap, and traps appear
                exactly at hops.
    HARD STOP   every axis ends in an explicit NULL, never a wrap. The house input law already
                says hard stops; the peek is not an exception to it, it is the last stop on it.
    REACHABLE   every node is reachable from SPIN in both directions, and no node is orphaned.

## 2. THE RING AS BUILT

      [ LEFT PEEK ]  [ SOUNDS ]  [ PRICE ]  [ SPIN ]  [ RUNGS ]  [ SPEED? ]  [ RIGHT PEEK ]
         idx -1          0          1         2          3          4          idx 5

  AMENDED 2026-12-09, HIS SECOND RULING ("my bad >>> I think 5 is better because spin is the middle
  button & there is 2 types of raises or lowers"). FIVE PILLS, and the arrangement is the argument:

    THE STAKE IS A PRODUCT OF TWO VARIABLES (STAKE.md §1), so the two variables sit ONE PRESS either
    side of the button — PRICE left, RUNGS right — and a change of stake is: one press out, up/down,
    one press back, middle. He said it exactly: "a change in bet size is 1 left or right & up/down
    then the opposite way back to the spin button for a middle button press".
    THE TWO ENDS ARE THE PERFORMANCE KNOBS: SOUNDS (how it sounds) at the far left, and the far
    right seat — how fast it moves — still open, argued in KGCONTROLS §3.
    SPIN IS THE MIDDLE OF BOTH BAR AND RING: idx 2 of 0..4, dead centre, three presses either way.

  THE THREE-PILL ARRANGEMENT I WROTE AN HOUR AGO IS WITHDRAWN. It made both peeks two presses away,
  which was my arithmetic, not his need; his five-pill bar buys symmetry and puts the two variables
  where his hand expects them, at the cost of one press to a peek and every pixel the bar has.

  Seven nodes, SPIN the middle by count: three presses left, three presses right, either way, and you
  are at a peek. The peeks are not new pills; they are the SAME pill pushed one step past the end —
  one node each, styled and behaving like a pill, with the hard stop on their far side.

  The left peek (THE TABLES) hangs off SOUNDS, the leftmost pill, where the leftmost thing belongs.
  The right peek (THE POOLS) hangs off the far-right pill WHATEVER IT IS: the peek belongs to the END,
  not to a particular noun, so choosing the fifth pill never re-shuffles the ring.

## 3. THE HOP — one press past the edge, and only from the edge

  ON SOUNDS (idx 0), ← → LEFT PEEK. On the far-right pill (idx 4), → → RIGHT PEEK. That is the whole
  gesture: "the far pill plus one more movement". One press, not two, and never from the middle of the
  bar — a hop that can happen anywhere is a shortcut that steals a pill.

  RETURNING LANDS ON THE EDGE PILL, NOT WHERE YOU CAME FROM. → out of the left peek lands on SOUNDS,
  ← out of the right peek lands on the far-right pill. The peek is a pill at the end of a bar; you
  step back onto
  its neighbour, exactly as you would between any two pills. Anything cleverer (remembering a
  mid-bar pill) makes the ring depend on history, and a ring that depends on history cannot be
  learned.

  HOP DEBOUNCE 120 ms, one hop per press, so a held arrow does not fall in and straight back out.

  OUTSIDE THE PEEKS, ←/→ walk the five pills with hard stops. ↑/↓ now do what his ruling says: ON A
  PILL THAT OWNS A VARIABLE THEY MOVE THE VARIABLE AND THE PILL STAYS FOCUSED — ↑/↓ on BET walks the
  eight denominations, ↑/↓ on SOUNDS walks the volume rungs, and the number changes under a focus
  that never moves. On SPIN, ↑/↓ are deliberate nulls: SPIN holds no variable and nothing above the
  bar is focusable. The peeks take NOTHING away from the bar; they extend it at both ends.

## 4. INSIDE A PEEK — up and down, and the focus stays CFC'd

  ARRIVING puts focus on the peek's FIRST ROW, and the row wears the same CFC token as a pill:
  `pillsbar_color` hairline plus `pills_fill` at 0.30, never a second focus language. The peek's
  frame takes the focused frame ink while the peek holds focus and the calm ink when it does not.

    ↑ / ↓        walk the rows, HARD STOPS top and bottom, no wrap, no cycling
    ← / →        leave the peek and land on the edge pill (§3). On the far side, a hard stop.
    ENTER        acts on a row ONLY if that row is pressable. A readout row is inert: no beep,
                 no flash, nothing. A peek that pretends to respond teaches a player to press
                 things that do nothing.
    ESC          same as leaving: out to the edge pill.

  THE FOCUS ROW IS ALWAYS FULLY VISIBLE: scroll-into-view keeps one clear row above and below the
  focused row. A focus mark half under a fade mask is a focus mark the player cannot find.

  HARD-STOP TELL, the same one the bar uses and no new vocabulary: the focus token nudges 2 px
  outward and returns over 80 ms, once per press. It is a physical edge, not an error.

## 5. THE SCROLL — the frame stays, the content moves

  A peek holds far more than it shows, and it scrolls INSIDE its own frame:

    * the frame, the edge pill and the bar are fixed; only the row column moves;
    * the scroll is continuous under the arrow keys (row by row, one row per press, so the
      braille and the eye agree), and free under a wheel or a drag;
    * a hairline rail on the peek's inner edge appears ONLY when the content is longer than the
      frame — a rail on a list that fits is decoration, and decoration reads as more content;
    * nothing auto-scrolls, ever, and nothing reorders itself under a finger;
    * scroll position survives leaving and returning within the same spin cycle, and RESETS on a
      fresh spin, because a fresh spin is a new question.

## 6. WHEN A PEEK MAY BE ON THE GLASS

  THE PEEK WAITS FOR DARK GLASS. If any link is lit, the hop is REFUSED with the hard-stop tell and
  the peek does not open. This is CARDS-AND-LINKS §6 (money beats information) made mechanical: a
  player may not even ASK for a table while money is on the reels, because the ask puts a panel over
  the answer they are about to read.

  NO BAR, NO RING. During a spin the bar is not on the glass (CONTROLS-BAR §1), so there is no bar
  focus and no peek: the reels are the whole of the game. The ring cannot be walked into a peek
  mid-spin because the ring is not mounted.

  SUMMONED BY FOCUS, DISMISSED BY LEAVING. In 220 ms, out 400 ms on the house ramp, monotone, never
  painted at alpha 0. Leaving starts the out ramp immediately — the bar retreats the same way, for
  the same reason: the thing that summoned it has gone.

## 7. WHAT MUST BE VISIBLE WITHOUT SUMMONING — amends THE-SET §7

  THE BANNER CARRIES THE POOLS, ALWAYS. One line, readout only, never pressable, in the banner's
  muted ink:  MINI n · MAXI n · GRAND n.  A jackpot a player has to go and fetch is a jackpot
  nobody is chasing, and the brief was "advertised in real time".

  So the division is now clean, and it supersedes the "the peek may stay there" ruling: NUMBERS THAT
  MUST ALWAYS BE SEEN LIVE ON THE BANNER (balance, win, the three pools); DEEP CONTENT LIVES IN THE
  PEEKS AND IS SUMMONED (the paytable's 3/4/5 by kind, and whatever the pack adds). Nothing is
  permanently on the glass except the banner, the bed and the grid.

## 8. POINTER, WHEEL, AND BRAILLE

  POINTER — clicking the peek's exposed edge while it is on the glass focuses it; the wheel scrolls
  a peek under the cursor; a click on a pressable row is Enter. No hover ever summons a peek: hover
  is not intent.

  BRAILLE — every node in the graph and every row in a peek is a LABELLED focus item on the same
  ring, so KidulFlow enumerates exactly what the arrows would walk, in the same order, from the same
  table. If the braille order and the arrow order can diverge, they are two laws and one of them is
  already wrong.

## 9. WHAT THIS AMENDS, ON THE RECORD

    KGCONTROLS.md §7    "←/→ walk the five pills with HARD STOPS at both ends" — still true; the
                        stops now have one node beyond them. ↑/↓ leave the bar — still true, and
                        now explicitly only when no peek holds focus.
    CONTROLS-BAR.md §2  unchanged in substance; ↑/↓ behaviour restated above.
    THE-SET.md §7       the peeks' permanence is superseded by §7 of this law: always-on numbers
                        move to the banner, deep content is summoned.
    CONTROLS.md §1      UP/RIGHT = BET UP and DOWN/LEFT = BET DOWN was already superseded by the
                        BET stepper (KGCONTROLS §3); with this law the arrows are navigation and
                        nothing else, and the file should carry that cross-reference.

## 10. PROOF — how we know the ring is built

    a) the graph's invariants hold as tests: mutual edges, exactly two hard stops per axis, zero
       orphan nodes, every node reachable from SPIN both ways;
    b) from SPIN, ←←← reaches the left peek and →→→ the right peek, and nothing in between is
       skipped;
    c) a hop can only start on pill 0 or pill 4 — pressing ← on pill 1 walks to pill 0 and stops
       there;
    d) leaving the left peek always lands on MUTE and never on a remembered pill;
    e) the hop is refused, with the 80 ms hard-stop tell, whenever a link is lit;
    f) a peek's rows scroll with hard stops and always keep one clear row above and below focus;
    g) the banner's three pool numbers equal the stored pools to the credit, on every build;
    h) braille and arrows enumerate the identical ring, asserted from the shared table, not
       observed.
