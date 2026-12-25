# THE DAY'S PLAN — timed play, the allowance, and the locked rate

  LOCKED 2026-12-09 by Barticus. Cited by W19. Bounded by CORRECT-WEIGHT.md (an unproven result pays
  nothing), MONEY-LINE.md §4 (no cash-out in v0), STAKE.md (integer money, exact products) and
  GAMING-RULES-AU.md (see §8 — this is the most regulated feature in the machine).

## 0. HIS BRIEF

  "no, the reason is the speed was silky smooth so in no way alter the spin speed ... what if we have
  a 'Timed' button, where the wheel can spin every 1 min or 30 sec, 5 min & run in the background — SO
  Granny can set her $1 to last over the time she watches the news & comes back to it, she may be a
  winner, or a loser but we don't tell her that one! ... so that 5th pill becomes 'settings' ... it
  could have a 'if winnings over X amount' a banner goes across the bottom of the TV ... BUT only if
  Granny requests it ... maybe she spends $10 per day & we can auto calc that with a variable token
  exchange rate clause & we adapt to that dynamically BUT as it will be 'X tokens per day' that will
  NOT need to vary, just a straight 'X coins per X minutes & then whatever the bet multiple is'
  divided into the overall rate to give Granny '159 pushes per day' ... & on the $5Kcoins = 1$AUD that
  was just an example of the variability of crypto currencies ... a mixture of speed/frequency &
  autoplay & max allowance BUT it looks like a fun 'play for the day' setting ... once you nail the 7
  or so variables & how each one effects the other, it's a lock & load every time, every game, if
  always priced in Kcoins ... & the exchange is made then the calculation is locked in for the period
  regardless of the exchange rate ... as the Kcoin is the result & the winnings calculated in Kcoins &
  ONLY when a $->K or a K->$ transaction is made does it go from a guesstimate until the complete
  exchange is proven cryptographically ... & then it is 'filed' — correct weight. thoughts, doable in
  the background without being resource hungry?"

## 1. FIRST: THE SPIN SPEED IS NOT A VARIABLE AND NEVER WILL BE

  His word: "the speed was silky smooth so in no way alter the spin speed". Recorded as a hard
  constant, not a preference: the reveal's timeline is machinery (THE-SET §3, W16), it is measured to
  the pixel and the millisecond, and NOTHING — not a pill, not a setting, not a power mode, not the
  shell — may stretch or compress it. Any future "speed" idea is refused at the door with this
  paragraph as the answer.

  So SPEED is withdrawn as the fifth pill and SETTINGS takes the seat, carrying ONE object: today's
  plan. Which keeps the older principle alive in amended form — the machine has one settings surface
  and it is not a drawer of switches, it is the day the player is buying.

## 2. THE OBJECT: A PLAN, NOT A SWITCH

  A person does not "turn on autoplay". A person decides: I will spend ten dollars today, and I would
  like it to last the afternoon. That is a PLAN, and it has exactly six nouns:

    1. PRICE per rung          (the existing variable, STAKE.md §3)
    2. RUNGS per spin          (the existing variable)
    3. STAKE per spin          = 1 × 2, exact, integer (STAKE.md §4)
    4. ALLOWANCE               Kcoins for the day — the player's number, converted once, at §4
    5. INTERVAL                how often: 30 s · 1 min · 5 min · 15 min · 1 hour · once a day
    6. NOTICE                  off, or "tell me when the day's net passes X" (§7)

  PLUS ONE INPUT THAT IS NOT A VARIABLE OF THE GAME: the RATE (§4). The game never reads it, never
  stores it as a rate, and never converts anything itself. That separation is the whole safety of this
  feature and it is checkable with a grep.

## 3. THE ARITHMETIC — two caps, and the smaller wins

    pushes = min( floor(ALLOWANCE / STAKE) , floor(DAY / INTERVAL) )

  Both are integer divisions. The BUDGET cap says you cannot spend more than you planned. The CLOCK cap
  says you cannot fire more often than you asked. Whichever is smaller is the day, and the machine says
  which one it was:

    "159 pushes today" — budget-capped: the money runs out before the day does.
    "96 pushes today" — clock-capped: at 15-minute spacing there are only 96 slots in a day.

  THE REMAINDER IS NOT SPENT. ALLOWANCE mod STAKE stays in the wallet, unspent, and the plan says so
  ("10,000 Kcoins planned, 9,995 spent, 5 unspent"). What is NOT allowed is the other resolution:
  silently stretching the last push, or reducing the stake to make the numbers fit. The stake is never
  changed by arithmetic the player did not dial (STAKE.md §6).

  AND THE CONSEQUENCE IS SHOWN BEFORE THE LOCK. Change the price or the rungs while a plan is being
  built and the push count re-computes in the same frame — "159" becomes "32" as you turn the dial.
  That is the fun part and the honest part at once: the dial is a day, and the day is visibly finite.

