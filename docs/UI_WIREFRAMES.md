# Interface wireframes — v0.0C
Low-fidelity original layout specifications, not final art or implemented scenes. All dimensions logical pixels at 1280x720 reference, excluding safe-area adjustments. Use responsive Control containers, no fixed raster screen. See VISUAL_IDENTITY.md for tokens.

## 1. Library and home
```text
+--------------------------------------------------------------------------+
| [die] AMERICAN GAME NIGHT                   [Guest] [Settings] [Exit*]  |
| Classic games. Good company.                                             |
+----------------+---------------------------------------------------------+
| Resume match > | GAME LIBRARY                         [All] [Category]  |
| Quick play     | +---------------+ +---------------+ +---------------+ |
| Local play     | |  dice  Farkle  | | Ship Captain  | | Shut the Box  | |
| How to play    | |  2–6   Dice    | | 2–6  Dice     | | 1–4  Dice     | |
| Statistics     | +---------------+ +---------------+ +---------------+ |
|                | +---------------+ +---------------+ +---------------+ |
|                | | Wahoo         | | Pegs & Jokers | | Texas 42      | |
|                | +---------------+ +---------------+ +---------------+ |
|                | +---------------+                                      |
|                | | Pitch         |                                      |
|                | +---------------+                                      |
+----------------+---------------------------------------------------------+
| Offline ready                        Version / notices / accessibility  |
+--------------------------------------------------------------------------+
```
Header 80; footer 48; body 592; rail 224; content flex. 24 padding, 16 gaps, tile approximately 300x156 at reference; scroll when content exceeds viewport. Tiles composed from shared pieces and labels; display Unavailable until module genuinely playable. No promotional store or account blocking screen. Exit only where platform appropriate. Resume disabled with reason when no valid save.
Compact mode: top row logo, guest and settings, horizontal mode tabs or dropdown instead of rail; 2-column cards, vertical scroll; one column at large text if necessary. Focus order header -> mode -> tiles -> footer; remember last selection on return.

## 2. Setup and tutorial
```text
+--------------------------------------------------------------------------+
| [Back]   FARKLE                          [Rules] [Accessibility]        |
+-------------------------------------+------------------------------------+
| Mode: Quick play / Local / Practice | Rules preview                      |
| Preset: Classic 10,000              | Objective and scoring summary      |
| Seats: [-]  3  [+]                 | Examples and differences           |
| S1 Guest      Human                 | Scrollable complete rule sheet      |
| S2 Player 2   AI standard           |                                    |
| S3 Player 3   AI easy               |                                    |
| [House options]                     |                                    |
+-------------------------------------+------------------------------------+
| [Cancel]                           [Start match]                         |
+--------------------------------------------------------------------------+
```
Two columns roughly 54/46, header 64/footer 80; seat rows at least 56 high. Only legal seat/team/options shown. Changes update preview; never allow incompatible preset or silent substitution. Explicit unavailable variants. Compact screens stack configuration and rules in tabs with persistent Start/Back footer. Tutorial uses one instruction and one example at a time, with Next/Back/Skip and full rule sheet; practice hints optional.

## 3. Shared tabletop shell
```text
+--------------------------------------------------------------------------+
| [Pause] Farkle / Classic            S2 — YOUR TURN         [Help]       |
+--------------------------------------------------------------------------+
| S1 Alex 2500      S2 YOU 3100     S3 AI 1600         S4 AI 900            |
+---------------------------------------------------------+----------------+
|                                                         | SCORE          |
|           MAIN PLAY SURFACE                             | Bank 3100      |
|           [  shared game layout  ]                      | Turn +550      |
|                                                         | [Breakdown]    |
|                                                         | Recent events  |
+---------------------------------------------------------+----------------+
| [Context instruction]               [Legal action] [Other legal action] |
+--------------------------------------------------------------------------+
```
Header 64, seat strip 72–96, action footer 88–104, side score/log 240–272, remaining flexible center. Main table min goal 640x360 at reference; prioritize game controls over log and trim. Four seats fit one row, six use compact labeled cards or scroll/focus without hiding active seat. Two/three seats expand. Active seat indicated by text and outline. Score/log becomes drawer in compact layouts; key score and turn always visible. Action bar wraps or uses scroll/picker, never shrinks text or hides only legal action. Pass-and-play handoff and pause cover private surfaces completely.

