# THE PEEKS — the family room is the network (LOCKED 2026-12-09, Barticus)

    "this is where the old peeks come back into the frey ... 'the Peeks' our old ones on each side is the
     PERFECT steam games substitute ... as all they do is present live stats & some bookkeeping ... & our
     to be xmpp client could be utilized for live comms safer than anyone else can do 'because we own the
     stack! & the keys!!' SO for all the live player overlays 'we bring back the peeks for the games ONLY'
     so not a body organ 'just a kusherMan seating' & then we do what steam does BUT better 'so Granny can
     play against the GrandKids at nursingHome -> KidsHome TV -> TV' ... do you think we can do it & how to
     improve on what the now standard is??? & Kidulize it??"

## 1. WHAT STEAM ACTUALLY IS — the premise, corrected

  The overlay is the visible ten percent. Steam is: identity, presence, roster, messaging, achievements,
  cloud, matchmaking, a storefront and DRM. The overlay only *shows* those. So a peek cannot be "the
  Steam substitute" — but the thing that CAN is the four services underneath, and we own every one:
  the compositor that draws the peek, the keys, the daemon layer, and an XMPP client. That is the
  whole reason this is not a fantasy.

  Ruling on the wording: the PEEKS are the SURFACE. The network is the KWEB (already law: a TV is a
  window into the KWEB). The services behind it are not a body organ and not an app — the peek is a
  **placement** in the deck (a kusherman seating), the service is a small daemon beside kchat.

## 2. THE UNIT OF PRESENCE IS A ROOM, NOT A PERSON

  Steam asks "which of my friends is online". Granny does not have friends; she has family in two
  houses. So the unit is a **HOUSEHOLD**: a named TV in a named room — "Nursing Home, lounge" /
  "Kids' home, TV". Presence is about a place you can talk TO, which is what an old person actually
  understands.

  Consequence: the roster is short (call it a dozen), it is closed, and every entry was put there by
  a person with the authority to put it there.

## 3. ASYNCHRONOUS BY DEFAULT — and this is where we beat Steam

  Steam is built on simultaneity: both players, same time, one session. That is exactly wrong for the
  two houses this is for: the kids are at school while Granny plays after breakfast, and Granny is
  asleep when they come home.

  So the primitive is not a match, it is a **TURN**: "Gran played — your turn." Store-and-forward,
  answered whenever the other house next switches the TV on. XMPP already does this natively (offline
  messages, MAM archives), which is precisely why the stack choice is right.

  This is not a compromise. It is the better product: no netcode, no lag, no lobbies, no strangers,
  no session state to defend, and it works on a bad nursing-home connection because nothing is live.

  v1 IS ASYNC ONLY. No real-time play. Real-time is a different product with a different cost and we
  are not paying it to make two houses appear in the same second.

## 4. WHAT THE PEEK HOLDS (the bookkeeping, which is the actual ask)

    TODAY      who played, how many spins, what they won, longest run, best win.
    THIS WEEK  the household total, and who is ahead — scoreboard only.
    YOUR TURN  unopened turns from another household, newest first.
    THE SHELF  your last few bragging cards: a Kidulized picture of your best spin of the day,
               made to be sent to the other house.
  No purchase, no store, no wallet of value, no gifting of credits, no trading. MONEY-LINE holds: a
  scoreboard can be compared between houses; value can never move between them. Grandparents and
  children are the two groups most damaged by a transfer, so the transfer does not exist.

