#!/bin/sh
# W8-app proof, one command: vendor identity, tests, seven frames, 200-spin session.
set -eu
cd "$(dirname "$0")"

ZIG="${ZIG:-~/dev/aig/kig-out/bin/kig}"
W5=../W5-engine
W2=../W2-reels
W7=../W7-evaluator/src

echo "== 1. the proved modules: w7 BYTE-IDENTICAL, the two engine copies PINNED =="
# 2026-12-13: layout.kig and reel_motion.kig are AHEAD of their workshops (W5 has the eight-stop ladder,
# W2 an older motion table). The design of record is the one the app ships — the X ladder 1..50 and the
# floating bar of CONTROLS-BAR.md — so the copies are canonical here and pinned by sha. W5/W2 are archives
# until their own re-cut; a cmp that fails every run proves nothing, and a cmp quietly dropped proves less.
# RE-CUT 2026-12-13: layout moved when the reel window was made to span the safe band (window_h 700 ->
# 824, cells 266) and the SPIN became a protractor pill instead of a 297 disc. The pin moved because the
# design moved, and it is cut from the bytes on disk, not from the comment above them.
# RE-CUT 2026-12-15: the CFC's three stops moved from the pill seats (1,2,3) to the TEXT seats (0,2,4)
# — Barticus: "the focused pill should only land on the pills possitions of -> 1,3 & 5 -> as 2 & 4 are
# now balls ... we want the 'focused pills to go on the actual text &/or numbers' & skip the balls".
# RE-CUT 2026-12-14: jp_row2_y 132 -> 152. The pool names must sit a FULL LINE clear of their
# numerals (Barticus) and MINI/MAXI ride above their pills in the gap this buys. Row 2 now ends at
# 232, two pixels clear of the reel window at 234.
for f in strips paytable evaluator feature wallet rng proof; do
    cmp "src/w7/$f.kig" "$W7/$f.kig" || { echo "FAIL: w7/$f drifted" >&2; exit 1; }
done
echo "  w7 x7  byte-identical to ../W7-evaluator/src"
# RE-CUT 2026-12-19 (stale pin, found by the L1 scene pass): the 2026-12-18 "pots: parked at home"
# commit set `pot_show_looping = false` in layout.kig and did NOT re-cut this pin, so the gate below
# had been red since then — a proof command that fails at step 1 proves nothing downstream. Cut from
# the bytes on disk.
LAYOUT_SHA=fad9ee86725abe46eb407dd051851abef76ebf79125876c7516a113ea2bae27f
MOTION_SHA=5bf7b582c53ed01f39bd7fb1ed3eee4bcb573afaed462107578e859c5ab9c2f7
# RE-CUT 2026-12-16 (second time, same evening): THE AIR MOVED — jp_row2_y 132->120, bar_y 976->960,
# machine_gap 40->24, frame_y 16->8, frame_h 1068->1048. The reel window never moved (960-24-720=216,
# cells still 232 whole); the bar gave up 16 to the gap so the frame's foot could come onto the glass.
# RE-CUT 2026-12-16: the CORNER LAW moved the design (window_radius 18 -> 0 — the machine is square and
# the skin owns the corner), so layout.kig's bytes moved by one constant and this pin is cut from the
# bytes on disk, not from the comment above it.
s1=$(sha256sum src/vendor/layout.kig | cut -d' ' -f1)
s2=$(sha256sum src/vendor/reel_motion.kig | cut -d' ' -f1)
[ "$s1" = "$LAYOUT_SHA" ] || { echo "FAIL: layout.kig $s1 != pin" >&2; exit 1; }
[ "$s2" = "$MOTION_SHA" ] || { echo "FAIL: reel_motion.kig $s2 != pin" >&2; exit 1; }
echo "  layout.kig      $s1 (pin)"
echo "  reel_motion.kig $s2 (pin)"

# THE MARK: one master, one pin, three copies (docs/law/mark.md §3). The emblem is @embedFile'd, so a
# silent drift here would put a DIFFERENT logo inside the game's balls than the one the compositor and
# the browser draw. Compare the bytes THIS tree embeds against KidulWM's copy and the pin in kcontrols.
echo "== 1b. the house mark: one master, one pin, three copies =="
# repinned 2026-12-19: keyhole enlarged 35% and centred (kcontrols.mark_pin carries the same number)
# RE-CUT 2026-12-23: 34bca06 ("the new kite — keyhole, point up — bytes and pin only") moved the BYTES
# and left BOTH pins on the pre-kite sha, so this gate had been red since that commit — a proof command
# that fails at step 1b proves nothing downstream. Cut from the bytes on disk; the three copies agree
# (kidulgames 06930b55 = KidulWM 06930b55).
MARK_PIN=1b03bff882dd3a8cf46b836460348ecc179a7337fab91206344ab3ae9c71eeb6
m1=$(sha256sum src/assets/kidul/emblem.png | cut -d' ' -f1)
[ "$m1" = "$MARK_PIN" ] || { echo "FAIL: emblem.png $m1 != pin $MARK_PIN" >&2; exit 1; }
if [ -f ../../../KidulWM/src/ui/assets/kidul/emblem.png ]; then
    m2=$(sha256sum ../../../KidulWM/src/ui/assets/kidul/emblem.png | cut -d' ' -f1)
    [ "$m1" = "$m2" ] || { echo "FAIL: the game's mark != KidulWM's mark" >&2; exit 1; }
    echo "  emblem.png      $m1 (three copies agree)"
