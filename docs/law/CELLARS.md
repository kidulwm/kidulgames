# THE CELLARS — everything the play screen is not

Barticus, 2026-12-17: "remove the 'daily limit' text all together 'again' we can put that stuff down under
the game 'in the game cellars' beneath the game — just the pages you go to if you press down on the game,
we can have all sorts of detailed live & historical stats & rules & laws etc SO the pillsBar 'below the
games' will become the 'cellarsBar' & each pill can have whatever is needed 'easy access but out of sight!'"

## 1. WHAT A CELLAR IS

A cellar is a PAGE UNDER THE PLAY SCREEN. Not a modal over the game, not a banner across it: the machine
goes DOWN, and underneath it there is floor after floor of the things a player never needs mid-spin but
always ends up wanting — the live numbers, the history, the rules, the law, the pack's own documentation.

THE WAY DOWN is the green glass disc with the chevron (the one that breathes), and the game's own DOWN
input. It already exists and already says "there is a whole game down there" without printing a word about
it; the cellars are what it opens.

## 2. THE RULE — EASY ACCESS, OUT OF SIGHT

The play screen carries what you need WHILE PLAYING and nothing else. Two readings on the rail, one live
number, the controls, the reels. Everything that is a FACT ABOUT THE MACHINE rather than a part of playing
it belongs in the cellars:

  - DAILY LIMIT / UNLIMITED — a rule, so a cellar page (CHROME-R3 §8: it is off the glass, and the loop
    still honours it on every press).
  - ETERNAL and LUNAR — the cabinet's memories. They stay on the INFO page today (CHROME-R3 §1) and the
    INFO page becomes the first cellar rather than a separate thing.
  - the RTP certificate, the two ceilings, the 3,200,000 combinations, the odds nobody will ever see
  - the creature codex, the paytable, the line map
  - the law: GAMING-RULES-AU, CURRENCY, MONEY-LINE, the pack's own sheet
  - the history: this session, this moon, this machine's life, and what the floor has been doing
  - anything a future machine needs to say that is not worth a pixel during a spin

If a number has to be watched, it is not a cellar number. If a number has to be LOOKED UP, it is.

## 3. THE CELLARS BAR

The bar that stands under the game when you are down there is the same bar, wearing a different job: the
PILLSBAR BECOMES THE CELLARSBAR. Same geometry, same glass, same CFC rule, same walk — the seats hold
whatever the current cellar needs instead of Times, SPIN and Lines. That is exactly what
`layout.BarControl.slot_rows` was always for ("the rows that fill the freed slots when SOUNDS or SETTINGS
digs the column down"): the bar does not fork, it re-seats.

Three seats today, so a cellar shows three doors at a time and pages: the walk is the paging.

## 4. THE FLOORS (first cut, to be argued with on the glass)

  1. INFO — the RTP certificate and the rules (today's INFO page, moved in whole)
  2. NUMBERS — daily limit, eternal, lunar, session, the moon, the floor's own totals
  3. CODEX — the creatures, the paytable, the line map
  4. LAW — the machine's law, cited
  5. PACK — the sheet's own documentation (art, weights, strips)

Each floor is a page, each page is reachable from the cellarsBar, and the way back up is the same disc.

## 5. WHAT THIS DOES NOT CHANGE

The money. Not one credit. The wallet, the ledger, the floor, the certificate are all where they were; a
cellar READS them. The only law this document adds is about WHERE words are allowed to live: the play
screen loses them, the cellars gain them.

## 6. STATUS

  DONE    daily_limit is off the play screen's rail (commit fa6b3d1) and still enforced by the loop.
  DONE    the INFO page exists and carries the cabinet's memory + the rules it already carried.
  OPEN    the way down opening a cellar (the disc and a DOWN input are the candidates for the verb)
  OPEN    the cellarsBar: re-seating the three pills per floor
  OPEN    the floors themselves, one page each
