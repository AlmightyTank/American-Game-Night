# Development roadmap — v0.0A

Sequential delivery, not a deadline estimate. Complete a slice, review its acceptance evidence, then move to the next. Initial empty repository is bootstrapped on main by v0.0A. Subsequent slices use dedicated branches and pull requests; CI is introduced in v0.0D. No deployment or public release without owner approval.

| Slice | Deliverable | Acceptance gate |
|---|---|---|
| v0.0A | Product specification, rules inventory, roadmap, README | All four docs on main; planning only |
| v0.0B | Technical architecture | Decide engine/version, module contracts, data/save/RNG model, test strategy, platform/export matrix, device targets, online feasibility boundaries; planning only |
| v0.0C | Visual identity and asset inventory | Style guide, UI wireframes, shared component list, dimensions, asset provenance plan; no gameplay code |
| v0.0D | Repo, CI and build foundation | Pinned toolchain, minimal app shell, lint/test CI, Windows portable and Android test artifact; iOS build feasibility documented; no game rules |
| v0.1A | Main menu and game library | Guest launches offline, library/status screen, settings, navigation on touch/mouse/keyboard |
| v0.1B | Shared turn-based engine | Session/turn/actions/validation, teams and deterministic RNG; test harness with dummy rules |
| v0.1C | Reusable tabletop components | Dice, cards, dominoes, marbles/pegs, tiles, score and seat widgets; no outcome tied to animation |
| v0.1D | Profiles, settings, save/resume | Versioned persistent data, atomic save, restore and corrupt-save tests |
| v0.1E | AI framework | Legal action selection, seat-private observation, difficulty contracts, seeded simulations |
| v0.2 | Farkle | First end-to-end game, scoring fixtures, AI, pass-and-play, persistence |
| v0.3 | Ship, Captain and Crew | Reuse dice/session UI; qualification and reroll fixtures |
| v0.4 | Shut the Box | Solo and local competition, tile subset legality and scoring |
| v0.5 | Wahoo | Board topology, legal moves, captures, home paths, AI and optional team variant |
| v0.6 | Pegs and Jokers | Card moves, hidden hands, partnership mechanics, team completion |
| v0.7 | Texas 42 | Domino tricks, bids, trump, scoring, team play, hidden information |
| v0.8 | Pitch | Card tricks, bidding and setback, individual/partner modes, private hands |
| v0.9 | Online multiplayer | Authoritative room service and clients, privacy, reconnect, cross-platform testing; owner approves hosting before provision |
| v1.0 | Polish and release | Seven games, tested device builds, documented rules, security/accessibility and licensing gates, owner sign-off |

## Repeatable game milestone pattern
For versions v0.2–v0.8, use suffixes:
- A — Complete rules contract and fixtures, select and freeze baseline.
- B — Pure rules/state/action implementation; seeded simulations.
- C — Playable 2D game UI, tutorial, score and results using shared components.
- D — AI, local multiplayer, save/resume; integration tests.
- E — Rule variations, regression, accessibility and platform acceptance. Unsupported variants may be explicitly deferred without blocking a complete baseline.

Do not code later game milestones before their A slice. Do not implement the same subsystem twice if a shared component suffices. Each game must be independently registered and may not require a modification to another game's logic.

## Online and release slices
v0.9A: protocol, threat model, room lifecycle and budget proposal; no infrastructure purchase. v0.9B: authoritative room/turn engine and compatibility. v0.9C: private invites and reconnect, timeout policies. v0.9D: public casual matchmaking only if population and cost feasibility approved; privacy and abuse protections. v0.9E: two-platform integration, simulated load against approved target, staging and recovery rehearsal. Ranked play is deferred.

v1.0A: whole-collection regression and rule verification. v1.0B: accessibility/performance and device testing. v1.0C: asset/license/brand/store/privacy review, signed release artifacts and release notes. v1.0D: owner-approved release. Failed platform signing or online security gates are blockers for those release claims, not reasons to bypass tests.

## Definition of done per implementation slice
1. Inspect current main, confirm prerequisite merged, branch from verified commit.
2. Implement only slice scope; update affected docs and rules IDs.
3. Test locally where feasible, add regression fixtures and run required CI checks. Report tests not actually executed.
4. Open PR with summary, acceptance evidence, changed files, known limitations and next slice.
5. Merge only after required checks pass and merge authorization is established; no auto-merge configured by v0.0A. Do not assume approval from CI alone. Failed checks block advancement.
6. Confirm merged main, no unresolved critical/high issues and no out-of-scope changes. Never claim playable artifacts without testing or availability evidence.

## v0.0A acceptance checklist
- [x] Define audience, boundaries, seven-game inventory, modes, shared requirements, platform targets and proposed monetization in PRODUCT_SPEC.
- [x] Select launch baselines and note regional alternatives/source links in RULESETS; complete per-game contracts deferred explicitly.
- [x] Define ordered development slices and release gates in ROADMAP.
- [x] Initialize README navigation and planning status.
- [x] Exclude gameplay code, engine/CI setup and deployment from this slice.
- [ ] Owner review and approval to proceed to v0.0B (not a blocker to committing the planning draft).

Technical decisions, asset inventory, exact rule contracts, pricing, trademark/license clearance, hosting cost and store signing remain open. No CI or game tests exist yet. Next: v0.0B.