## 4. THE RATE — QUOTED ONCE, LOCKED, AND NEVER READ BY THE GAME

  The exchange is an INPUT, taken once when the plan is locked:

    a QUOTE: an integer number of Kcoins per AUD, with a timestamp and a source, signed.

  Then: ALLOWANCE = floor( dollars × quote_kcoins_per_aud ), integer, exact.

  AND THEN THE RATE IS OUT OF THE PICTURE FOR THE PERIOD. Every spin, every award, every pool
  contribution is computed in Kcoins — the Kcoin is the RESULT, not a representation of dollars. The
  plan's slip carries the quote it locked, so a day's play can always be re-derived exactly as it was
  priced. A plan does not re-price mid-day, ever, no matter what the rate does: a moving rate under a
  fixed stake is a machine that quietly changes what you agreed to.

  THE GAME BINARY NEVER CALLS A QUOTE. No network, no FX endpoint, no rate table in the game. The
  wallet and the shell hold the quote; the game holds Kcoins. CI greps the game for any quote or
  network call and fails on a hit — the same fence style as the cash-out grep.

  AND CONVERSION BACK IS A CLAIM, NOT A CALCULATION (his "correct weight", applied to currency): a
  K->$ request is GUESSTIMATE until the exchange is proven, PROVEN when the counterparty's signature
  verifies, and FILED when it is booked. It wears the same three states as a win — SHOWN · PENDING ·
  CLEARED (CORRECT-WEIGHT §2) — because a rate is a promise too, and a promise that is not proven is
  pending, whatever it is called.

## 5. BACKGROUND PLAY — what it costs, honestly

  HE ASKED: "doable in the background without being resource hungry?" YES, AND IT IS MUCH CHEAPER THAN
  PLAYING FOR REAL, because the expensive part of this machine is the SHOW and the show does not
  happen:

    WHAT A FOREGROUND SPIN COSTS: 90 frames of reel animation, five settle animations to the pixel,
    a per-tier sound ladder, a count-up, a jingle. That is the machine's whole cost, and it is all
    rendering.
    WHAT A BACKGROUND SPIN COSTS: a weighted pull over five reels, one ways evaluation, one award
    computed as an integer product, one slip build and hash, one signature, one durable wallet write.
    The evaluator that does the maths is the same one that enumerated 3.2 million slips in seconds
    (W5/W7), so ONE slip is microseconds. The dominant costs are the fsync and, if the pools are
    authoritative, one round trip.

    DUTY CYCLE: 1 per minute is 1,440 a day; 1 per 30 seconds is 2,880. Against a device that is
    decoding video at that moment, either is noise.
    SCHEDULER: ONE timer, armed once, re-armed on fire. Not a polling loop, not a sleep thread, not a
    tick. There is nothing to poll: the plan knows its next instant.
    NO DRAW, NO SOUND, NO GPU. The machine in the background must make NO SOUND AT ALL (SOUNDS §7:
    ksound plays one thing at a time and Granny is watching the news — a background spin that clicks
    is a slot machine in the lounge). And it draws no frames, so there is no CFC, no peek, no bar.
    STORAGE: about 200 bytes a slip — 288 KB for a full day at one a minute. A day's slips fold into
    ONE MERKLE ROOT, so a year of play is 365 roots to keep and any individual slip still proves
    itself against its root. Proof stays cheap only if somebody thought about it in advance, so §9
    requires it in the first build rather than in a retrofit.

  THE THREE THINGS THAT WOULD MAKE IT HUNGRY, AND THEM BEING REFUSED:

    A QUEUED CATCH-UP. If the device sleeps and wakes, missed intervals are FORFEIT, never queued.
    Firing nine spins at once to "catch up" is spending money while nobody was watching, which is the
    exact harm this feature must not create. The counter is PUSHES REMAINING, not pushes owed.
    A REVEAL IN THE BACKGROUND. No animation, no sound, no pending presentation. The result exists,
    is signed, is in the history, and is NEVER performed later.
    A RATE POLL. Nothing polls an exchange rate. One quote, once, at lock.

