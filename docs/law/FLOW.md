# THE WALK — library → info page → playing, and who owns the keys

  Frozen 2026-12-10. The games' whole navigation, ruled in the room in one pass. Code: src/w8/flow.zig
  (PURE — seven tests, no display). Where this document is silent, ask; do not improvise a stage.

## 1. THE FOUR STAGES

  library — the wall of LANDSCAPED (16:9) CFC'd tiles
  info — the pack's info page, the same tile in the same seat
  expanding — the tile growing to full screen over 1-3 s
  playing — full screen, the machine has the glass

  The media player has the same four; the names differ, the shape does not.

## 2. ONE OWNER OF THE KEYS, DERIVED FROM THE STAGE

  THE RULING, in his words: "infoPage holds the keypresses all the way till the 'full screen' & the
  media controls take over ... this way the left back to infoPage is law & cant get buggy". So:

    stage        owner
    library      the library
    info         the info page
    expanding    THE INFO PAGE   ← the growth is not the game's
    playing      the machine      (media: the player)

  The owner is a FUNCTION OF THE STAGE, not a flag two layers set. That is the whole point, and he was
  right that it kills a class of bugs: every "two layers both got the press" failure — a left that both
  cancels a growth and walks a wall, a game that eats Esc while the page is still on the glass, a scroll
  that moves under a reveal — is impossible when the stage names exactly one handler.

## 3. ONE HANDOFF EVENT, BOTH WAYS

  Full screen reached = the keys change hands (info page → machine). Exit = they change back (machine →
  info page). Those are the only two moments ownership moves, both are idempotent, and no timer, no
  animation end and no listener agreement may perform them. (kmedia already works this way — its
  handleKey dispatches on ONE mode, with the player relayed every key — which is the proof, not a plan.)

## 4. LEFT IS A CANCEL, AND LEFT ON THE PAGE IS A STEP BACK

  LEFT during a growth STOPS the growth and is back on the info page AT ONCE. LEFT on the info page,
  focused on the landing-focus tile, goes back to the library. The machine never sees either press,
  because it does not own the keys yet.

## 5. UP IS THE WAY OUT, AND IT HARD STOPS AT THE TOP

  From the library, UP walks out through the libraries: library → app → usersHome → kidulHome. No wrap
  (input law), and the top is the top. This is the full walk for both libraries, media and games.

## 6. THE TILE DOES NOT MOVE

  The CFC tile's seat is ONE function (`tileSeat`), called by the wall, by the info page, and by the
  expansion's STARTING rect. So the library and the info page are the same rect by construction — "the
  tile doesnt need to move at all between the first 2 stages" — and the growth starts FROM that rect
  instead of re-deriving its own, which is what makes a tile "skip around through moves". A second copy
  of that arithmetic is the bug; there is one.

## 6a. THE BANNER SITS ABOVE THE FOCUS AND ONLY THE FOCUS — AND IT PAYS FOR THE PUSH

  Barticus, 2026-12-10: "we dont need to be so brutal with the landscape ... we could put a banner on
  top & that would allow us to scale down the landscape just a little, enough to show a clear
  banner/title above ONLY THE FOCUSED CFC'd LANDSCAPED tile — nothing around any others."

  His reasoning is the geometry, and it is now the arithmetic rather than a taste:
    - the banner's height comes OUT of the band, so the tile is a little less high;
    - a 16:10 tile is proportionally less LONG, so the run is shorter and the neighbours at the sides
      keep about half of themselves on the glass (measured on the seat: 0.67 each) — a comfortable
      push instead of a harsh "get out of here" at the row's ends;
    - an unfocused tile has NO banner, so the wall's gaps stay tile-to-tile and never move;
    - and a blank fanArt tile stops being a mystery: it wears its TITLE in the house's subtitled
      format (the halo, 0.14 em), because the focused thing must always say what it is. A tile with
      art wears a crop of its own art instead.

  NUMBERS AS BUILT: TILE_ASPECT 16:10 · TILE_BANNER 0.20 of the tile's height (69 px on the reference
  seat) · SIDE_SLIVER 0.50 (measured 0.67) · GOLDILOCKS 56 between banner and tile, and between tiles.

