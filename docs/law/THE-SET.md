# THE SET — how many cards, what each one sounds like, and how it lands

  LOCKED 2026-12-09 by Barticus. Edition 1 is the ocean/goddess pack. Cited by W16 and W17.

## 0. HIS BRIEF, VERBATIM

  "every logo/card bounces a little when it locks into center from left to right & every logo/card
  has its own sound slightly different & heavier deeper richer sound for the bonus cards, like the
  veni vidi vici of the egypt style ones >>> we just need to Kidul'ify the sounds to ocean type
  sounds & images using goddesses as the bonus cards on the first edition >>> & we can do all types
  later, fruit is a known theme for a lot of them ... so we just need to work out how many cards in
  total do they use, as there seems to be some without many numbers showing, so there maybe more than
  the average pack of 52 cards with the extra ones being the bonus cards >>> so specific noises maybe
  per card type, so numbers have 1 sound & as the importance of the card increases the sound gets
  richer ... with Ratu Kidul as the jackpot with the richest sounds >>>> & the reactions get bigger
  with each increment as they get more important >>> & i thought of a great use of the side peeks
  >>> they display the values of each of the cards & what Granny gets if she gets 3, 4 or 5 across
  the center & another thing was to advertise the live updated jackpot total for when things get real
  >>> & it goes global, the pool can also go global, so anyone anywhere could win the jackpot on the
  next spin when we have a secure live egame setup >>>> but that GRAND MAXI MINI total for the
  jackpots can be advertised in real time on a peek >>> all with fades & appropriate timing."

## 1. HOW MANY CARDS — three counts, and only one of them is a deck

  THE QUESTION IS RIGHT AND THE PREMISE IS WRONG, so it gets three answers:

    THE DECK          52 + 2 jokers + back = 55 objects. It is an art object (HOUSE-DECK.md §2) and
                      the feature deals from it. It is NOT what the reels show.
    THE SYMBOL SET    what the reels draw and what pays. OURS IS 16 KINDS:
                        10 creatures, three tiers  S1-S4 low, S5-S7 mid, S8-S10 high   (MATH-1)
                        X1 Anglerfish              scatter
                        WILD                       already in MATHS.md
                        F2 F3 F4 F5                the four multiplier cards         (PACKS.md)
    THE STRIP         instances, not kinds. Each kind appears many times per reel; that is what
                      makes odds. Nobody counts these as "cards".

  THE REFERENCE, COUNTED RATHER THAN RECALLED. Fifteen cells cut out of BLACK EGYPT and named one
  by one: **14 distinct kinds**, the A appearing twice. Breakdown:

    4 numerals   J, Q, K, A — AND NO 2 TO 10.
    5 coins      water, cobra, Eye of Horus, ankh, spiral
    2 objects    ankh emblem, 777
    3 features   SCATTER, BONUS, WILD

  SO THE ANSWER TO "there seem to be some without many numbers showing": a machine strips the deck to
  its top four numerals. There is no 2 of hearts on a pokie and there never was. Fourteen kinds is
  not "more than 52" — it is far fewer — but it is MORE KINDS THAN A DECK HAS HIGH VALUES, and the
  extra ones are exactly what he said: the feature and bonus cards. Our 16 is the same idea, one
  larger, because our feature cards are four multipliers rather than one BONUS.

  AND THE REFERENCE'S FIVE COINS ARE THE ONE THING WE REFUSE IN THE SET. Five kinds whose difference
  is the embossing on a coin is four kinds nobody can tell apart at 96 px — the exact trap
  CARDS-AND-LINKS.md §5 names. Our ten are silhouette-first (SYMBOLS.md). A coin family comes back
  only if each coin is a different SHAPE, never a different stamp.

## 2. THE TIER LADDER — importance is a number, not a feeling

  Importance drives BOTH the sound and the reaction, so it is defined once, in one column, and read
  by the renderer and the sounder alike. Rising order:

    T0  low       S1 Scallop, S2 Starfish, S3 Sand dollar, S4 Coral
    T1  mid       S5 Crab, S6 Jellyfish, S7 Nautilus
    T2  high      S8 Seahorse, S9 Turtle, S10 Manta
    T3  feature   X1 Anglerfish (scatter), WILD
    T4  bonus     F2..F5 — the four multiplier cards. EDITION 1 DRAWS THESE AS GODDESSES.
    T5  jackpot   RATU KIDUL. The top of the ladder, the richest sound, the biggest reaction.

  Nothing else may claim a tier. A pack re-skins a tier; it never inserts one, because a new tier is
  new maths (PACKS.md §6, KIDULIZED.md §10).