## 6. WHAT HAPPENS TO THE RESULTS — no show, but full proof

  A background win is a real win and it is fully provable, so it obeys CORRECT-WEIGHT completely:

    THE SLIP IS BUILT EXACTLY AS FOREGROUND: spin index, stake factors, result, award, the quote it
    locked, and the commit-reveal chain continuing across the whole day.
    THE COUNT-UP NEVER RUNS. There is nothing to count up; the history is the presentation.
    IF THE AUTHORITY IS UNREACHABLE, THE PLAN STOPS TAKING STAKES (CORRECT-WEIGHT §7 — no pool-bearing
    stake while the authority is unreachable). It says so on the glass and in the plan's own state, and
    it resumes when the link is proven again, from the next slot — not with a catch-up burst.
    AND A WIN THAT WAS NEVER WATCHED IS STILL A WIN: it is in the history, replayable at n = 1, and
    the day's net includes it. "Correct weight" does not care whether anybody was in the room.

## 7. THE NOTICE — only if asked, and it never lies by omission

  He asked for it and immediately fenced it: "only if Granny requests it". So:

    OFF BY DEFAULT. Not a single notice is ever shown to a person who did not ask for one.
    THE THRESHOLD IS ON THE NET, NOT ON A WIN. "Winnings over X" as a trigger is how a machine
    congratulates somebody on a day they lost. If a notice fires, it states the day's NET and the
    number of pushes — the machine does not select the flattering number.
    NO SOUND, NEVER MODAL, ONCE A DAY, and it may not move the film it interrupts: a slim strip at the
    bottom of the screen, in the shell's own ink, that appears and leaves.
    AND IT NAMES THE MACHINE, NOT A TEMPTATION: "Kidul Pokies — today's play finished. 159 pushes,
    net 2,400 Kcoins." Not "you may have minted some Kcoins", because "may have" plus "minted" is a
    promise wearing a hedge, and this machine does not make promises it has not proven.

## 8. THE LAW BEHIND THE LAW — stated plainly, because this is the dangerous one

  OF EVERY FEATURE IN THIS MACHINE, TIMED BACKGROUND PLAY IS THE MOST REGULATED AND THE MOST ABUSED.
  It exists in the wild as the thing that keeps a person's money moving while they are not looking.
  The industry's version is autoplay on speed; ours is a plan the player sets, in units the player
  chose, with a count the player can see, that stops when the money stops, and that says nothing unless
  asked.

  SO THE FENCES ARE NOT OPTIONAL:
    a) IT IS PRE-COMMITMENT FIRST, AUTOPLAY SECOND. The product is "ten dollars, and here is what that
       buys" — a limit that a person sets while calm, and the machine's job is to hold them to it, not
       to tempt them past it.
    b) IT IS OFF BY DEFAULT, AND IT DOES NOT SURVIVE A LICENCE IT CANNOT SATISFY. In a licensed
       jurisdiction where timed play is restricted or prohibited — and in Australia several are — this
       feature is DISABLED BY PACK, not hidden, and the pack must say which jurisdictions it may run
       in. GAMING-RULES-AU.md is the reference; a licence's terms win over this law.
    c) NO CHASE, NO TOP-UP, NO EXTEND. When the day's pushes are spent the plan is over. The machine
       does not offer "one more", does not raise the allowance, does not remind the player that they
       could. That is the entire difference between a plan and a trap.
    d) THE ALLOWANCE IS THE WALLET'S, NOT THE GAME'S. The game consumes an allowance it is given; it
       cannot mint, raise or reset one. Per-game limits are how a limit gets dodged by changing games.

## 9. WHAT THIS REQUIRES OF THE BUILD

    a) one timer, armed and re-armed, no polling, measurable at idle (zero wakes between fires);
    b) a background spin path that never invokes the renderer and never calls ksound — asserted by
       construction (no reference to those modules in the background path) and by running a plan with
       the audio and frame counters watched;
    c) the day's slips fold into one Merkle root, and any slip proves against it;
    d) missed intervals forfeit, never queue — asserted by suspending the process mid-day and
       comparing the push count before and after;
    e) the plan shows its own consequence before lock (159 → 32 as the stake changes), in the same
       frame;
    f) the remaining balance and the unspent remainder are both shown, so the day ends with the same
       Kcoins it did not spend.

## 10. ACCEPTANCE

    a) pushes == min(floor(A/S), floor(DAY/INTERVAL)), exhaustive over the ladders, in CI;
    b) remainder unspent and shown; stake never silently changed by the arithmetic (§3);
    c) the quote is locked in the slip and never re-read: a day's play re-derives exactly (§4);
    d) the game binary contains no quote or network call (§4), by grep in CI;
    e) a background plan runs a full hour with ZERO audio events and ZERO rendered frames (§5), and
       the process's idle time between fires is measurable as idle — not a poll;
    f) suspend mid-day: no catch-up burst, pushes forfeit, balance agrees (§5, §9d);
    g) a notice never fires unless requested, states the NET, and appears at most once a day (§7);
    h) a pack that prohibits timed play cannot be used to start one, and the refusal says why (§8b).