## 6b. THE BANNER WEARS NO BORDER, AND THE WALL SHOWS ITS EDGE

  Two defects the first product render put on the glass, both now law:

  (a) THE BANNER HAS NO OUTLINE OF ITS OWN. It lives INSIDE the cage, so a second outline around it
      reads as two frames one inside the other — the eye reports it as "the title bar collides with the
      tile". The cage is the border; the banner is a plate inside it. Fill only.

  (b) VISIBILITY IS MEASURED ON THE SCREEN, NOT ON THE BAND. A wall that hides the next tile entirely
      reads as a row of exactly three games — a lie about the library. The row is laid out by pitch
      (tile + one house gap) from the focused seat, and whatever the screen cannot hold appears as the
      sliver at the edge, which is the honest hint that the row continues. On the reference panel that
      is a partial tile at each edge and a whole neighbour each side of the focus.

## 6c. ONE TITLE RECIPE — ART WINS, THE FALLBACK IS THE HOUSE TITLE

  Barticus, 2026-12-10: "get the basic 'fallback' title in our nice font & the fanArt attachments can be
  added later ... we can wire the banners to have a priority when they are there, to show instead of the
  'standard title' ... that way the fall back even looks good."

  PRIORITY IS A FUNCTION, NOT A HABIT: `flow.bannerMode(has_art)` returns `.fanart` or `.title`, and art
  always outranks text. A shipped banner is the pack's own lettering; the fallback is not a placeholder
  and must not look like one, because most packs will wear it first and some will wear it forever.

  THE RECIPE IS THE MEDIA PLAYER'S, CARRIED OVER RATHER THAN INVENTED (kmedia `Player.drawTitle`):
    art      CONTAIN, never crop — a studio's lettering is the object; a banner that clips it has
             thrown the title away to fit a box. Centred in the band, 0.98 alpha.
    fallback tracked caps (0.10 em) in the house sans, the subtitle halo under EVERY glyph, size 0.62
             of the band's height, clamped to 0.92 of the band's width with an 18 px floor, centred.
  Those four numbers live in `flow.TitleType` with `flow.titleSize()` between them. THE PLAIN SANS IS NOT
  TO BE PORTED (Barticus, 2026-12-10: "yes dont port the sans today"): the media player's un-tracked
  painted name is to be REPLACED by the house title, not joined by it. One fallback in the whole house,
  and it is the nice one. The only things that may stand over it are a text pack (the item's own words)
  or a shipped banner — `flow.titleSource()` is the whole ladder and there is no fourth rung.

  Banners are a PRODUCTION concern: a pack ships its banner art in a known folder beside its data, and
  the library reads it if it is there. Until then the fallback is the product's face, which is why it
  gets this much care.

## 6e. TITLE RETRIEVAL: WHOSE TITLE IS THIS? (wrongness is illegal, absence is legal)

  Barticus, 2026-12-10: "the maing thing is 'XXX movie doesnt show over bluey for the kids' ... so get
  title retreaval correct EVERY time & you are already doing that from what i have seen in the movies
  already ... so that is what to copy & remove anything we dont want going forward".

  So `titles.zig` is kmedia's film-art matching, carried over whole. An item's title and its art belong to
  THAT item: `<stem>-logo.png`, `-clearart.png`, `-banner.png`, `-title.png`. TWO PASSES, exact normalised
  first (case, separators and a parenthesised year removed — this is the pass that survives the library
  naming a thing with dots while its art uses spaces, and the pass that finds a word the art keeps whole),
  then prefix on the original name where the byte after the prefix must be a separator, so a longer
  sibling can never match a shorter title. If neither pass matches, the answer is NULL and the house title
  draws. Absence is legal. Wrongness is not: an item with no art of its own must never borrow a
  neighbour's, which is the one rule every test in that file defends.

  A TEXT PACK is `<stem>-title.txt`, the item's own words, drawn in the house type — the middle rung.

  AND NOTHING ELSE MAY DRAW A TITLE. There is no second, plainer path left in the painter: the ladder in
  `flow.titleSource()` is banner > pack_text > house, one fallback, one recipe. Titles are UTF-8 and are
  walked by CHARACTER — a byte-wise walk put cairo's context into an error state on a middle dot, and a
  title that silently fails to paint is worse than a plain one.

## 6d. ONE FLOW, MANY SURFACES (why this is the branding)

  Barticus, 2026-12-10: one library and two players — player one is the plain player, player two is the
  games' info page that adds the KG widgets and carries an extra job of its own — "and it is a great
  design to have flow through other apps too, if we ever do a market place ... our online shop, our
  website should also have the same flow, pills, pillsBars & libraries/players for samples ... it
  becomes the branding by itself, and it is only because it is USEFUL, not just for looks like most
  other websites & apps".

  So the flow is not a games feature: it is the house's one shape for "a shelf of things, one of them
  open, one of them playing", and every surface that sells something reuses it. Anything added here must
  stay reusable by a player, a marketplace and a website sample shelf — which is why the geometry lives
  in flow.zig (pure, no display) and the type recipe lives in one struct rather than in each app.

## 7. THE FRAME'S LIGHTS RUN IN EVERY CFC STAGE

  The CFC'd tile wears its moving heads at ALL stages — library, info and playing — because the frame is
  the house's "you are here" language, not a transition effect. AND THE FRAME IS THE CAGE, not the
  tile's outline: it encloses the banner, the gap and the tile as ONE object — "the balls/light can go
  around both the title & the tile with the same motion as now ... just filling the whole empty space,
  keeping the same gaps between tiles always" — so the empty space between the banner and the tile is
  INSIDE the frame rather than a hole beside it, and the gaps on the wall are still measured
  tile-to-tile, so a banner arriving on the focus never shoves its neighbours. The motion is already locked
  (styles law 2026-12-04) and is not re-invented here: TWO heads half a lap apart, a lap of FIVE
  seconds, heads visibly larger than the idle studs, a lit coast between the moving parts, and a frame
  that brightens from a floor so it is never invisible. Numbers live in `flow.frame`.

## 8. THE WIDGETS GO LIVE ON THE INFO PAGE AND THEN HOLD STILL

  Landing on the info page lights every KG widget AT ONCE — that is where the player decides, so that is
  where the numbers must already be true. From info page to playing the widgets DO NOT MOVE: the tile is
  the only thing that grows. (Media is the exception he named: there the widgets do go when playback
  starts. Games: they stay.) The peek under the Play pill is a slice of the app's own surface, so it can
  never be a drawn placeholder — which is why the games' own bar has to exist before that peek can be
  believed.

## 9. WHAT IS NOT BUILT YET, AND IT IS MOST OF IT

  No library, no info page, no expansion, no widgets in the games tree: this ruling is a FOUNDATION, not
  a refactor. kmedia is the precedent (Wall → info → Expansion.zig → player, one mode-based key
  dispatch) and the shape is ported, not invented. Order of build: the CFC'd tile (his call — everything
  else depends on its seat) → the wall and the walk → the info page → the growth → the machine takeover.

## 10. ACCEPTANCE

  (a) a left during a growth lands on the info page with the same tile in the same seat, and the machine
      received nothing;
  (b) the library and the info page render the tile at identical rects — proven by ONE function, not by
      comparing two screenshots;
  (c) up from the library reaches kidulHome and stops;
  (d) full screen is the only handoff, and exit is the only reverse;
  (e) the widgets are live on arrival at the info page and do not move between info and playing.