## 3. THE SETTLE — every card bounces, left to right

  The reels stop left to right, one COLUMN at a time, and every card in a locking column settles as
  that column locks. One settle per card, five landings per spin, in that order.

    stagger      80 ms between columns; column 5 locks at 4 x 80 = 320 ms
    settle       160 ms from lock to rest
    total        480 ms from first lock to last rest, and no card moves after that
    shape        lock at -A (above its rest line), overshoot to +0.55A, rest at 0
                 ease: cubic out on the drop, cubic in-out on the overshoot. Two keys, not three.
    amplitude A  by tier, as % of cell height:   T0 0.8   T1 1.2   T2 1.8   T3 2.4   T4 3.2   T5 4.5
                 at 1920 with a 233 px cell:      1.9     2.8     4.2     5.6     7.5     10.5 px

  THE REACTIONS SCALE WITH THE TIER, IN THIS ORDER, ALWAYS: amplitude up, settle time up (T0 160 ms
  → T5 320 ms), and the sound richer. A T5 that bounces less than a T2 is a bug, not a taste.

  AND THE VERDICT IS NOT WAITING ON ANY OF THIS. The spin is settled in the evaluator before the
  first reel moves (CARDS-AND-LINKS §3 R1). The settle and the sound RENDER the verdict; they never
  delay it and they never disagree with it. A card that bounces and a link that lights are the same
  fact told twice.

