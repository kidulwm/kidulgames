# THE MONEY LINE — where Kpokes stops being a game (2026-12-09, CEO ruling under owner instruction)

    Barticus, on the same day: "no money involved 'just logic'" ... and then: "after she bought some
     crypto & stored it on the key in their pocket". Both are true at different times, and the gap
     between them is a licence. This file is the line.

## 0a. RENAMED 2026-12-13 — the rails are four, and this section's "KCoin" is a KTOKEN

  The play unit of the local game is a **KTOKEN** (CURRENCY.md). **KCOIN** is now reserved for the
  production value coin that does not exist yet; **KCHIP** is the Kasino's play unit; and the
  HandWallet's number is **SHOW CREDIT**, which is not a currency at all — it is a scoreboard that is
  100% non-stakable and buys nothing. Read every `KCoin`/`Koin` below as KTOKEN.

## 1. v0 — NO MONEY. NO ASSET. NO EXCEPTION.

  A KCoin is a scoreboard. It resets daily, it cannot be bought, it cannot be sold, it cannot be
  transferred to another key, and it has no value in any currency or token. There is no purchase
  API in the codebase — not disabled, not feature-flagged: absent. Nothing in v0 needs a licence
  because nothing is being staked.

## 2. THE MOMENT IT BECOMES GAMBLING

  It becomes gambling the frame a player stakes something of value and can win something of value.
  That is true whether the value is a banknote or a cryptocurrency. The payment rail is irrelevant
  to the definition — "avoid the card networks' 25c" is a FEE strategy, not a legal one, and a
  crypto stake does not escape the Act, the machine-approval regime, or AML/CTF.

  Therefore, in Australia, the moment KCoin has a fiat or crypto value IN and OUT:
    * it needs a gaming licence for the venue class it sits in, and the machine needs approval;
    * the maths needs certification by an approved testing house (W3 names them);
    * it comes under AML/CTF obligations as a gambling operator and as a crypto-accepting business;
    * harm-minimisation obligations attach: the state self-exclusion register, pre-commit limits,
      breaks, and the advertising rules;
    * a residential aged-care facility is almost certainly not a lawful gaming venue — that has to
      be checked state by state (W3 is on it) and it is very likely a hard no.

  None of that is a reason to stop designing. It is a reason to build v0 so clean that the legal
  version, if it is ever wanted, is a licence and a maths certificate away — not a rewrite.

## 3. THE POCKET KEY SPENDS; THE DRAW KEY RE-ROOTS

  This resolves the tension with docs/law/two-keys.md (kidulkey) rather than breaking it:
    * the TAP key in her pocket may SPEND — small, daily, her own allowance — because ease is its
      whole purpose and losing it is a list edit;
    * the STORED key in the draw holds the value ROOT, and no spending credential can move value
      to another holder without it. A stranger who lifts the pocket key gets the allowance, not
      the balance.
  Any future real version must keep that split or it fails the two-key law.

## 4. WHAT A WORKER MAY BUILD

  v0 only: the game, the maths, the token wallet with no value, the audit line. A worker who adds
  a purchase path, a cash-out path, a value transfer, or a chain integration has left its docket
  and its work is rejected — no argument, no exceptions.

## 5. WHAT ONLY BARTICUS MAY DECIDE

  Whether Kpokes ever stakes real value. Not a worker, not the CEO, not a partner, not a venue.
  If he ever says yes, this file gets replaced by a licensed-operator design with a regulator's
  name at the top — and it will cost a lot more than 25 cents a transaction.

## 6. THE BANK NEVER EMPTIES (Barticus, 2026-12-17) — LOCKED, and it is the FIRST rule

  "the main thing is the user has fun -> & if that means the jackpots go off a bit too often, then that is
  ok 'were not trying to stockpile cash' ... BUT the only absolute is to never run out of tokes -> so as
  long as the 'bank stays ok' at all times -> we can hand out plenty of wins 'especially at the start'"

**The absolute is the bank, not the margin.** Every other number in this file — the 95%, the RTP band, the
pool contribution, the volatility — is a dial. The floor is not: a machine is never left unplayable for want
of play money, because a machine that cannot be played is a machine that cannot be fun.

**How it is built** (`loop.Machine.bank_floor`, `--floor N`, 0 = off):

- a press that would be refused because the till is short first FILLS the till to the floor from the
  session's mint (KIDULCHAIN § the session journal — play money, not a claim on anything);
- **every fill is counted** — `stats.topups` and `stats.topup_credits`, and the ledger identity carries the
  mint as a term: `credits + staked == start + won + minted`. An unlogged mint is the one thing the Emerald
  Mint may never do (EMERALD-MINT § 9). With the floor off the term is zero and this is the old identity;
- the script path prints the fills ("the mint: N fill(s) to the floor, M KTOKENS minted"), so a filled till
  is never a silent one;
- tests: `THE BANK NEVER EMPTIES` (0 in the till + a floor -> the press goes through, one fill, counted;
  floor 0 -> broke stays broke and nothing is minted).

**The compliance build is the same code with the floor off.** There, the floor is the OPERATOR's reserve and
the fills are auditable entries in the machine's own log — the mechanic is identical, only the accountant
changes. Nothing in this rule depends on us being the house.

**"Plenty of wins, especially at the start"** is a real dial and it lives in the maths, not in a mood: the
welcome band (a bounded, published boost over the first N spins of a session) may only be funded from the
pool reserve and the till, never by borrowing from a later player, and it is capped at the machine's
published maximum. A boost that cannot be paid for is not generosity, it is a promise that will break.
