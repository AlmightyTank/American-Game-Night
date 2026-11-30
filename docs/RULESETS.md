# Ruleset inventory — v0.0A

This document selects proposed launch baselines and regional variants. It is not a complete executable rulebook; each game milestone begins with a reviewed, versioned rule contract including worked examples, exact scoring, legal actions and exhaustive edge-case fixtures. Do not invent regional attributions. House options are explicit product choices where traditional rules vary. No variants are ranked until independently validated.

| Game | Launch preset ID (proposed) | Additional presets / options after baseline |
|---|---|---|
| Farkle | farkle.classic.v1 | 5,000 / 10,000 target, opening threshold, alternative combinations, three-farkle penalty |
| Ship, Captain and Crew | scc.cargo.v1 | best of 3/5 rounds, alternate tie policies |
| Shut the Box | stb.nine.v1 | 12-tile board, one-die threshold, round-based elimination |
| Wahoo | wahoo.classic.v1 | partnership, alternate entry rolls, center shortcut |
| Pegs and Jokers | pj.arizona.v1 | other documented regional conventions after review |
| Texas 42 | tx42.marks.v1 | points, optional special bids under separately documented presets |
| Pitch | pitch.fourpoint.v1 | five-point, ten-point (regional rules must be independently validated) |

## Farkle — 2–6
Six dice, push-your-luck. Select valid scoring dice after each throw, bank turn points or risk remaining dice; no scoring dice forfeits unbanked points and ends turn. All six scoring dice permit a fresh six-die throw (hot dice). Proposed classic scoring: single 1=100, single 5=50, three ones=1,000, three of another face=100 times face; four/five/six of a kind=1,000/2,000/3,000; straight=1,500; three pairs=1,500; two triplets=2,500; four plus pair=1,500. Proposed opening bank threshold 500, then no additional threshold. Reaching 10,000 triggers one final turn for each other player; highest total wins, ties shared. Confirm combination precedence and legal scoring subsets before implementation.
Fixtures: a dead roll, scoring-only selection, four vs three of kind, hot dice, opening threshold, final-round ordering, tie. Sources: [Farkle rules and variations](https://farkle.games/official-rules/), [BGG overview](https://boardgamegeek.com/boardgame/3181/farkle).

## Ship, Captain and Crew — 2–6
Five dice; at most three rolls per turn. Lock 6, then 5, then 4, allowing multiple qualifying dice on one throw; after completing the trio, remaining two dice are cargo. May keep cargo or reroll unlocked dice within roll limit. No completed trio = zero. Highest cargo wins round; proposed ties share win and no wagers. Default one round, optional best-of series to be specified.
Fixtures: qualifying trio in one throw; out-of-order dice; failed qualification; voluntary cargo keep; reroll limit; tie. Source: [Maximum Fun dice games](https://maximumfun.org/games/).

## Shut the Box — 1–4
Nine numbered tiles, roll two dice, close any open subset totaling roll. When tiles 7–9 are all closed, player may choose one or two dice (proposed house option); no matching subset ends turn. Remaining tiles sum to score; zero is perfect. Solo attempts or one turn per seat, lowest score wins, shared ties. No betting. Separate 12-tile and multi-round options later.
Fixtures: multiple subsets, impossible sum, one-die eligibility, tile reuse prohibited, perfect close, lowest score/tie. Source: [Shut the Box overview and variants](https://en.wikipedia.org/wiki/Shut_the_box).

## Wahoo — 2–4
Each player has four marbles. Proposed baseline: enter on 1 or 6, roll 6 for extra turn, race around shared path and into own home, exact finish; land on opponent to send marble to start. No center shortcut in baseline. Board topology, occupancy, jumping, entry collision and extra-turn/no-move handling must be verified and explicitly decided in v0.5A. First all-home player wins. Optional teams/shortcut separate.
Fixtures: blocked entry, capture, own marble collision, home isolation, overshoot, extra roll, win. Source: [Wahoo rules overview](https://en.wikipedia.org/wiki/Wahoo_(board_game)). Do not copy a commercial board layout or branding; clearance required.

## Pegs and Jokers — 4 or 6
Fixed teams, alternating seats, card-driven movement of five pegs per player around modular board. Launch baseline based on documented Arizona partnership convention. Aces/picture cards for entry, split seven, backward eight and joker interactions are central; exact deck count, hands, card action table, draw/discard order, bump targets, home paths, partner assistance and no-move handling must match the selected convention and be frozen in v0.6A. Team wins when all team pegs home.
Fixtures: each rank action, invalid split, backward move, opponent/partner bump, joker restrictions, helping partner, team win. Source: [Pagat Pegs and Jokers](https://www.pagat.com/race/pegsandjokers.html). No proprietary artwork copied.

## Texas 42 — 4, fixed partnerships
Double-six set of 28 dominoes, seven per seat; bid, choose trump, play seven tricks. Count tiles plus trick points total 42. Default marks match to seven; bid range, forced/pass-out convention, trump modes, follow-suit classification, high-bid marks and scoring all frozen from documented baseline at v0.7A. Optional points and special bid variants not mixed into marks baseline. No connecting tiles as in draw dominoes.
Fixtures: all 28 unique tiles dealt, trump classification, follow suit, double ranking, count tiles 35 plus 7 tricks, made/set bid, mark target, hidden-hand information.
Sources: [Pagat Texas 42](https://www.pagat.com/domino/trick/42.html), [points rules](https://www.pagat.com/domino/trick/texas42.html).

## Pitch (Setback) — 3 or 4
Standard 52-card deck; six cards per player, bid on high/low/jack/game points, winning bidder establishes trump; failed bid sets bidder back. Three-seat cutthroat and four-seat partnership versions are separate compatible seat modes of the four-point family; target 11 proposed. Exact bidding minimum/maximum, dealer options, trump/follow-suit exception, game-point ties, missing jack and end-game precedence must be frozen at v0.8A. Five- and ten-point variants deferred until researched.
Fixtures: legal bid and forced dealer, trump setting, legal plays, each scoring point, set bidder, ties, team result, private hand isolation. Source: [Pagat Pitch](https://www.pagat.com/allfours/pitch.html).

## Rules quality gate
For every shipped preset: stable ID/version; original-language documentation; source and product deviations; setup, turn order, action legality, scoring, tie/end conditions, pass/disconnect and AI information rules; worked examples; deterministic fixtures; no unsupported options shown in setup. Existing saves retain version or fail gracefully; never silently substitute another preset. Regional names are used only where source-supported. Source links are research references, not permissions or copied rulebooks. Brand and intellectual property review remains open.