## 4. THE SOUND LADDER — one tick for the numbers, bronze and sea above them

  ksound is the sole loudness governor (OWNERSHIP LAW): the game sends an EVENT, never a level, never
  a master gain. Loudness, ducking and the ceiling are ksound's business.

  ONE SOUND PER LANDING, pitch and timbre by TIER, not per card face — except where a card is the
  whole feature, which is T4 and T5. "Richer" is measurable, so it is written as parameters:

    tier  f0 Hz   partials   decay    wet    layers
    T0    1200    1         55 ms    0.00   wooden tick (the numerals' ONE sound)
    T1     700    3         90 ms    0.10   tick + small bronze body
    T2     420    5        140 ms    0.20   tick + bronze body + a short surf wash
    T3     300    6        300 ms    0.28   bronze + water crash + a rising shimmer
    T4     180    8        600 ms    0.35   gong swell + surf bed + the feature chord
    T5      90   10       1200 ms    0.50   GONG AGENG + full sea + the jingle

  The rule that makes it a ladder and not a pile: FUNDAMENTAL FALLS, PARTIAL COUNT RISES, DECAY
  LENGTHENS, WET RISES, IN THAT TIER ORDER. Lowest and longest and wettest is the jackpot. Nothing
  sounds "richer" by being louder — ksound would flatten that anyway.

  THE "VENI VIDI VECI" OF IT. That chant was a feature ANNOUNCEMENT: three words, once, mid-spin. Our
  equivalent is not a voice — it is the gong: a single struck bronze with the surf under it, on the
  T4/T5 landing, once per spin, never repeated, never looped. It must be obvious at arm's length with
  the room noisy, and it must not be a jingle (a jingle sells; this announces).

  THE STAGGER IS AUDIBLE TOO. Five landings in 480 ms are five events, not a chord: each starts on
  its own lock, and ksound must not sum them into a louder hit than the loudest single card. One
  landing sounds like one card. Five sounds like five cards landing left to right.

  NO LOOPS. No bed music in the base game, no idle ambience, no continuous sea. The machine is silent
  when it waits — the same law as the still frame (CARDS-AND-LINKS §5.5). Sound returns when a card
  lands, a link lights, a win pays, or a peek needs attention.

## 5. EDITION 1 — GODDESSES AS THE BONUS CARDS

  The four F-cards are re-skinned, not re-mathed. Same multipliers, same certificate, new faces:

    F2 2x   DEWI SRI        rice, growth, the green of the padi — the low bonus
    F3 3x   DEWI DANU       the lake, the crater water, the mountain that holds it
    F4 4x   NAWANG WULAN    the heavenly nymph, the moon that lights the sea
    F5 5x   NYI BLORONG     Ratu Kidul's daughter, the serpent and the gold of the shore
    T5      RATU KIDUL      the Queen of the Southern Sea — the jackpot, regal, green and gold

  THE GATES THAT APPLY TO EVERY ONE OF THEM, AND ARE NOT NEGOTIABLE:
    KIDULIZED §6 — the sacred is honoured, never cartooned. Creatures may be Kidulized; goddesses
      may not. Anime CRAFT, yes; mascot framing, never.
    HOUSE-DECK §3 corrections — no sexualisation, no comic framing, no "sea witch" tropes; full
      regalia; and ASK A JAVANESE ILLUSTRATOR FIRST, then credit them in provenance/.
    EIGHT-YEAR-OLD.md — the parent-at-the-lounge-TV test, on the render, not on the prompt.

  FRUIT LATER IS THE PROOF THE ARCHITECTURE IS RIGHT: a pack changes the faces and the sound sample
  set, never a strip, a weight, a paytable or a trigger. Fruit = a new pack against MATH-1. If a pack
  ever needs a maths change, it is a MATHS VARIANT with its own certificate and its own name.

  RATU KIDUL, HOW SHE IS DRAWN FOR NOW (his ruling, 2026-12-09): "keep it exactly as tradition has
  it for now" — she is depicted as the tradition depicts her, with no house reinterpretation, until
  he supplies the reference himself ("when local, I'll show you the real Ratu Kidul"). So the art
  gate is not our taste: it is fidelity to tradition plus the Javanese illustrator's reading of it,
  and a house re-imagining is not permitted until that reference exists.

## 6. THE JACKPOT NEEDS ITS OWN VARIANT, AND THE POOLS NEED THEIR OWN FUNDING

  Ratu Kidul as the jackpot is not a skin and not a sound. It is MATHS VARIANT 3, "THE QUEEN'S POOL",
  and it does not ship on art. Its certificate must prove:

    1. THE FUNDING IS REAL. Every stake contributes a stated fraction; the pools are paid FROM THAT
       CONTRIBUTION and never from the base game. So base RTP is unchanged to the digit, and the
       pool cannot be a hidden second paytable.
    2. THE POOLS CANNOT BE PAYED TWICE. One award per pool per event; the balance is escrowed; a
       pool at zero reseeds to its floor and the reseed is part of the certificate.
    3. THE ODDS ARE PRINTED. Each pool shows what wins it, and the info screen shows the odds
       (GAMING-RULES-AU §8 — no number on the glass without its attainability and its odds).
    4. THE TOP PRIZE IS ONE PAID SPIN. A jackpot won inside a free-game sequence is still one paid
       spin, and the glass says so.

  NAMES: his three, exactly — MINI, MAXI, GRAND, ascending. No fourth pool. A provisional split of a
  2.0% contribution (MINI 0.6 / MAXI 0.6 / GRAND 0.8) is a starting point for VARIANT 3 to prove or
  reject; it is not law until the enumeration agrees.

  THE GLOBAL POOL — WHAT IT IS AND IS NOT. A pool shared across every KWEB machine is a SCOREBOARD
  while KCoin is worth nothing, and "anyone anywhere could win it on the next spin" is true and
  lawful in that world. With real value it becomes a cross-jurisdiction pooled progressive: that is
  the single most heavily regulated object in the industry, it needs a licensed operator in each
  jurisdiction, regulator approval of the pool agreement, AML/CTF coverage, and the digital-currency
  ban applies online (GAMING-RULES-AU §5). So: the code may be built pool-ready, the CLAIM may not
  be made, and no rendered string may imply cash. That line lives in the info screen, in plain
  words, not in a footnote.

## 7. THE PEEKS — the table, and the pools

  TWO PEEKS, both CFC'd, both fading on the house ramp (220 ms in, 400 ms out, monotone, nothing
  painted at alpha 0 — KGCONTROLS.md §4):

    LEFT PEEK   THE TABLE. Every card's value, and what Granny gets at 3, 4 and 5 on the centre
                line. GENERATED FROM THE PAYTABLE, never typed — R2 of CARDS-AND-LINKS extends to
                every surface that prints a number: one table, many readers. If the peek and the
                evaluator could differ, the peek is not built.
    RIGHT PEEK  THE POOLS. MINI, MAXI, GRAND, live, and what triggers each. The number shown is the
                pool as it stands for the NEXT SPIN, not a stale total, and not a projection.

  TIMING AND MANNERS: a peek waits while a link is lit (money beats information), retires after 6 s
  of no input, returns on any input, and never covers the reels during a settle. A spin does not
  close the pools peek — it never had focus and it is not clutter; a spin does close the controls
  bar (KGCONTROLS §4, CARDS-AND-LINKS §6).

  A WINNING NUMBER IS NOT A PEEK'S JOB. Coins, confetti, the count-up and the jingle belong to the
  banner. A peek reports; it never celebrates.

  SUPERSEDED IN PART 2026-12-09 by THE-RING.md §7: the peeks are now SUMMONED (focus enters them and
  leaving dismisses them), and the numbers that must always be seen — balance, win, and the three
  pools MINI · MAXI · GRAND — live on the BANNER as readouts. Deep content is fetched; the always-on
  figures never are. Everything else in this section stands: money beats information, a peek waits
  while a link is lit (now mechanically — the hop is refused), 6 s idle retire, 220/400 ms fades,
  and a peek reports while the banner celebrates.

## 8. ACCEPTANCE — how we will know this was built and not just written

    a. the count is 16 kinds, printed by the pack loader, and no pack may add a kind without a
       maths variant named in its manifest;
    b. every landing bounces, five landings in 480 ms, amplitudes matching the tier table to the px;
    c. the sound ladder measures: T5's fundamental is 13x lower than T0's and its decay 22x longer;
    d. a T5 landing is never smaller, shorter or brighter than a T2 landing, in any build;
    e. the left peek's 3/4/5 numbers equal the evaluator's, for every kind, asserted in the suite;
    f. the pools shown equal the pools stored, to the credit, and the test runs on every build;
    g. nothing on the glass claims a global pool is winnable for money while it is not.
