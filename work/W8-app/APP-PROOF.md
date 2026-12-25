# APP-PROOF — W8-app, `kpoke` (THE REEF, playable loop, headless)

Wires three proved modules into one binary that a person can press:

| module | what it owns here | vendored |
|---|---|---|
| W5 `layout.zig` | every rect on the glass (one table, 236 px cells, credits-only meters, docked badge) | `src/vendor/`, byte-identical (`run.sh` step 1 `cmp`) |
| W2 `reel_motion.zig` | per-frame reel motion, stop order, spin timing | `src/vendor/`, byte-identical |
| W7 `strips/paytable/evaluator/feature/wallet/rng` | the 243-ways maths, the feature ladder, the wallet | `src/w7/`, byte-identical |

```
./run.sh                      # cmp + 89 tests + build + six frames + two scripted runs
./kig-out/bin/kpoke < session-input.txt   # 200 spins, CONTROLS.md verbs
./kig-out/bin/kpoke --shots=shots         # the six PNGs
```

Every number below was printed by these commands (`test.log`, `shots.log`, `session.log`,
`verb-probe.log`).

## 1. The state machine

```
                    BET UP / DOWN / bet_index
        ┌──────────────────────────────────────┐
        │                                      ▼
     ┌──────┐   any bet press              ┌─────────┐
     │ idle │ ───────────────────────────▶ │ betting │
     └──────┘                              └─────────┘
        ▲                                       │
        │                                       │ SPIN (and credits >= bet)
        │                                       ▼
        │                                  ┌──────────┐  first reel stops  ┌──────────┐
        │                                  │ spinning │ ─────────────────▶ │ stopping │
        │                                  └──────────┘                    └──────────┘
        │                                       │                               │
        │                                       │ SPIN again                    │ last reel stops
        │                                       ▼                               ▼
        │                              (fast-forward)                      ┌────────────┐
        │                                       │                          │ evaluating │
        │                                       │                          └────────────┘
        │                                       │                               │ wallet.spin(total), once
        │                                       ▼                               ▼
        │                                  ┌────────────┐  feature triggered ┌────────────┐
        └──────────────────────────────────│ presenting │ ─────────────────▶│  feature   │
                                           └────────────┘                   └────────────┘
```

Transitions that matter:

* **SPIN, idle/betting/broke** — draw five stops from the RNG, build the grid, evaluate nothing
  yet. The wallet is untouched while the reels turn.
* **SPIN while busy** — fast-forward: if the reels are still turning, the spin settles now
  (exactly once); the whole presentation is skipped and the result stays on the message line.
  The stops, the result and the credited amount are unchanged, and a second spin is NOT started.
* **all reels stopped** — `evaluating` is instantaneous: `evaluator.evaluate(grid)` runs, the
  feature plays if 3+ scatters, and `wallet.spin(total)` debits the bet and credits the win in one
  atomic call. `presenting` then walks the runs richest-first, then the total.
* **presenting → feature** when the spin triggered; `feature` walks VENI/VIDI/VICI then one card
  per free game (the multiplier actually in force). `completePresentation` leaves `WIN n CREDITS`
  on the glass, not "GOOD LUCK".
* **bet beyond credits** — refused with the exact words; a refused *bet* is not a state change
  (the standing bet is still playable). `broke` is entered only when a **SPIN** cannot cover the
  standing bet, and `BET DOWN` leaves it.
* **INFO** is modal: it covers the play surface, and SPIN/BET are dead until it closes. **MUTE**
  is legal in every state.

## 2. INPUT VERB COVERAGE — CONTROLS.md, five verbs and nothing else

`input.Verb` has exactly five fields; a test asserts that and that no
reset/buy/cash-out/top-up/auto-spin/gamble/stop name exists.