## 4. Seven game-specific surfaces
All share header, seat strip, score, action bar, settings and result flow; examples are schematic and do not define rules.
```text
FARKLE                        SHIP CAPTAIN AND CREW
Rolled: [1][5][3][3][3][2]    Qualified: [6] [5] [4]
Selected: [1] [5]             Cargo: [3] [2]   Rolls left: 1
Turn points / Banked          Lock markers / cargo score
[Select] [Roll] [Bank]        [Roll remaining] [Keep cargo]

SHUT THE BOX                  WAHOO
Open: [1][2][3][4][5]         [S1 START]  o-o-o  [S2 START]
      [6][7][8][9]            o        HOME       o
Roll: [3][5]                  o   (graph view)    o
Selected total: 8             [S4 START]  o-o-o  [S3 START]
[Close selected]              [Roll] [Choose legal marble]

PEGS AND JOKERS               TEXAS 42
Partner / team labels         Public trick + trump / bid / marks
       race graph             [seat 1 tile] [seat 2 tile]
Start / home zones            [seat 4 tile] [seat 3 tile]
Your hand: [A][7][8][J]       Your hand: [2|4] [3|6] ... 
[Play card] [Choose path]     [Bid/Pass] or [Play tile]

PITCH
Public trick + bid / trump / team score
[seat 1 card] [seat 2 card] [seat 3 card] [seat 4 if applicable]
Your hand: [A♠][4♥][J♣] ...
[Bid/Pass] or [Play card]
```
Dice faces 72 logical px (56 compact) with at least 48 interactive area. Selected values show outline, lock or check, plus score feedback. Shut the Box tiles 64x88 with closed mark and number; selected-sum feedback. Race boards fit logical graph to safe play rectangle; original topology only after game A rules contract, not inferred from diagram. Use zoom or explicit legal move selector if nodes are too close; seat home/start labels and patterns, legal target ring plus textual move. Pegs and Jokers card hand occupies bottom table region, 72x104 logical card minimum target display where feasible, tap or action list alternative; split choices and confirmations use focused panel.
Texas 42 dominoes 100x50 logical display, with bid panel when relevant, rotate for layout only. Pitch shares card component, center trick and public trump indicator. Only currently authorized hand appears; other seats display counts only when rules permit. Partner hands never exposed. No real-money chips.

## 5. Privacy, results and settings
```text
PRIVATE HANDOFF (opaque full screen)       RESULTS
+----------------------------------+      +--------------------------------+
| Pass device to S3 — Jordan       |      | Match complete                 |
| Previous hand is hidden.         |      | Winner: S2 / Team A / Tie       |
| [Reveal my hand]  [Pause]         |      | Score table + scoring reasons  |
+----------------------------------+      | [Rematch] [Library] [Details]  |
                                          +--------------------------------+
```
Before handoff, remove old hand from scene, tooltip, focus, accessibility labels, animation and move-log projection; reveal next only after confirmation. Pause/resume and errors cannot expose hand. Screen is social privacy, not secrecy against device owner. Results show correct rule preset and scores, ties, rematch with same config or library; no gambling imagery. Error state displays recoverable save error with Retry/Exit; never reroll or consume action while saving fails.
Settings: Audio (music/SFX sliders and mute), Accessibility (text scale 100/125/150%, contrast, reduce motion/skip), Input (keyboard/touch hints), local data (profile, notices); online settings only once v0.9 implemented. Back and visible focus; no nested modal traps.

## 6. Responsive validation matrix
| Reference | Layout behavior |
|---|---|
| 1280x720 / 16:9 | Full rail/grid, seat strip, score/log panel |
| 1920x1080 / 16:9 | Scale reference and cap text line length; no extra features |
| 1440x720 / 2:1 and 1600x720 / 20:9 | Center table, safe side gutters; avoid stretching pieces |
| 960x720 / 4:3 | Two columns, collapsed rail, score drawer |
| 800x360 and 960x432 compact landscape | Responsive layout with actual physical touch checks; scroll/picker for large hands/boards, no tiny targets |
| All sizes at 125%/150% text | Wrap/reflow, focus scroll, no clipped key scores or actions |

Logical scaling alone cannot guarantee 48 dp physical hit targets; test device density and safe-area mapping, adjust containers before release. Portrait deferred. No keyboard-only action, mandatory drag or hover-only info. Device rotation/background preserves committed state, hides private hands until authorized reveal.
Acceptance in implementation: capture each screen on representative desktop/tablet/phone; test all seat counts, long names, score extremes, disabled actions, text scale, color-blind indicators, keyboard focus, touch target sizes, handoff privacy and offline resume. These wireframes are planning artifacts, not screenshot evidence.
