# Visual identity — v0.0C
Date: 2026-11-29 | Planning and art direction only; no production art or gameplay implemented.
Baseline: merged PR #1, main commit 3a3444a5af45cfb8cdc78b878d5bc346c4b7f220.
See [wireframes](UI_WIREFRAMES.md) and [asset inventory](ASSET_INVENTORY.md).

## 1. Creative direction
Working title: American Game Night. Tagline: Classic games. Good company.
Original concept: a family tabletop, warm walnut edges, deep forest felt, cream cards and dice, restrained brass highlights. Familiar rather than casino-like; no slot-machine presentation, wagers, flashy jackpot animations, flags or borrowed commercial branding. Use clean flat 2D shapes with tiny shadows and a tactile material accent, not photorealism, isometric props, 3D, characters or a walkable game room. Tabletop is top-down orthographic. Keep turn information more visually prominent than decoration.
Logo brief: stacked uppercase AMERICAN / GAME NIGHT in a sturdy serif, with a slightly counterclockwise tilted rounded ivory die showing five forest pips above it; short brass lines flank the die. Tagline is optional at large sizes only. App icon is the die emblem on walnut, rounded-square presentation subject to platform masking. One-color mark uses silhouette and negative-space pips. Leave at least one pip diameter clear around emblem; no drop shadow at tiny sizes. Minimum emblem 24 logical px; wordmark 180 logical px wide; below that use emblem and accessible plain app name. No flag elements, other company marks or copied board outlines. These are original design specifications, not finished logo files or trademark clearance.

## 2. Design tokens
| Token | Hex | Use |
|---|---|---|
| walnut | #30251D | App backdrop and rail |
| panel | #423328 | Raised navigation/score panels |
| felt | #315747 | Table playfield |
| ivory | #F6E9D0 | Primary text on dark panels, card/die surfaces |
| ink | #202820 | Dark text and pips on ivory |
| brass | #C69D61 | Trim, focus ring on dark surfaces |
| burgundy | #803D42 | Secondary surface, red suit ink on ivory |
| slate_blue | #39566F | Secondary controls and blue pieces |
| muted | #CDBEA9 | Secondary text on walnut |
| legal | #A9D8AC | Legal target outline on felt |
| error | #FFD0CB | Error text on dark backgrounds |
| neutral_light | #FFFFFF | High-contrast alternate surface |

Use ink on ivory, ivory on walnut/panel/felt/slate/burgundy; muted only on dark surfaces. Brass as highlight, not small text on ivory; focus uses brass on dark and ink on ivory. Error uses text/icon plus border. Target WCAG-style 4.5:1 normal text, 3:1 large text and meaningful non-text controls; verify actual composite colors, disabled states, textures, focus/selection and scaled text before acceptance. No accessibility compliance claim from this palette alone.
Seat palette: red #803D42 (circle), blue #39566F (triangle), gold #C69D61 (diamond), green #315747 (square), violet #6D527D (star), teal #287B7D (hexagon). Use six numbered seat badges S1–S6 and repeated shape/pattern, bright contrasting piece outlines and separate team labels. Seat fill may blend into felt; outline and shape remain mandatory. Never encode ownership, legal action or team solely by hue. Hearts/diamonds use red ink; clubs/spades use ink; rank and suit symbol always displayed.