else
    echo "  emblem.png      $m1 (pin only: KidulWM tree not beside this one)"
fi

echo "== 2. tests (layout 30 + motion 13 + W7 maths/wallet + W8 loop/input/render) =="
# THE TESTS MUST BE ABLE TO FAIL (2026-12-14): `zig test ... | tail -3 | tee test.log` returned TEE's
# status, so a suite that did not even compile exited 0 and the proof passed. Capture, then check.
# 2026-12-19: a bare `kig test src/all_tests.kig` no longer compiles — c / dm / pill_skin / kwidgets
# are MODULES wired in build.zig, so `@import("c")` has nothing to resolve against outside that graph
# and the suite dies at src/render.kig:14 with "no module named 'c'". The suite runs through the
# build's own test step instead, and its output is captured by the build (empty log on a cache hit),
# so the assertion is the summary line, not tail.
if ! "$ZIG" build test --summary all > test.log 2>&1; then
    tail -20 test.log >&2; echo "FAIL: tests did not pass" >&2; exit 1
fi
grep -q 'test success' test.log || { tail -20 test.log >&2; echo "FAIL: no 'test success' in the build summary" >&2; exit 1; }
tail -3 test.log

echo "== 2b. one table, two readers: the paylines the glass draws == the paylines the maths pays =="
# CARDS-AND-LINKS §3 R2. The probe's LINES table and src/paylines.kig must be the same fifteen, or the
# overlay is drawing a game the maths does not pay. Fail-closed: a missing file is a red, never a skip.
python3 ../../tools/lines-crosscheck.py || { echo "FAIL: the drawn lines are not the paid lines" >&2; exit 1; }

echo "== 3. build =="
"$ZIG" build

echo "== 4. the proof frames (incl. the five-line overlay), rendered by running the binary =="
W13_NO_SFX=1 ./kig-out/bin/kpoke --shots=shots | tee shots.log | grep -E "png|seed|refused|INFO"

echo "== 5. 200-spin scripted session (CONTROLS.md verbs, stdin) =="
W13_NO_SFX=1 # SOUND IS SILENCED FOR THE SCRIPTED PROOFS (2026-12-19). Resolving assets/sfx on the host exposed a
# real defect in the audio hand: every clip is a fire-and-forget `pw-play` child and a 200-spin session
# fires hundreds inside a second, so the children outrun their own teardown and PipeWire answers
# "error alloc buffers: Too many open files". The proofs below measure the MATHS and the LEDGER, neither of
# which a clip can change, so the session runs with W13_NO_SFX=1 and the audio path is exercised only when a
# human watches the glass. The cap belongs in sfx.kig (one player, or a queue), not in the harness.
./kig-out/bin/kpoke --credits 100000 < session-input.txt | tee session.log | sed -n '/=== SESSION ===/,$p'

echo "== 5b. illegal-press probe: every wrong-state verb is a no-op =="
W13_NO_SFX=1 ./kig-out/bin/kpoke --credits 1240 < verb-probe.txt | tee verb-probe.log | grep -E "fast-forward|VERBS|assertions|ledger"

echo "== 6. observed PNG dimensions =="
python3 - <<'PY'
from PIL import Image
import glob
for f in sorted(glob.glob("shots/*.png")):
    print(f"{f}: {Image.open(f).size[0]}x{Image.open(f).size[1]}")
PY

echo "== 7. the glass: the cabinet on a Wayland surface =="
WL="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/wayland-1"
if [ -S "$WL" ]; then
  export WAYLAND_DISPLAY="${WAYLAND_DISPLAY:-wayland-1}"
  # stdout and stderr go to SEPARATE files on purpose: merging them (2>&1) puts two buffered
  # writers on one offset and the second flush lands on top of the first — the summary vanished
  # and the step looked green with a log that had no proof in it.
  if W13_NO_SFX=1 timeout 30 ./kig-out/bin/kpoke --window --frames 30 --credits 1240 --png shots/glass.png > shots/glass.log 2> shots/glass.err; then
    if grep -q 'glass: closed after 30 frames' shots/glass.err; then
      grep 'glass: closed after' shots/glass.err | sed 's/^/  /'
      # the artefact is the buffer the compositor was handed, not a screenshot of a desktop
      printf '  shots/glass.png: '; identify -format '%wx%h\n' shots/glass.png 2>/dev/null || head -c 8 shots/glass.png | od -An -tx1 | tr -d ' '
    else
      echo "  FAIL: the window opened but the frame count never completed"
      tail -3 shots/glass.err | sed 's/^/  | /'
      exit 1
    fi
  else
    echo "  FAIL: the presenter did not put a frame on the glass (see shots/glass.err)"
    tail -3 shots/glass.err | sed 's/^/  | /'
    exit 1
  fi
else
  # FAIL-CLOSED. A skipped proof that reports green is a claim nobody checked.
  echo "  FAIL: no compositor socket at $WL - the glass was NOT proven on this run"
  exit 1
fi