| verb | legal in | illegal (must be a no-op) | the test that proves the illegal press does nothing |
|---|---|---|---|
| **SPIN** | idle, betting, broke (refused if it cannot cover); spinning/stopping/presenting/feature = **fast-forward** | INFO open | `SPIN while INFO is open does nothing at all`; `SPIN during a spin fast-forwards: one debit, one credit, same result`; `SPIN during the presentation fast-forwards without re-crediting` |
| **BET UP** | idle, betting, broke | spinning, stopping, presenting, feature, INFO open | `every verb pressed in an illegal state is a no-op with no wallet effect`; `BET UP / BET DOWN walk the eight denominations and refuse past the ends`; `BET UP above credits is refused with the words, and never touches the wallet` |
| **BET DOWN** | idle, betting, broke | spinning, stopping, presenting, feature, INFO open | same three tests (the table asserts the exact wallet snapshot is unchanged) |
| **INFO** | idle, betting, broke | any busy phase | `INFO toggles in idle, is a no-op mid-spin, and blocks bets while open` |
| **MUTE** | every state, including INFO open | none | `MUTE toggles in every state and never touches the wallet` |
| **bet_index N** (direct pill) | idle, betting, broke | N > 7; any busy phase; INFO open | `BET INDEX selects a pill directly, refuses an index outside 0..7 and an overbet` |

The illegal-press tests compare a snapshot of `credits, bet, staked, won, spins` before and after,
not a message. `verb-probe.txt` repeats it at runtime through stdin: **3 illegal presses, 0
failures, ledger BALANCED** (`verb-probe.log`).

## 3. The six frames (rendered by running the binary, `--shots`)

All six observed at **1920x1080 px** (layout `init(1.0)`; `identify`/PIL check in `run.sh`).

| file | phase at capture | message line |
|---|---|---|
| `frame-idle.png` | idle, t=0 | `GOOD LUCK` |
| `frame-spin.png` | stop, t=1904 ms — reels 1-2 stopped, reel 3 `decel` (169 ms to stop, blur 0.04), reels 4-5 `cruise` (blur 1.00) | `SPINNING` |
| `frame-win.png` | present, seed 168: 8,792 credits at a 1,000 bet → **175 credited at bet 20**, 3 runs, 12 winning cells gold-framed | `WIN 175 - ACE 5 OF A KIND 39  +1 MORE` |
| `frame-feature.png` | feature, seed 147: 3 scatters, 10 free games, badge `4X`, reels at rest | `CARD 3: 4X - GAME WIN 73 - FEATURE TOTAL 73` |
| `frame-broke.png` | idle after a refused bet: credits 25, bet 20, BET UP to 50 refused, wallet unchanged | `BET 50 EXCEEDS CREDITS 25 - BET REFUSED` |
| `frame-info.png` | idle, INFO open | panel (below) |

`frame-spin.png` is checked, not hoped for: the harness asserts reel 0 stopped, reel 1 stopped,
reel 2 in `decel` before it writes the PNG.

`frame-info.png` is the compliance surface, on the glass one press away: **RTP 90.03%**
("enumerated over all 3,200,000 reel combinations"), **top prize 62.784X** per paid spin (base
game), the feature-inclusive figure 4,380.6X (see §5), the eight creature lines, and the six
absences in plain words: NO CASH OUT / NO BUY / NO TOP UP / NO AUTO-SPIN / NO GAMBLE / NO MANUAL
STOP.

## 4. Session proof — 200 spins, fixed seed, assertions after every spin

`session-input.txt`, seed 20261209, bet 20 (via `bet_index 2`), allowance 100,000:

```
spins              200
start credits      100000
end credits        100270   (rendered "100,270")
total staked       4000
total won          4270     (base 2911, feature 1323)
observed RTP       106.7500%  +/- 70.96 pp (95% CI 35.79..177.71)
drift vs exact     +16.72 pp = +0.46 se  (an ordinary draw)
largest single win 1053 credits (spin 52)
triggers           4        longest loss run 15
carry (mcr)        560      ledger: 100270 + 4000 = 100000 + 4270 -> BALANCED
assertions         200 spins, 0 failures
VERBS              spin 200  bet 1  info 2  mute 1  fast-forward 0  refused 0  ignored 0
```

Every spin asserts, on the **same frame path**:

