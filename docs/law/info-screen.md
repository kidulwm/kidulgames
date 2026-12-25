# LAW — THE INFORMATION SCREEN (games use the house's page, not a new one)

LOCKED 2026-12-10 (Barticus, in the room). This borrows the NAME and the GRAMMAR from
`KidulWM/docs/law/info-screen.md` — the page the media lane already locked — and applies it to
KidulGames. One page, one grammar, every front-end: a title is never "opened" straight into its
content; it lands on its information screen, and the content arrives by dwell.

His words, which are the spec:

> "any game settings can be on a 'what is the page we got half way building 'between the press on the
> media tile & playing?' we have a name for it BUT the same 'opening page' or whatever it is 'we can do
> the same for the games' when they open 'they open CFC'd on the focused landscaped tile' & as the
> focused tile should already be landscaped the landing or opening page start with the media's details
> & setting can go there >>>> we had spoken about the songs 'auto playing BUT focused on a pillsBAR
> that moves to lyrics for karaoke or music videos etc >>>> what ever that page is called 'we do the
> same for when a game opens' show the games details around the focused landscaped tile 'that auto
> expands to full screen after a set amount of time' unless the pills are moved --> then it follows the
> pills"

THE NAME IS THE INFORMATION SCREEN. It is already law in `KidulWM/docs/law/info-screen.md`; a game's
opening page is that page, with a game on it. Never invent a second name for it — the house has one.

## 1. A GAME OPENS ON ITS INFORMATION SCREEN, NOT ON THE MACHINE

- The game lands CFC'd on its own LANDSCAPE TILE, already landscaped (a game is a landscape thing; the
  tile is drawn landscape from the first frame, never turned).
- The game's DETAILS surround the tile — the pack's name, its line count, its top prize, its RTP —
  and its SETTINGS live there too (self-limits; the per-game music and speed are ours, not the
  player's dial — CONTROLS-BAR.md fifth ruling §6).
- THE PILLS ARE THERE, in the house pill bar, and they are the page's grammar: moving them is moving
  the focus, and the focus is what says you are still choosing.

## 2. THE DWELL — the tile expands itself, and any pill cancels it

- After THE DWELL the landscape tile AUTO-EXPANDS to full screen: the machine appears, exactly as a
  film's picture appears from its information screen.
- THE DWELL IS TWO SECONDS — the house constant from `info-screen.md` §7.1 ("go 2 seconds for starters
  & we can adjust it later"). One number, one place. A game may not invent its own.
- ANY PILL MOVE CANCELS THE DWELL. The pill wins the moment it is touched: the pills then lead and the
  expansion waits until the pills are rested (the dwell restarts from rest). A player reading the
  details is never thrown into a spin.
- The same grammar as music: "a song auto plays BUT focus is on a pillsBar that moves to lyrics for
  karaoke or music videos". A song's page is its information screen; a game's page is its information
  screen; both auto-advance and both yield to the pills.

## 3. WHAT LIVES ON THE PAGE, AND WHAT NEVER DOES

  ON THE PAGE
    - the pack's details, around the landscape tile
    - the pack's SETTINGS (self-limits; per-game music choice; nothing else the player may move)
  OFF THE PAGE (and off the bar)
    - a volume control: ksound owns loudness, the remote owns ksound (SOUNDS.md amendment a)
    - a speed dial: per-game speed is ours, part of the feel (CONTROLS-BAR.md fifth ruling §6)
    - a playlist or a music library: personal playlists live in the MEDIA PLAYER (SOUNDS.md b)

## 4. ACCEPTANCE

  (a) opening a game lands on the information screen, CFC'd on a landscape tile, with the pills drawn;
  (b) the details and the settings are on that page, around the tile;
  (c) after two seconds of rest the tile expands to full screen and the machine appears;
  (d) any pill move before that moment cancels the expansion, and it restarts from rest;
  (e) no volume control, no speed dial, no playlist is reachable from the page;
  (f) the page is called THE INFORMATION SCREEN in code, in law and in speech — one name.
