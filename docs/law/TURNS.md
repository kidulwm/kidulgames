# THE TURN — the primitive under everything (LOCKED 2026-12-09, Barticus)

    "you do know what you just created ?? >>>> the perfect 'chess & go' platform — you 100% know that the
     other person is the other person 'xmpp' & 'whenever you get to it' IS THE PERFECT 'Kflow option'
     >>>> so yes 'my move's done -> waiting your move' -> & that can be 9 milliseconds or 90 years."

## 1. WHAT A TURN IS

  A turn is a SEALED MOVE:

      schema, game, ruleset_hash, seq, from_household, payload, sent_at

  Sealed by OMEMO in transit, sequenced so the order is never ambiguous, hashed so the ruleset that
  produced it can be identified years later, and COMPLETE ON ARRIVAL — no session, no handshake, no
  both-parties-present. A turn that arrives is a turn that happened.

  Everything else is a payload. A chain of turns is a game. A collection of games is a shelf.

## 2. LATENCY IS FREE — this is the whole idea

  Nine milliseconds or ninety years. The protocol cannot tell the difference and must not care.
  No timeout, no forfeit, no clock unless BOTH households opt in, and no "your opponent has left".
  A game waiting on a move is a RESTING state, not an error: the deck shows "your move" once, then
  forgets about it until it is your move again.

  This is why it is the perfect Kflow option: the flow layer already knows how to hold a thing
  quietly and surface it once. A turn is a flow item with a very long fuse.

## 3. IDENTITY IS PROVISIONED, NOT SCANNED

  "You know the other person is the other person" — true, but only because of WHERE the keys come
  from. OMEMO alone gives certainty to someone who verifies fingerprints, and nobody verifies
  fingerprints; that is the step every messenger quietly skips. We skip the skipping: the household
  key is provisioned once, in the house, by the person who owns the roster — a parent's key for a
  child's household, the household key for a grandmother's. Certainty arrives as a ceremony, not as a
  QR code nobody scans.

  Consequence: a child cannot be talked into adding a stranger by a friendly voice, because the
  child's key cannot add anyone at all.

## 4. THE TRANSCRIPT IS THE GAME

  Moves are sequenced and hashed, so the archive reconstructs the exact position at any time, on any
  device, without trusting anybody. Store-and-forward plus a local archive means the server can be
  lost and the games are not.

## 5. NINETY YEARS IS A REQUIREMENT, NOT A JOKE

  A game between a great-grandfather and a small child, still going after he is gone, with her own
  grandchild eventually making the next move. That is the product this protocol makes possible, so it
  has consequences that must be designed in now:

  * SELF-DESCRIBING PAYLOAD. Every turn carries schema version and ruleset hash, so a build from 2031
    can read a turn sealed in 2026 and know which rules produced it.
  * PLAINTEXT AT REST, ON YOUR OWN DISK. End-to-end encryption protects the wire; the household's own
    archive keeps the moves as readable text under the household key. Crypto decays — ciphers that
    were fine in 2026 will be scenery in 2056 — and a game meant to outlive its players must not
    depend on a cipher outliving them. Encrypt the journey; keep the destination legible.
  * EXPORT THAT NEEDS NONE OF OUR SOFTWARE. Chess as SAN, Go as coordinates, in a plain text
    transcript. If the company is gone in 2116, the game is still a file a person can read and
    continue by hand. This is also why the house style is text-first: it survives.
  * ACCESSIBILITY IS FREE. SAN and coordinates are already text, so bobDotrix braille, and any screen
    reader, can render a board and its history without a special API. KidulFlow gets a genuine second
    product: correspondence chess a blind grandparent can play unaided.
  * INHERITANCE IS EXPLICIT AND REVOCABLE. A household may LEAVE a game to a named household, opted
    in, one ceremony, revocable at any time. Posthumous play needs a consent answer under Australian
    law we have not researched — UNVERIFIED, and it blocks the AUTOMATIC version, not the manual one.

## 6. WHAT IT MUST CARRY

  Chess, Go, draughts, backgammon, scrabble, KidulCards, and today's score-challenge turns on the
  pokies. Any two-player game whose state is expressible as a move is in scope; a game that needs a
  real-time loop is not, and never will be by pretending.

## 7. THE BANNER LAW APPLIES

  One ring, one line, two answers, and IGNORING IS A COMPLETE ANSWER. A turn never interrupts a game
  in progress and never covers the glass. It waits on the shelf.

## 8. NO MONEY. EVER.

  No stakes on a chess game, no wagers on a Go match, no entry fee, no prize pool. MONEY-LINE holds in
  full: the scoreboard is a scoreboard. A game played for a coin is a gambling product regardless of
  the rail — and between a grandmother and a child it is something worse.

## 9. WHAT THE SERVER CANNOT DO

  Read a move (end-to-end). Invent one (signed and sequenced). Delete one (MAM plus local copies).
  Price one (there is nothing to buy). Charge for one (no store exists). That is the entire list of
  what a game server normally does to you, and this one is structurally unable to.

## 10. REFUSALS

  No real-time netcode. No lobbies. No public games. No discovery. No rankings that shame a child.
  No engine assistance hidden inside the deck: if a hint is offered it announces itself on the glass,
  because an unlabelled engine in a family game is cheating with extra steps.