## 5. THE KCHAT SEPARATION SURVIVES — by scope, not by two codebases

  Kchat is Emerald Class: business, its own surface, never inside a game ("not linked Granny's money
  -> Granny's business"). That ruling is not repealed by this one. Resolution:

    * ONE substrate (XMPP, OMEMO end-to-end, MAM store-and-forward), TWO ACCOUNTS per household —
      `@play` and `@biz` — provisioned together in one ceremony from one household key.
      RULED 2026-12-09 after D1-net proved the objection: standard XMPP gives an account exactly one
      roster, one archive, one presence and one OMEMO device list, so "two scopes on one account"
      would be a client-side filter — the play peer would see the business device list, and the two
      rosters would be one roster wearing a hat. A scope boundary a buggy client can cross is not a
      boundary.
    * TWO surfaces: the Kchat client, and the peek. Neither draws the other.
    * TWO SCOPES on the same account: a BUSINESS scope (Kchat roster, business threads) and a PLAY
      scope (play roster, turns, scores). The peek can only ever see the PLAY scope; the business
      client can only ever see BUSINESS. A message in one scope is invisible to the other, by
      addressing, not by convention.
    * Different nicks in the two scopes, so a child never sees the business identity of an adult and
      an adult's clients never appear in a child's play roster.

  Owning the stack is what makes this possible: on somebody else's platform we could not enforce a
  scope boundary. Here it is a key and an address space.

## 6. SIX THINGS WE DO BETTER THAN THE STANDARD

  1. ROOMS, NOT ACCOUNTS. Presence is a place with a name, so a 90-year-old can point at it.
  2. TURNS, NOT MATCHES. Asynchronous means two households never need to be awake at once.
  3. THE BANNER ALREADY EXISTS. Kchat's ruling: one ring, one line, two answers, and IGNORING IS A
     COMPLETE ANSWER. The peek inherits it. Steam's overlay interrupts; ours waits and then leaves.
     A peek never covers the reels: it slides from the edge, at the edge, and gets out.
  4. VOICE POSTCARDS, NOT TYPING. A ten-second spoken line, opt-in, one press to send. Granny speaks;
     the grandchild hears her voice a day later. Text is a wall for both ends of the age range; a
     voice is a gift.
  5. MEMORIES, NOT TROPHIES. Steam's badges are loot and noise. Ours are an album: "played with Gran,
     Sunday". The shelf keeps moments, not completion percentages.
  6. NOBODY IS SELLING ANYTHING. There is no store in the overlay because there is nothing to buy.
     That alone removes the entire reason a game overlay is hostile.

## 7. SAFETY IS THE HARD PART AND IT IS ARCHITECTURAL

    * CLOSED ROSTER ONLY. No discovery, no search, no public rooms, no strangers. A household appears
      because a parent's key added it.
    * PARENT'S KEY GOVERNS the play roster. The child's tap key cannot add a household; only the
      parent's key (the second-opinion key principle) can, and a removal is immediate and total.
    * NO IMAGES OR FILES FROM THE PLAY SCOPE. Text, score, and voice postcards only. A picture from a
      stranger is the whole attack surface of every child social product; we do not have one.
    * BLOCK IS ONE PRESS and it is on the banner, not three menus deep.
    * PRESENCE IS COARSE AND OPT-IN. The default is to broadcast nothing. A household can appear as
      "has a turn waiting" and nothing more. Never a location, never a time-of-day pattern, never
      "online now" for a child's room.
    * NO MODERATION IS POSSIBLE, SO NO UNMODERATED SPACE EXISTS. End-to-end encryption means we cannot
      read it, so we never build a room that needs reading.

## 8. WHAT WE DO NOT KNOW YET (honest list)

    * NAT traversal: two home routers, no fixed addresses. The async design removes most of it, but
      the relay/rendezvous is real work and the XMPP server is a box somebody must run.
    * Who hosts the household accounts, and how a TV is provisioned with its key at the nursing home.
    * Voice postcards: size, codec, and where they are stored (relay history is MAM; a voice note is
      a file, so it must be encrypted and expired).
    * Whether a nursing home will permit an outbound XMPP connection at all.

## 9. VERDICT

  Yes, we can do it. The pieces are ours and the async design removes the only genuinely hard part.
  But it ships as: turns, a short closed roster, a coarse presence, a scoreboard, and a voice
  postcard. Not as Steam. Steam is a storefront wearing a social network; this is a telephone that
  happens to keep score.