* `credits + staked == start + won` and `stats == wallet` (the ledger balances exactly);
* `bet <= credits` at spin entry, and `credits >= 0` always (u64 + the wallet's own check);
* the paid grid re-derived from `plan.stops` evaluates to the same total (independent recompute);
* `last_win_mcr == (ev.total + feat.total) * bet` exactly, and the credited amount equals
  `(last_win_mcr + carry_before) / 1000` with the remainder carried;
* the **rendered credit string** (`render.creditString`, the same function the meter uses) parses
  back to `wallet.credits`;
* no spin ever leaves the wallet short: `wallet.spin` refuses rather than overdraws.

The 200-spin RTP is one draw from a 1-in-83 feature distribution; the interval is the honest
statement, not the point. Corroboration at 2,000 spins (same seed and bet, allowance 1,000,000):
**99.0375%, +0.79 se**, largest 2,042, 26 triggers, ledger balanced.

## 5. Honesty

**The top prize on the glass is 62.784X — 62,784 credits at a 1,000 bet — and it is enumerated,
not asserted.** The test `HONESTY GATE` runs W7's full 3.2M-combination enumeration and checks
the constant the app prints. The 1,866X paytable ceiling is never printed; it is unreachable on
these strips (whale sits on reels 1, 3, 5 only).

**FINDING, reported rather than hidden: 62.784X is the maximum of ONE PAID SPIN, not of the
machine.** A spin that triggers the feature also plays 10 or 15 free games at 2X..5X, so the
overall ceiling is larger:

```
48,536       richest grid carrying four scatters (enumerated in `FINDING` test)
+ 62,784 x 69  (15 free games; ladder sum 2+3+4+5x12 = 69)
= 4,380,632 credits = 4,380.6X at a 1,000 bet
```

That is attainable (each free game is an independent draw, so the top grid can land 15 times
running), never observed, and astronomically unlikely. The footer says **"62.784X PER SPIN"** and
INFO prints both figures with their derivation. The 2,000-spin run already produced a 102.1x
feature win (base 6,680 + feature 95,400), which is how the gap was found. **Decision for the
CEO/W3:** if the glass should headline the feature-inclusive maximum, that is a different
certificate and this figure is ready for review.

**RTP.** 90.0308% is W7's enumerated figure; the app prints it in INFO with the number of
combinations. Session RTP is printed with a 95% interval using the *feature-clustered* sigma
(5.12 per bet, W7 RTP-PROOF §2), because a 200-spin point estimate without an interval is a
rumour.

**No allocation on the frame path.** `step/apply/advance` take no allocator and the `Machine`
struct is reflected at compile time: every field (recursively) is an int, bool, enum, float, array
or plain struct — no pointer, no slice, no error union. Test: `the machine struct holds no pointer
or slice`.

**The glass is ASCII.** Cairo's toy text API latches a hard error on the first invalid UTF-8 byte
and silently drops every later draw. The message layer asserts ASCII (`every message ... is ASCII`)
and `writePng` checks `cairo_status` and fails loudly instead of writing a blank cabinet.

## 6. Two renderer defects found by rendering, not by reading

1. **An em dash blanked the machine.** `WIN 175 — ...` made cairo latch `INVALID_STRING` at the
   message line; every rect after it (window, reels, badge, pills, SPIN) was silently dropped and
   the PNG was written anyway. Fixed by ASCII-only messages plus a `cairo_status` check. Visible
   in the first `frame-win.png` (20 KB, blank) versus now (73 KB).
2. **The reels restarted under the win.** The renderer fed `phase_t` (the presentation clock) to
   W2, so at 800 ms into the win every reel was mid-spin again and no winning cell was framed.
   Fixed with `View.reel_t` (the spin's end time whenever the reels are not turning). This is why
   `frame-win.png` now shows the landed grid with 12 gold cells.

## 7. Deliberate deviation from a proved module

W2's `sampleBonus` models "three words then exactly two cards (4x, 5x)". GAMING-RULES §9 and W7's
feature ladder make the multiplier climb per free game (2, 3, 4, 5…5) and require the card shown
to be the multiplier in force, so the feature presentation is driven by `feature.ladder` and W2's
*timing constants* (`bonus_word_beat_ms`, `bonus_gap_ms`, `bonus_card_ms`). Nothing else from W2
is bypassed: motion, stop order and anticipation are the module's.

The grid on the glass is the grid that paid: W2's `Plan.stops` is the centre row, W7's
`window(reel, top)` starts at the top row, so `loop.gridForStops` maps stop-1 → top. A 500-case
test compares W2's rest frame cell-by-cell with the evaluated grid.

## 8. Test count: 89, all passing

30 vendored (layout 17 + motion 13) · 28 W7 (strips 5, paytable 3, evaluator 5, feature 4,
wallet 7, rng 2, proof 2) · 31 W8 (loop 18, input 8, render 2, honesty gates 2, root block 1).

`kig test src/all_tests.zig -lcairo -lc -O fast` → `All 89 tests passed.` (`test.log`).

## 9. UNIMPLEMENTED — stated at start-up and here, not faked

```
sound            - no sound pack. Every event is silent (PACKS 4); MUTE records the choice.
pointer / touch  - input is the scripted queue or stdin verbs, not a pointer.
card pack        - symbols are tier-coloured letter blocks (PACKS 1 fallback).
pack loading     - no manifest.json / cardpack / soundpack loader in this binary.
window surface   - cairo image surface written to PNG; no WAYLAND surface.
persistence      - a session is one process; MUTE is sticky within it only.
```

Also absent by law, not by omission: cash out, buy, top-up, auto-spin, gamble, manual stop,
and any in-game reset (the daily reset is the operator's, W4's, outside this interface).

## 10. Files

```
build.zig              main.zig   loop.zig   input.zig   render.zig
src/vendor/{layout,reel_motion,cairo}.zig      (byte-identical)
src/w7/{strips,paytable,evaluator,feature,wallet,rng,proof}.zig  (byte-identical)
src/all_tests.zig      session-input.txt   verb-probe.txt   run.sh
shots/frame-{idle,spin,win,feature,broke,info}.png   (1920x1080)
test.log  shots.log  session.log  verb-probe.log
```

## 2026-12-13 — the proof RUNS again, and the glass was reconciled

The sweep renamed the sources and the proof script was never re-run, so three things had rotted behind it:
the cairo slice was behind its own copy, build.zig had no `c`/`dm`/`pill_skin` modules for the cabinet, and
`run.sh` compared `.zig` names that no longer existed. All three are fixed (see the commit message); what
matters here is the output.

`./run.sh` now exits 0 end to end:

    144 tests            all pass (was 134/144)
    six frames           1920x1080 each, rendered by the running binary
    200-spin session     ledger 100202 + 3000 = 100000 + 3202 -> BALANCED, 0 illegal presses
    illegal-press probe  3 wrong-state verbs, 0 state changes

Three design faults surfaced once the tests could run, all corrected toward the rulings of record:

* THE VERBS STAY FIVE. `seat_left`/`seat_right` (the CFC bar walk) had been folded into `input.Verb`,
  making seven and killing the guard that keeps reset/buy/cash-out/top-up/auto-spin out of the machine.
  They are now `input.SeatWalk`, a CHROME event: it moves the highlight and can reach no money.
* THE CARDS RUN THE SAFE BAND. `window_h` was a hand-typed 700 against a law that says 800
  (safe_bottom - grid_top). The window is now derived: 824 = 800 + 2 x (bezel 6 + pad 6), grid 1180x800,
  cells 236x266. The frame's foot lands on 1068, the cards end on the safe line 1056.
* THE SPIN IS A PROTRACTOR, NOT A DISC. It was drawn 297 x 297, hanging 109 px BELOW the bar and off the
  glass. It is one pill LONG across and the bar's height tall: 297 x 80.

The harness fixtures that assumed the retired eight-stop bet ladder were re-cut to the X ladder (a BET UP
step is 5 credits, so the refusal case is credits 22 against 20 -> 25), and the badge test now asserts the
docking ruling it was written about (the badge reaches into the top-right card, no further than one row).

Still declared unimplemented, in the binary's own words: `window surface - cairo image surface written to
PNG; no WAYLAND surface`. That is the next cut, and it is the only thing standing between this and the glass.
