# THE GAMES LANDING — the wall behind Play

Barticus, 2026-12-10, in the room. Frozen before any code, as the house does.

> "from the usersHomes & Play button with the pillsBar in the bottom peek landing ... when it is down
> too >>> what is the landing ??? >>> I am thinking to have your eyes & the kwidgets in the top 1/3 &
> the 'types of game on the pillsBar' so 5 types & under every type is actually 'all games get
> presented like the media player on tiles CFC'd >>> so each game gets fanArt & that displays the same
> as the media player >>> & when clicked on >>> it opens on the landing of that game >>> & we try to
> keep the kwidgets 'in the games' so where possible we add the kwidgets 'weather & Time/networkTray' &
> the same as the browsers theory where the kwidgets & your face stay as long as they can through
> walking the flow & eventually your eyes go & then the kwidgets next >>> so an exact mirror of the
> media players 'tiles & walls & topbar CFC'd on landing' >>> & we need some fanArt for each of our
> games to display on the tiles >>> same numbers >>> 5 across & 1 cfc'd & peeks of the top & bottom
> rows >>> & all the exact same movements 'hardstops' etc"

And, settled the same session:

- A tile opens THE GAME'S OWN LANDING — fanArt, that game's pill bar, a Start seat. The kwidgets and
  the face are alive there; the face dims out first.
- The five pills are `Reels · Table · Board · Arcade · Kids`. No "All" seat.

## 1. What the landing is

Play is the fifth door on the usersBar (`Ai · Browser · Log In · Media Player · Play`). Pressing it
lands on THE GAMES WALL: the house's pair and face in the top band, a five-seat pills bar holding the
game TYPES, and under the focused type every game of that type as a tile — the media player's wall,
and nothing about it invented twice.

Play is a no-op today and no games shell exists. This landing is the SHELL APP's landing: one app
behind the door, which casts games as carts. The reels machine already built is cart number one.

## 2. Ownership — the band is the house's

The top band belongs to the COMPOSITOR on any surface that declares an `at_home`. The shell reserves
the band and decides nothing else: no title, no banner, no logo there. One `kwidgets.paintPair`, one
`eyes.drawFaceBobPi`, one placement law. An app that vendors a copy of the pair is out of the pack.

## 3. The retreat ladder — three rungs

1. GAMES LANDING — pair + face, full.
2. A GAME'S OWN LANDING — pair + face, the FACE dims out first (it is the eye leaving the room, the
   readings stay while there is anything to read).
3. THE MACHINE — the band is gone. The reels own the glass and the topper is the scene's own art.

The pair is never half-drawn: past its legibility floor it simply does not exist.

## 4. The wall — the media player's numbers, vendored

| thing | number at 1920 |
|---|---|
| tile | 307.2 x 460.8 (2:3, the favourites' width) |
| gap | 36 (the Goldilocks gap; the wall's own rhythm) |
| five across | track 1680 |
| pills bar | five seats x 307.2 x 80 (`BAR_TRACK_H`), CFC'd dead centre |
| middle band at 1080 | 1080 − pair band 300 − bar 80 − two 56 gaps = 588 |
| stack | one full row 460.8 + a 56 px sliver above and below = 572.8 (15 px spare) |

THE ARITHMETIC IS THE DESIGN: one row at full size with the rows above and below PEEKING. A wall that
shrinks tiles to show three rows is a different product; if a row cannot fit, the band gives air, not
the tile its size.

GEOMETRY IS ONE FUNCTION. `gridCell` / `focusRect` are vendored from kmedia's wall, not re-derived.
Two copies of that arithmetic is how the focus walks off centre on the day either is touched.

## 5. Movement — the media player's, exactly

- `←/→` walk one ROW and HARD STOP at its ends; never wrap into the next row.
- `↑/↓` change row and set the column to `cols / 2` — never carry an offset across rows. A short last
  row clamps to its own last cell.
- The focus does not travel; the content comes to it. The focused tile lands on ONE fixed rect; every
  other row sits at its grid home, offset 0, so a row you leave snaps back.
- The focus frame is FURNITURE: painted once, at the still point, after every tile, and never by a
  tile's own painter. It is always visible — its grow-in starts from a floor, never from zero.
- `←/→` ON THE BAR moves the highlight only; the bar never travels. `↓` from the bar enters the wall;
  `↑` at the wall's top row returns to the bar; `Esc` walks back out to the usersHome.

## 6. The tiles — fanArt is a manifest field

Every game declares its fanArt in its pack manifest: transparent background, the game's word as the
"logo" — the TV fan-art format already law for card art. The tile is the art CONTAIN-fitted into the
2:3 matte.

NO FANART, NO TILE. The wall never draws a placeholder card: an empty tile reads as an empty library,
which is a lie about the product. A game with art coming is not on the wall yet — it is on the build
list.

## 7. The five types

`Reels · Table · Board · Arcade · Kids`

- Reels — the pokies; the machine in `work/W13-surface` is the first.
- Table — cards: blackjack, poker; W1-cards already holds the standard deck.
- Board — chess, Go; W10-turn proved both, braille included.
- Arcade — reflex and action.
- Kids — letters, numbers, the KSD mission: free for kids to hack.

Rejected: "All" (five is the ceiling and All spends a genre duplicating the other four); "Net /
Multiplayer" (a MODE, not a genre — it is a badge on a tile); "New" (a date, not a genre).

## 8. The tile's manifest also carries a RUNNER

`cart` / `translated` / `guest` (`docs/law/runner-and-store.md`). The wall never branches on it: a
translated old title and a Games Division title are the same tile on the same row, wearing the same
CFC. Ownership is a badge on the tile — never a second screen.

## 9. Not in this law

- No code, no app registration, no fanArt yet. This law is the shape; the shell app is the next
  docket.
- Nothing here changes the machine's own screen law (`game-screen-lock.md`), the controls bar, the
  sound or the money.

---

## AMENDMENT 2026-12-15 — THE WALL GOES LANDSCAPE, AND SHOWS 25

Barticus: "we need to go FULL landscape on our libraries/Galleries ... 3 FULL rows of tiles & 2 x 1/2
tiles at the top & bottom -> a full 15 tiles on the TV & the peeks of the 'next 5 top & bottom' ... a
total of 25 tiles can be seen from the TV ... ALL the tiles landscaped with even gaps like they are now
& ALL the movements the same as they are now ... the bottom row will tap out CFC'd & hard stop".

WHAT IT COSTS, IN THE SAME ARITHMETIC AS §4 (at 1920, track 1680, gap 36, tile width 307.2):

  tiles landscape 16:9 -> h 172.8
    3 full rows            518.4
    2 half rows (peeks)    172.8
    4 gaps                  144.0
    the wall needs         835.2

  the middle band is 588 (1080 - pair 300 - bar 80 - two 56 gaps). 835.2 does not fit in 588.

  SO THE PAIR BAND YIELDS ON THE GALLERY. With the band gone the middle is 888 and the wall takes 835.2
  with 53 px of air. A 50 px strip would technically fit (838) but §3 already rules the pair is never
  half-drawn, and the widgets belong on the peek band's own wallpaper, not in a slot too short to read
  them.

  AMENDED: on the GAMES ROOM the top band is the wall's, not the pair's. The kwidgets live in the top
  peek. The machine keeps its own rung (§3 rung 3) and its own band the day a game owns the glass.

THAT IS A LAW CHANGE, NOT A TASTE: §4's "a wall that shrinks tiles to show three rows is a different
product" is answered by not shrinking anything — the tile keeps 307.2 and the rows keep their 172.8. The
band gave the air, exactly as §4 said it should.