## 3. Typography and spacing
Two font roles: one readable humanist sans for body, numerals and buttons, one sturdy serif for brand/title. Proposed candidates Noto Sans Regular and Noto Serif Bold; no font downloaded or license verified in this slice. Confirm exact file/license/embedding coverage and provenance before import; use one sans fallback if size or rights prevent second family. Tabular numerals preferred for scores; no script fonts. Draw suits/pips as vector geometry instead of depending on font glyphs. English launch, support future localization with dynamic strings and at least 30% text expansion in tests.
Reference 1280x720 logical landscape; use responsive Godot Control containers, not a fixed-size bitmap. Spacing base 8, gaps 8/16/24/32, outer padding 24 desktop and 16 compact plus device safe insets. Corner radii 8 controls, 12 panels, 16 cards. Borders 2 logical px, focus/selection outline 3 logical px with offset. Type sizes at reference: brand 44, page heading 32, section 24, body 20, label 18, helper 16, score 32; compact sizes 28/22/18/16 only after readability check. Large text mode 125% and 150%, allow scroll/wrap. Target >=48 logical dp-equivalent touch area after scaling; enlarge hitboxes for small pieces or use explicit action picker. Avoid overlapping hit targets. Keyboard focus visible and predictable; never require drag.
Use 2–4 px soft shadow on raised pieces only; flat mode allowed. Keep textures low-contrast behind text, solid overlays when necessary. One static table texture plus rail is enough. No baked language, player names, scores, rules or buttons into graphics.

## 4. Component system
| Component | Visual contract |
|---|---|
| Primary/secondary button | Filled ivory/dark panel, icon optional, verb text; default/hover/pressed/focused/disabled/busy states; 48+ hit area |
| Game tile | Shared frame, composed symbol preview, name, category, seats, availability label; no separate illustrations |
| Seat card | Number + shape + name, AI/human, team, score, turn indicator; private data never here |
| Turn header | Active seat + phase/action instruction; textual and visual cue |
| Dice | Rounded ivory square, pips, selected/held outline and lock marker; no baked selected variants |
| Cards | Ivory portrait card, rank+suit corners, large center suit, abstract J/Q/K typography; back same dimensions |
| Dominoes | Ivory rounded 2:1 tile, divider, 0–6 pip groups; rotate logical orientation without changing identity |
| Race boards | Logical node graph rendered as flat holes/path, start/home areas, seat pattern; no authored commercial board trace |
| Marble/peg | Simple top-down circle/peg silhouette, seat number or patterned center, outline; game identity stored separately |
| Shut the Box tiles | Numbered rounded rectangle, visibly closed state, number retained; no duplicate open/closed texture |
| Score panel | Large tabular figures, readable labels, current turn delta, scroll for detailed breakdown |
| Action bar | Contextual legal actions only, disabled reason when appropriate; no UI-owned game state |
| Dialogs | Opaque privacy handoff, pause, error, tutorial, result; clear primary and cancel/back |
| Settings | Text scale, contrast, motion, music/SFX, input; controls labeled and persisted later |
| Log | Filtered public/seat-authorized events only; no raw state, private hand or random seed |

Render status states as composed borders, labels and vector badges. Avoid unique sprite per state, face orientation or skin. Domain projections supply visible state and actions; animations only reflect accepted outcomes.

## 5. Motion and sound
Button feedback 80–120ms, card/tile movement 120–200ms, dice presentation 250–450ms, turn emphasis <=200ms. Reduced motion uses immediate change plus static highlight; skip all animations option. No forced delays between legal actions beyond safe input gating; no physics-determined results. Sound cues short and restrained, independent volume and mute, every sound has visual equivalent. No mandatory background music or voiceover; optional music deferred. No flashing win effects or aggressive reward loops.
 
## 6. Production approach and review
1. v0.0D uses temporary plain Control theme and text title; no need to produce all assets before minimal shell/build validation.
2. v0.1A creates approved identity, shell tokens, icons and game tile templates; unimplemented games clearly marked unavailable.
3. v0.1C produces shared visual components and procedural face renderers, using asset inventory dimensions; no gameplay outcome logic in drawing.
4. Each game's A slice freezes exact rules/layout; C slice adds composition and game-specific presentation using shared assets. Board paths/seat topology may not be finalized from visual assumptions.
5. v1.0 reviews physical devices, contrast and touch targets, brand/license, signed store icon exports, memory/install budgets and provenance.
All visual choices are proposed defaults for owner review. Final logo, fonts, production textures/audio, accessibility/device test evidence and name clearance remain open. No gameplay code, Godot theme resources, actual art exports, CI or asset purchases in v0.0C.
