# DECKS — the three worlds, their f-slots, and what each one puts in them

  Written the night of 2026-12-19/20, while Barticus slept, from his rulings that day. Where a line is a
  RULING it quotes him. Where a line is OPEN it is a question with a default already built, so the build can
  move and he can reverse it in one line.

## 0. THE F-SLOTS — how the base names a feature symbol

  > "the base build should use 'feature=f' so f1, f2, f3 ....... so each game uses a variation of ->
  >  f1=feature, f2=Diamond, f3=gold nugget etc etc"

  A world deck has thirteen symbols and six of them are FEATURES — the money symbols. The base numbers those
  six slots `f1..f6` and never draws them itself: each world binds every slot to its own art, its own cut or
  creature, its own hue. The two triggers are not in the numbering because they are not features in the same
  sense — they are the deck's two EVENTS:

      f1 f2 f3 f4 f5 f6     the six feature symbols (a world's own art, low to high)
      WILD                  the deck's own wild          (Jungle: the IDOL)
      SCATTER               the deck's own scatter       (Jungle: the COMPASS)

  THE ENGINE'S OLDER NAMES. The strips still call the six slots WHALE / SHARK / OCTOPUS / SEAHORSE /
  STARFISH / SHELL — the reef's names, from the build before decks were worlds. They are IDs, not art: a
  world's painter binds a slot to art through the slot's HUE (see §2), so renaming a symbol can never put
  the wrong creature — or a reef animal — on a jungle reel.

## 1. JUNGLE TREASURE — gems

  RULING: *"there should be no octopus in the jungle theme — the jungle gems are what we need ... for the
  jungle theme 'its gem pieces' so that is just vector art & shading & gradients ... only needs to be 1 big
  one per card."*

  The six slots, each a single large stone, each its own cut and its own hue:

      slot  hue        stone          cut          why that cut
      f1    emerald    EMERALD        emerald      THE KITE-CUT EMERALD, UPSIDE DOWN: flat edge at the foot
                                                 (Barticus: "the flat section is to represent the USB of
                                                 Key"), shoulders, long taper to a point, step-cut spine,
                                                 lime glow, one clean cut and NO glint
      f2    ruby       RUBY           oval         12-fold, finer than the round: the second find
      f3    gold       KIDUL COIN     coin         one disc, milled edge, nugget struck in relief, "KIDUL COIN" over "WELCOME STRANGER"
      f4    macaw      SAPPHIRE       brilliant    the blue stone, the classic diamond read
      f5    anaconda   PERIDOT        princess     LIME, not olive, so the deck's two greens are different
                                                 greens. A square diamond with chamfered corners: the one
                                                 silhouette the board did not have
      f6    jaguar     DIAMOND        gem          the one FRONT view on the board: flat table on top, crown
                                                 wings, girdle, pavilion fanning to a single point. White with
                                                 ice-blue flash. The warm slot, cut as money.

  WILD = IDOL · SCATTER = COMPASS (bone).

  COLOUR IS SAMPLED, NOT MIXED (Barticus, 2026-12-19: "the same for the emerald 'the exact colors' from the
  ones i just gave you 'the crystal look of that is beautiful'"). Every stop of the emerald and ruby ramps comes
  off the reference PNGs in MISO/kidulStuff — #033B10 / #067F1B / #12BB33 / #3FEA4B / #8FF96F for the green,
  #540001 / #7C0006 / #AD010B / #EA0C27 / #FC2748 / #FA627B for the red — because a gem's colour IS its
  refraction: a two-colour fade is coloured glass.

  THE STONE FITS ITS CARD (Barticus, 2026-12-19: "make sure it fills the card" · "make the diamond bigger" ·
  "make the compass max out the card size"). `gemart.measure(cut)` runs the real outline into a throwaway
  surface and asks cairo for its extents; render fits every stone by that bbox at a 4.5% margin. One constant
  could never fit six silhouettes — 0.36 is right for a round brilliant and floats a kite.

  SHAPES (distinct at 96 px, and each one cut to the reference's recipe):
    DIAMOND   side-view brilliant, cold vectors ×3 + two glints, fitted wide
    RUBY      ROUND BRILLIANT — the reference's own cut, crimson-to-pink fire, lit seams, two glints
    SAPPHIRE  MARQUISE — the ruby took the round, so the blue stone moves to a pointed oval, keel and
              tip-to-tip facets, cyan fire
    EMERALD   inverted kite cut, VEE'D step courses, sampled greens, lit silhouette edge, no glint
    PERIDOT   princess square (still the only other green: shape separates them, not hue)

  THE KEY GEM (`.keygem`) is the same stone with the house keyhole cut through it — the logo candidate from
  the MISO reference sheet. It is NOT on a reel yet: `kig build markstudy` rasterises it at five sizes to
  /tmp/mark-study.png (copied to work/W8-app/sheet/mark-study.png) so the mark is judged at 420 px and at
  21 px before it is called anything.

  FIVE SILHOUETTES (Barticus, 2026-12-19: *"they need to be different colours & shapes for each gem … many
  of what you have are a top view … on 1 top view, 1 side view 'diamond' … obvious enough so Granny can
  notice from the couch"*). Only the sapphire is a top view now, because a top view is the one diagram that
  can be drawn honestly here and it is already the best stone on the board. The rest are told apart by
  SILHOUETTE first and colour second: the diamond is a front elevation (flat top, point down), the emerald is
  the house kite point-down, the ruby is a finer oval, the peridot is a square, the sapphire is a circle. A
  player squinting at a 96px cell does not read facets; they read outline and hue, so every stone on this
  deck now differs in both.

  THE DOME AND THE OPAL ARE RETIRED (Barticus, 2026-12-19: *"amber still looks bad and so does the opal …
  lets find something that you can do well for a gem … diamonds are always good … lets go with what works"*).
  A cabochon has no planes to carry light and read as moulded plastic; an opal's flecks are noise at 96 px.
  Every symbol on this deck is now either a struck object (coin, idol) or a FACETED stone, because planes and
  edges are what this renderer does well, and a stone that cannot be drawn well is not improved by being
  exotic.

  THE IDOL IS NOW THE IDOL IT WAS ALWAYS DESCRIBED AS. Law §9 promised "molten gold with rays and a bloom"
  and nobody had ever drawn the rays or the bloom: the wild shipped as a bare shield with a gold field, and a
  reviewer called it "an empty gold badge, a blank plate" — the one symbol on the board with no motif, on a
  board where a gold rim is the DEFAULT trim. So: twelve two-beam rays (a wide dim halo under a bright core)
  behind the shield, a bloom, a bronze plate inside a hot gold rim (rim and field must never be one value),
  and one pearl heart-stone set in the plate, the way every creature on this deck already has a jewel where
  it means something. At 96 px it is now the first symbol the eye finds and the only radial silhouette in
  the deck. Its hue did not change — it is still molten gold, and the nugget beside it is still unmistakable,
  because a raw rock and a crest are different objects.

  SETTLED 2026-12-20, on his word ("however you're feeling it, go for it"): GEMS ALL THE WAY.
  The jungle is a hoard and nothing else. The three guardians keep their names in law §3 but live as SCENE
  art — the temple wall, the curtain, the win celebration — never as a symbol on a reel, because a creature
  in a gem's slot costs a hue, and hue is the deck's whole reading. If a crowned world ever wants creatures
  as money symbols, that world is the REEF, which owns them already (§3) and now has a deck (§4).
  Nothing in the maths moved: slots and hues stayed put, only the art in them changed.

## 2. WHY THE BINDING IS BY HUE, NOT BY NAME

  The painter asks the deck for the symbol's hue and hands that to the gem book. That is deliberate:

  - the hue is what the player reads (§8: "the colour lets you know if your lines payed out")
  - the hue is already proven unique across the thirteen (a test in cardface.kig enforces it)
  - the strip's IDs are legacy, and a name-keyed art book has already shipped one bug of exactly this kind
    (a whale drew as an M because the name arrived in caps and the lookup was case-sensitive)

## 3. KIDULS CAVE — the reef, as law has it

  The REEF deck (§2 of the law) owns WHALE, SHARK, OCTOPUS, SEAHORSE, STARFISH, SHELL, and the octopus
  belongs HERE and only here. Its hues, low to high:

      f1 SHELL      emerald-green …      f4 SEAHORSE   gold
      f2 STARFISH   ruby                f5 OCTOPUS    macaw (blue + a red/yellow rim)
      f3 SHARK      anaconda (olive)    f6 WHALE      jaguar (amber)

  THE REEF IS A DECK NOW (2026-12-20). `Deck` has three values and the cave owns one of them:

      ink      deep teal (0.098, 0.470, 0.500) — the water a fathom down, not the canopy
      family   Cantarell, bold — a humanist sans: round shoulders, open counters, nothing like the
               machine's grotesque and nothing like the jungle's serif, so a rank is a third kind of thing
      cap      0.694 of the em, measured off H's ink box (Q's tail 0.049, also measured)
      marks    the tide (wave), the coral (fork), the pearl (ring), the fin (blade), the hook (curl+barb)
               on 10 J Q K A — five silhouettes no machine suit and no jungle mark shares
      cast     WHALE SHARK OCTOPUS SEAHORSE STARFISH SHELL, by hue, exactly as §2 lists them
      WILD/SCATTER  idol / compass, shared with the jungle: the two EVENTS are the machine's, not a world's

  The reef's rank hues are the five the jungle's tier uses — and that is forced arithmetic, not laziness: the
  hue pool is exactly thirteen, six figures and two events take nine, so a world's tier can only re-order the
  remaining five. Colour is a reading WITHIN a deck; two worlds are never on one glass.

  One trap closed on the way in: `--deck=<word>` used to fall through to jungle, so a typo silently rendered
  the wrong world. Now only "jungle" is jungle and only "reef" is the reef; anything else is the machine's
  deck, which is what an unthemed build should be.

## 4. PATIENTS — the standard 52

  Not a world deck: it is the HOUSE DECK (a real 52 a stranger can deal from). Its "f-slots" are unused, and
  that is correct — a card game has no feature symbols. If a pokie is ever built on PATIENTS, the six slots
  must be given their own nouns (paper, seal, ink, chip, brass, glass) and the hues re-proved; borrowing the
  reef's or the jungle's cast into it would break §2's register.

## 5. THE RANK TIER — one ruling, all worlds

  RULING: *"for the 10->A 'better to remove the crowns, tiaras, stars and shield & just get the letters
  perfect & all uniform in size, as the 'f' cards are the ones that you want to see, so the 10-A can
  actually be 'simple character done right' ... the top pieces look cheap"*

  So: no crest, no lean, no per-rank cap. One cap for all five (0.700 of the cell), one weight, and the ten
  CONDENSED in x at that same cap rather than shrunk — a two-digit card gives up width, never height. The
  tier is wallpaper; the features are the art. Every crest and jewel function stays in the code for a world
  that wants a crowned tier later (PATIENTS, most likely), unused by every world deck today.

  AND THE RIM WENT TOO (2026-12-20). The letters kept the same gold moulding as a gem, and a reviewer priced
  it: with gold on eight of thirteen symbols, gold stopped meaning anything. The tier is now PRINTED — the
  deck's own colour, lit to deep, a hairline edge of its own shadow, no gold, no bevel ladder, no specular.
  Every gram of gold on the board now belongs to a feature. `RANK_TIER_PLAIN` in render.kig is the whole
  reversal.

  THE DISAGREEMENT IS RECORDED, because two reviews are both right about something. Reviewer one: gold on
  eight of thirteen is noise. Reviewer two: a flat letter beside a faceted gem reads as UI text that wandered
  onto a card, and the deck now looks like two sets. The build follows the ruling — the tier is wallpaper and
  the features are the art — and the second opinion is what the in-game proof will settle: these strips put a
  letter on bare glass, while in play it sits on its own card body. If the reel still argues for a rim after
  that, it is one const.

## 6. WHAT WAS PROVED TONIGHT

  - six stones drawn as vector facets, one light (top-left), one caustic, one bloom, one depth, one girdle
  - every stone readable at 96 px; no two confusable (checked on a reel-size strip)
  - the ten at a full cap, condensed, sitting on the same baseline band as A K Q J
  - 227/227 tests, with a new one that proves the reef is a DECK and not a borrowed ink: cold ink, a face
    unlike the other two, five distinct marks none of which is a jungle mark, and thirteen hues with no
    repeat — the same uniqueness law the jungle is held to
  - the reef's six creatures resolve by HUE to §2's cast (octopus macaw, shell emerald, whale amber…), so the
    octopus cannot leave the cave even though the strip IDs are the reef's names in both decks
  - the jungle's rank tier, printed flat, beside the gems: type next to objects, the idol still the first
    thing the eye finds, and no gem pushed off its own reading
  - THE IN-SITU PROOF, shot for the first time on 2026-12-20 (1920x1080, reels stopped, both decks): a flat
    rank letter reads as a reel symbol and not as UI text — the §5 disagreement is settled by the card body
    under it — gems and letters are unmistakably different kinds of thing, and a reviewer's only remaining
    note on the board was "cohesive". Two real faults the sheet could never have shown, both fixed here:
      · a blue SAPPHIRE captioned OCTOPUS — the strip's ID printed as the name (cardface.labelFor now gives
        each world its own noun; a test holds it)
      · Kidul's Cave playing under JUNGLE TREASURE with a pickaxe and a chest (titleSurface returns null for
        a deck with no art of its own and the world's tracked type draws instead; Deck.title() names it)
    and one the shot asked for and got: the reef's ink pulled eight points blue, because the emerald SHELL
    was sitting on its own colour and read only by its gold rim.
  - the reef is unreachable from the jungle deck by construction, not by convention
  - a second review pass finds the faults the first pass's fixes created, which is why this took three
    passes and not one: the idol went from "blank gold badge" to "a dark void on a dark reel" (worthless —
    the card behind it is dark too) before it landed on rays + bronze plate + heart-stone, and the ruby's
    twelve radial facets were recut to six because fine facets anti-alias into noise at 96 px
