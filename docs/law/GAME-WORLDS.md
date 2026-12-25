# GAME WORLDS — each pokie is a world, and the base is what they stand on

  RULED 2026-12-19 by Barticus, in the room, on the deck work:

  > "these cards are an exception to the rules & all games will need to be free of any 'system settings'
  > & each one of these games is a whole new theme & a whole new world 'away from the system' --> hence
  > the themes importance & the cards actually need to be 'per theme'/'per game' -> some of the games may
  > use the same set of cards, 'probably when we get to 'Patients' & the cards we use there will spill
  > over to other card games BUT -> the pokes all need there own feature cards … & even the 1-10 should
  > be jungle themed 'maybe just green & the ones i showed you had the letters & numbers quite 'oversized
  > & characterized' & the better/rest of the cards have really detailed art 'all themed around the
  > game' … so no system design rules apply to the games >> we can use things that are wanted BUT not
  > ruled by them … the beauty about what we have been doing -> is that the base will carry over to all
  > pokies, & we change 'scene, sounds & cards' & then its a whole new game"

  This document is the law that follows from it. It does NOT repeal chrome law for the MACHINE — it
  repeals it inside a game's own art.

## 0. THE BASE AND THE THREE LAYERS

  THE BASE carries to every pokie, unchanged: the maths, the strips' mechanics, the evaluator, the
  feature, the controls bar, the ceremony, the money, the RTP enumeration, the sheet.

  THREE LAYERS are swapped per game, and a new game is exactly these three:

      SCENE     the world behind and around the glass (pack / skin / backdrop / info art)
      SOUND     the world's voice — bed, hits, win, feature
      CARDS     the deck: every symbol's name, face, ink and mark

  Nothing else changes. If a new game needs a change to the base, it is a base bug, not a game.

## 1. NO SYSTEM SETTINGS INSIDE A GAME

  A game does not wear the desktop's clothes. Chrome law — the two ramps, one ink, "green means there
  is something here, look", no gold on a card, no third hue — binds the MACHINE's chrome and the
  system's surfaces. Inside a game's own art those rules do not apply: the world decides.

  What DOES still bind, because it is not style but honesty and playability:

    - the numbers never lie: the paytable, the RTP enumeration and the published attainable maximum are
      the base's and are re-proved whenever a deck changes (§6)
    - a symbol must be readable at the size the machine draws it, in its cell, at a glance
    - nothing on the glass may claim money it does not pay (a card that looks like a lit link or a
      jackpot must BE one)
    - the eight-year-old rule and the danger line (EIGHT-YEAR-OLD.md) still hold for anything drawn

## 2. A DECK BELONGS TO A GAME

  Each pokie has its own deck, named for its world. A deck is not a palette variant of another deck:
  it is its own cast, its own inks, its own marks, its own faces.

  THE REGISTER — decks, their owners, and the ones that are deliberately shared:

    JUNGLE TREASURE   the JUNGLE deck (§3) — Amazon-like jungle, untouch treasure, guardians
    KIDULS CAVE       the REEF deck (the one the engine currently ships: WHALE, SHARK, OCTOPUS,
                      SEAHORSE, STARFISH, SHELL + WILD/SCATTER) — ocean, all of it
    PATIENTS          the STANDARD 52 (HOUSE-DECK.md) — a real deck, canonical, exactly a deck that a
                      stranger can deal a hand from. Shared with any card game that wants playing cards.
    (further worlds)  named when they are designed, never inherited by accident

  A pokie's deck is 13 symbols today (5 card tier + 6 figures + wild + scatter). Adding or removing a
  symbol is a maths change, not an art change — see §6.

  SHARED CARDS ARE THE EXCEPTION, AND THEY ARE NAMED. A deck is shared only by a line in this register.
  A pokie that reuses another pokie's deck says so here and says why; nothing spills over by habit.

## 3. THE JUNGLE DECK — Jungle Treasure, v1

  THE FICTION. A stone temple nobody has touched. The guardians are still there. The treasure is
  gems and gold, still on the plinth, and the idol's eyes are lit.

  THE LADDER, low to high — the whole 13:

    10  J  Q  K  A      THE CARD TIER — the way in. Green, oversized, characterised (§4)
    EMERALD             the first find: small, cut, unmistakable
    RUBY                the second find
    KIDUL COIN          the house's struck gold coin — one disc, milled edge, the nugget in relief
    MACAW               the first guardian: loud, red, fast
    ANACONDA            the second guardian: heavy, patient
    JAGUAR              the third guardian: the top line symbol
    IDOL    (WILD)      the untouch thing itself. Stands in for anything. Eyes lit.
    COMPASS (SCATTER)   the way to the temple. Three or more open the inner chamber (the feature).

  WHY THIS ORDER. The card tier is the walk-in and pays least; the treasures are the middle money; the
  guardians are the danger and pay most; the idol is the world's own wild and the compass is the only
  thing that leads somewhere else. No symbol here is borrowed from the reef: a whale in a jungle is a
  lie about the world, and the world is the product.

  THE MARKS (§4) are the world's own five, one per rank, low to high:

    10  SEED      an oval with a notch — the smallest thing the forest makes
    J   LEAF      the way in
    Q   FEATHER   the macaw's, the loud one
    K   CLAW      the jaguar's, the ground king
    A   SCALE     the serpent's, the elder

  The marks are not the four card suits. A real deck's suits belong to PATIENTS and the STANDARD 52.

## 4. THE CARD TIER IN A WORLD DECK — and the exception, stated plainly

  The 1-10/A tier in a world deck is drawn as its world draws it, not as the machine draws:

    INK      the world's own (Jungle Treasure: a jade green — the machine's "nothing green on a rank
             card" rule is CHROME LAW and does not reach inside a game; §1)
    FACE     a distinct family from the figures', so the tier reads as a tier (Jungle Treasure:
             Liberation Serif Bold against the figures' sans)
    SIZE     OVERSIZED and characterised — the rank is the largest thing in its cell, because in a
             themed deck the card tier is the wallpaper the eye skips, and the wallpaper must still be
             beautiful when you stop and look at it
    MARK     the world's mark under it, per §3

  WHAT DID NOT CHANGE, because it is not style: TWO ELEMENTS (rank + mark), no furniture, no corner
  index, no invented device, and the measured air between the baseline and the mark. That was learned
  at 269 px and it is true in every world. A bigger budget does not buy back a corner index.

## 5. ART TIERS INSIDE A GAME

  - THE CARD TIER and the MARKS: tier 1, vector, ours (flat cel bands, silhouette first, 96–320 px).
    Proved by measurement, not opinion.
  - THE FIGURES (treasures, guardians, idol, compass): tier 2 — raster, imported, through the five
    gates (provenance, licence, the eight-year-old checklist answered ON THE RENDER, the Kidulized
    danger line visible, human verdict). "Really detailed art" is a raster import; cairo was proved
    unable to reach it and is not tried again.
  - The base keeps its letter placeholders for any figure whose art has not passed the gates. A fake
    figure at 96 px is a lie on glass.

## 6. WHAT A DECK CHANGE MUST RE-PROVE

  A deck is cheap to dream and expensive to ship, because the base's honesty gates read it:

    strips -> paytable -> evaluator -> feature -> the RTP enumeration -> the published attainable
    maximum, plus the sheet (`kpoke --sheet=DIR`) re-rendered, plus a real frame shot in situ.

  Adding, removing or renaming a symbol touches all six. NEVER assume the maximum: re-prove it.

## 7. THE SOUND OF A WORLD

  Sound is per game, like the deck: the world's own bed and hits. The base owns the wiring (one-shot
  ids, the mute, the ducking) and the world owns the voice. Money sounds are the world's money — Kidul
  pays out in emeralds (CURRENCY.md), so a win is gems, not coins.

## §8 — HOW A CARD IS MADE (ruled 2026-12-19, built the same day)

His words, verbatim: *"if you give them a gradient 'house emerald gradient' & a couple borders maybe 3
like we did in the Button & pills, BUT on here they can be thicker borders 'so give them some depth' &
have them on a transparent background, & the background scene can come through & even be designed to have
5 columns with 'whatever' behind & the cards come over the top with a transparent background showing only
their Card art ... so fix them up to look 'arcade/slot like' with gradients & borders."*

**The card is an object, not a plate.** Its body is a translucent three-stop gradient in the card's own
hue, so the column behind it is part of the card. Its frame is THREE rings at three weights — thick, and
thicker here than a pill's, because a card is bigger and a thin rule at this size reads as a hairline.
It casts a shadow and carries a tight halo of its own colour: light on the object, never fog on the scene
(the wide halo was called "soft smog" and cut).

**THE HUE IS A READING, NOT DECORATION.** *"different colors for each card ... the same color is also
easier to see they are the same cards if X amount in a row ... when watching them land 'the color lets
you know if your lines payed out' along with the shape & art."* So:

    NO TWO SYMBOLS MAY SHARE A HUE. That is a test, not a preference — a shared hue is a lie about
    what paid. Identical cards are identical colour at a glance, on a moving reel, before the eye has
    resolved a glyph.

The jungle's hues (the engine's current names in brackets, because the rename has not landed yet):

    A  orange        10 magenta      J  azure       Q  jade         K  violet
    EMERALD [s shell] emerald   RUBY [starfish] ruby        KIDUL COIN [seahorse] gold
    MACAW [octopus] macaw       ANACONDA [shark] anaconda    JAGUAR [whale] jaguar
    IDOL [wild] molten gold + rays + bloom        COMPASS [scatter] bone

The machine's own deck (`iron`) has no hues at all: one ink is its whole law. A world deck's ink is the
lightest thing in its cell, because the colour round it is the reading and the glyph has to stay legible
inside it.

**THE FIVE COLUMNS.** A transparent deck needs something behind it, so the reel window is five lit shafts
— deep at the shoulders, the world's green at the heart, a pool of light down each centre — and the cards
float over them in sockets with a gutter, so two cards are always two cards.

## §9 — THE IDOL IS THE FEATURE CARD (ruled 2026-12-19)

*"the IDOL/wild is the feature card that triggers the freespins feature SO that needs to be the most
special & 'most wanted card to see anywhere in the deck' -> & it also triggers a theme song ... the
compass scatter feature is a good one!"*

So the deck has TWO features, not the industry's one:

    IDOL    the wild, and the free-spin trigger, and the theme song. The most wanted card in the deck.
            Painted hottest: molten gold, twelve rays, a bloom — it must be findable in one glance on a
            running reel. (Its trigger maths is a pending change: the engine still opens free games on
            three scatters, and moving the trigger to the idol re-proves the enumeration. Do not ship
            the trigger before the proof.)
    COMPASS the scatter, and a feature of its own — the way to the temple. Bone-inked so it never reads
            as a line pay.

