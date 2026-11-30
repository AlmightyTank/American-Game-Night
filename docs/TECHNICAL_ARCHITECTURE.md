# Technical architecture — v0.0B
Date: 2026-11-29 | Status: proposed architecture baseline, planning only.
Prerequisite: v0.0A main commit 1a72510e8be5355c29aad0ffe6b2faf9bb1d26e9; README, PRODUCT_SPEC, RULESETS, ROADMAP verified. No implementation, measured performance or build success claimed.

## 1. Decisions and constraints
- ADR-01: Godot 4.7.2 stable standard (non-.NET) editor, matching 4.7.2 export templates, typed GDScript, 2D Control nodes and Compatibility renderer for all targets. Avoid native extensions, C#, external physics engines and plugin dependencies for baseline. Official stable release 2026-08-18; 4.8 RC1 is a prerelease, not the baseline. Pin engine and templates to exact release and verify download provenance and checksums in v0.0D. Upgrade only in a dedicated slice with replay/save, import and export regression.
- ADR-02: modular monolith, one app and one headless-compatible rules core; no backend or mandatory network in v0.1–v0.8. UI is not the authority. No general purpose rules DSL, ECS, microservices or database for offline mode.
- ADR-03: platform-independent integer game state and actions; immutable versioned rules presets; explicit canonical encoding and versioned random streams. Game-specific legality lives exclusively in rules modules.
- ADR-04: local data via versioned JSON snapshots in Godot user://; atomic/recoverable writes; no SQLite, cloud sync, credentials or personal data requirement.
- ADR-05: future online rooms reuse the same rules core on a headless Godot authority; reliable WSS transport proposed, confirmed during v0.9A. No server procurement or accounts now.
- ADR-06: dependency-free headless test harness initially, with CI on Linux, smoke/export jobs on appropriate runners. Do not claim CI passed until actual workflows run. No framework dependency before demonstrated need.

## 2. Planned repository layout (not created in this slice)
| Path | Responsibility |
|---|---|
| app/project.godot | Godot project; created v0.0D |
| app/core/session/ | Session coordinator, seats/teams, actions, phase, revision, event envelopes, result |
| app/core/random/ | Versioned deterministic RNG, shuffle, dice and test stream |
| app/core/catalog/ | Registry and validated immutable presets |
| app/core/ai/ | Seat observation, strategy interface, scheduling |
| app/core/storage/ | Save envelope, migrations, result deduplication |
| app/core/transport/ | Local adapter; remote adapter only in v0.9 |
| app/games/<game_id>/ | Rules, state codec, observation projection, AI strategy, presets, game UI, tutorial |
| app/ui/shell/ | Library, menus, setup, settings, results, accessible navigation |
| app/ui/tabletop/ | Reusable dice/cards/dominoes/boards/score panels |
| app/assets/ | Original/licensed assets with provenance |
| app/tests/ | Headless harness, unit/fixture/integration/replay suites |
| docs/ | Specifications, rules, decisions and acceptance evidence |
| .github/workflows/ | Build/CI only from v0.0D |

Dependencies: shell/tabletop UI -> session facade -> rules interface -> concrete registered module. Rules depend only on core value contracts and injected RNG, never UI, scene tree, network, disk, platform APIs or wall clock. Game UI translates intent and renders views; it never sets a die outcome or mutates a hand. Storage/transport coordinate through application facade, not within rules. Registry constructs modules by allowlisted IDs and versions, not arbitrary paths from saves/network. No game imports another game's rules; reusable dice/shuffle/trick helpers require genuine duplication, not speculative abstractions.

## 3. Shared rules and session contracts
All contracts here are descriptive, not code. Use typed GDScript and explicit value records; avoid Godot Node references in domain state. Internal typed value records serialize into primitive arrays/maps with explicit schemas. Deep copy at trust boundaries; dictionary iteration order must not affect gameplay.

| Contract | Required behavior |
|---|---|
| GameDescriptor | stable game_id, rules versions, valid seat/team options, preset metadata, availability and factory |
| RulesConfig | ruleset_id, rules_version, allowed typed options, seat/team mapping; immutable after match begins |
| create_initial | validated config + injected random stream -> canonical state, initial events and phase |
| legal_actions | state + authorized seat -> stable ordered action descriptors or constraints (not exhaustive huge combinations); no mutation or RNG consumption |
| validate_action | state + actor + action -> typed error or legal action; checks phase, bounds, ownership and config |
| apply_action | state + legal action + working random stream -> new state, domain events, result if terminal; all-or-nothing; original state/RNG unchanged on failure |
| project_view | state + authorized viewer seat/public spectator -> detached allowlisted view, filtered events and legal actions only for active authorized seat |
| encode/decode | version-aware serialization, strict range/shape/invariants, reject unknown incompatible versions |
| result | terminal winner(s) or tie, scores, teams, completion reason; immutable once terminal |
| Strategy | choose from seat-visible observation/constraints with separate AI randomness; no access to full state |

Session fields: match_id (UUID or equivalent collision-resistant ID), game_id, ruleset_id/version, normalized config, seats and teams (stable indices, human/AI), active seat or authorized actor set, phase, round/turn counters, monotonically increasing revision, status (setup/active/completed/abandoned), canonical game state, gameplay RNG version/state, last action receipt, result and committed event history. Optional local timers are presentation only. Future authoritative system timeout actions must be explicit and deterministic, not rules reading clocks.

Action envelope: match_id, action_id (unique per match), expected_revision, actor seat (derived by trusted local controller or remote authentication), type, bounded payload. No client-supplied outcome, deck order, score, RNG or actor privilege. Reject stale revision, wrong actor, wrong match/phase, unknown action, oversized/malformed payload, terminal action; rejection changes neither state nor random stream. Accepted action increments revision once, including extra turns; an action may produce multiple events. Duplicate action ID with same actor and payload returns existing receipt without reapplying; differing payload rejects. Local UI disables repeated taps while processing; domain validation still required. Future remote receipts scoped by room/seat and bounded by documented retention window.

Flow: setup -> active session -> commit action -> save snapshot/event boundary -> publish projected view and events -> next legal actor or complete -> idempotent history update. Animation never advances domain state. On accepted action, stage candidate state/RNG and snapshot, persist durable generation before announcing commit; on save failure retain last committed state, show retry/exit and never silently reroll. A crash before durable commit restores previous generation; a crash after durable commit restores accepted revision without duplicate result. Save after every accepted action, including intra-turn decisions (stronger than turn-boundary requirement). Explicit bounded internal transitions handle forced skips and zero-action phases; no recursion or arbitrary wall-time based outcome. Each module defines legal terminal/tie behavior and simulation max steps with a diagnostic fail, never forced victory.

## 4. Game module differences
| Module | Domain-specific state and actions | Reused components |
|---|---|---|
| Farkle | dice IDs/faces, remaining, bank/turn points, final round; roll/select/bank | dice, scoring, session |
| Ship Captain and Crew | ordered qualification, locked dice, rolls remaining, cargo; roll/keep | dice, session |
| Shut the Box | open tile bitset, roll, legal subsets, score; choose dice count/roll/close | dice, tiles, score |
| Wahoo | logical graph/node occupancy, home/start, roll and bonus turn; roll/move | dice, race board, pieces |
| Pegs and Jokers | graph, multiple card decks, hand/discard, partnership, split movement; play card + move plan | race board, cards, teams |
| Texas 42 | unique domino IDs, hands, auction, trump, tricks, marks; bid/pass/play | dominoes, trick table, teams |
| Pitch | unique card IDs, hands, auction, trump, trick/scoring; bid/pass/play | cards, trick table, teams |

Rule details remain owned by each game's A slice; this table is not a rulebook. Board topology uses stable logical node IDs and edges, not sprite coordinates. Card/domino identity is separate from visual face and includes copy index if multiple decks. Do not use a shared generic trick ranking before Texas 42/Pitch rules justify it.

## 5. Deterministic randomness
Godot RNG implementation is not a cross-version contract. Define our own small versioned non-cryptographic offline algorithm (agn_rng_v1) and golden vectors in v0.1B. Selected baseline: Park–Miller MINSTD multiplier 48271, modulus 2147483647, valid state 1..2147483646, update state=(48271*state) mod 2147483647 using signed 64-bit integer arithmetic. Products fit. This is for repeatable casual offline play, not secrecy or online fairness.
- Output state-1 in [0,2147483645]; range size M=2147483646. To sample bound n in [1,M], reject draws >= M-(M mod n), return draw mod n; n=1 consumes a draw by this contract. Die face=1+bounded(6). Fisher–Yates from last index down to 1, swap with bounded(i+1). Specify initial collection ordering and sample consumption per rules version. Golden raw states for seed 1: 48271, 182605794, 1291394886. Verify independent reference and complete vector tests in v0.1B.
- New offline game seed from platform secure entropy using rejection to nonzero range; tests inject explicit seed. Store algorithm ID and state in decimal strings. Separate gameplay, AI and presentation streams; effects and hints cannot consume gameplay randomness. AI per-seat stream state is persisted if used; tests verify changing animation or AI thought timing never changes gameplay stream.
- Never expose hidden random state or full replay in a live online match. For online, inject server-side CSPRNG with unbiased bounded sampling and durable private outcome/receipt log; replay recorded outcomes, not CSPRNG seed. Same rules core consumes interface, different provider. Verify OS CSPRNG source and failure handling in v0.9A/B; no client entropy trust. Offline algorithm is not used for secret deck order online.
- Replays record normalized config, rules/RNG version, initial seed (offline private), action sequence, outcome events and canonical state checksums. No replay compatibility promise across missing versions: retain decoder/rules adapter or clearly reject; never silently reseed. Avoid floats for scoring, stable sort by ID, explicit UTF-8 canonical key order and integer decimal encoding; test Windows/Linux/mobile parity. Full replay viewer not required for v1.0.

## 6. AI and local handoff
Easy selects uniformly from bounded legal choices (or samples validated legal plan without enumerating huge sets). Standard uses per-game heuristic and bounded search only over observable information: Farkle banking/risk, Wahoo capture/home, trick games public history and own hand. Never read other hands, hidden deck or gameplay RNG state. AI observes same seat projection as human and uses its own stream; no different legality path. AI can receive its own hand only. Deterministic node/action budgets rather than time budgets for choice; schedule small batches/yield to avoid blocking frame; cancel on exit/resume/revision change. Stale AI result rejected. If strategy fails, fall back to legal easy action or explicit game-defined pass; no infinite loop. Private handoff: blank previous hand/events/hints before new seat confirmation; then render next projection. No local secrecy claim against device owner reading save files. Online secrecy enforced on authority; logs/analytics/crash reports cannot contain other seats' hands.

## 7. Persistence and migrations
Local layout in user://: settings.json, profiles.json, matches/<safe UUID>/snapshot-a.json and snapshot-b.json, history.json (or journal of idempotent result IDs); separate local cosmetic entitlement cache later. Never store secrets or network auth tokens in plaintext saves. Guest default profile and local IDs only.
Envelope: schema_version, generation, game_id, match_id, ruleset_id/version, app_version, config, session revision/status, game state, gameplay/AI RNG version+state, committed action/event data, terminal result, integrity checksum over canonical payload. Integer ranges and file-size/collection bounds validated before allocation/dispatch. Serialize exact large integers as decimal strings; no unsafe JSON float round-trip. Checksum detects accidental corruption, not malicious tampering. Strict path allowlist and safe IDs prevent traversal. Unknown enum/schema/game/version rejects cleanly.
Two-generation recovery: write inactive slot via temporary file on same volume, flush/close, parse/checksum/readback then replace inactive slot using supported rename; retain prior valid generation. On startup scan both, validate independently and select highest valid generation with matching match ID/config; ignore incomplete temps. Never delete last valid generation until replacement verified. If atomic rename/durability differs by platform, verify recovery under process death and document power-loss limitations. Do not claim fsync guarantees from Godot FileAccess alone. UI acknowledges durable-by-design accepted actions only after commit result; retry cannot advance RNG again. Handle storage full/permission loss by pausing new moves and offering retry or exit. 
Migrations are explicit one-way pure transformations of a copy, schema-by-schema with fixtures; back up originals and do not rewrite unsupported versions. Settings and history have independent schema versions. Store completed match_id once, reconcile terminal snapshot with history on startup; idempotent insert/replace by ID prevents double counts. Avoid unlimited log growth: enforce size budget, retain minimum snapshot+recent receipts, rotate replay only if replay integrity retained; define bounds and measure in v0.1D. No mid-match rules edits.

## 8. UI and accessibility contracts
Responsive Control containers, anchored layout and scalable design tokens; 1280x720 logical reference, adapt to 16:9, 20:9, 4:3 landscape and safe areas. v0.0C chooses precise art dimensions. Minimum practical touch target 48 logical dp-equivalent after scaling, verify physical accessibility; keyboard focus and visible highlight; no color-only cues; large text support and wrap, reduced motion, audio settings; no mandatory drag (tap-select then tap-target alternative). UI subscribes to projected views and committed events. Animations skippable and independent from input legality; no active seat private data in shared overlay. App lifecycle pause triggers safe checkpoint at committed state; background/resume never grants extra dice rolls.

## 9. Platform/build matrix and acceptance targets
| Target | Proposed support floor / reference | Build plan |
|---|---|---|
| Windows | 10/11 x64, SSE4.2, GL 3.3-class GPU, 4 GB RAM; representative Intel UHD 620 or equivalent, 8 GB RAM | Release EXE + PCK in portable ZIP with notices, checksum and build metadata; Windows smoke launch; user:// per-user storage (portable app means no installer, not portable save by default) |
| Android | Android 10/API 29 minimum proposed, ARM64, GLES 3.0, 3 GB RAM; midrange Snapdragon 695-class / 4 GB and low-end GLES 3.0 / 3 GB | CI debug APK for sideload, Android SDK/JDK setup, AAB signed only for store release; device/emulator smoke, physical touch/performance acceptance |
| iOS | iOS 16 minimum proposed, ARM64; iPhone SE 2nd gen or equivalent plus iPad | macOS runner + Xcode + matching templates, valid Team ID and owned bundle ID; signed archive/IPA/TestFlight only with provisioning and owner approval |
| Linux | CI headless reference only | import and run deterministic suite; not a promised consumer platform |

Godot 4.7 Android docs recommend OpenJDK 17, platform-tools >=35.0.0, build-tools 35.0.1, platform android-35, NDK r28b (28.1.13356709), CMake 3.10.2.4988404, command-line tools. These are setup baseline, not a claim of current Google Play target SDK compliance. v0.0D pins concrete compatible revisions and verifies checksums. Use prebuilt APK first; AAB requires Gradle/signing and current store policy checked later. iOS export requires macOS/Xcode, Team ID and unique bundle identifier; simulator smoke does not substitute for signed physical-device test. Exact Xcode version and runner image depend on available compatible SDK; freeze and record in v0.0D, recheck store requirements before release. No signing credentials committed; fork PRs unprivileged; signed builds gated on trusted branch and owner environment approval. No purchase or provisioning in this slice.

Performance budgets inherited: 60 fps target on midrange (p95 frame time <=16.7 ms during normal play), >=30 fps on low-end (p95 <=33.3 ms), cold launch <=5s from start to interactive library, local input feedback p95 <=100ms, installed core size target <150 MB excluding packaging overhead. Measure release builds on named devices: 5 cold launches report max/median, 10-minute representative match including AI/animation record p95 frame time and input response, installed bytes and peak memory; record OS, device, commit, renderer and build type. Proposed low-end budget must be confirmed on real hardware. No device was available or benchmark run in planning; measured baseline deferred to v0.0D shell smoke and later game acceptance. Landscape phone/tablet support, airplane-mode cold launch and resume required. No hardware controller dependency.

## 10. Online boundary — v0.9 only
Offline local transport already exposes submit(action), projected-view update, result and connection status; it must not import network code or require service startup. Future single headless authority reuses pure rules, one room actor serializes commands; HTTPS/WSS reliable message transport (not real-time UDP simulation). Candidate one process + durable room snapshot store (SQLite WAL or PostgreSQL after load/recovery review), TLS termination, no distributed system until load evidence. v0.9A chooses hosting, persistence, identity, load and budget; no infrastructure now.
Room lifecycle: create/invite -> authenticated join/seat assignment -> ready/lock config -> active -> completed/expired. Unpredictable expiring invite codes with rate limits, seat ownership and rejoin token scoped to room/seat, secure transport/storage, no trust in client actor claims. Validate schema/version/action size before parsing costly payload, bounded rooms/seats, per-seat and per-IP limits, timeout/grace policies specified before coding, serialize duplicates and revisions, commit durable state then acknowledge; reconnect gets seat-specific current snapshot + allowed missed events. No public full state, seed or other hands. Rejoin token rotation/revocation and abuse reporting/minimal retention reviewed. Grace timeout may abandon or explicitly replace with AI in casual play only; deterministic system action. Client cannot claim scores. Reject incompatible protocol/rules versions with clear message; no silent downgrade. Server restart recovery, out-of-order/duplicate/reconnect, malicious hidden-state requests, cross-room isolation, invite brute force and load against owner-approved target are acceptance gates. No ranked leaderboards, chat, payments, cloud sync or server budget commitment.

## 11. Test strategy and development gates
Headless GDScript harness (no addons initially) returns nonzero on failure, timeout, missing suites or parse/import errors. Test command to be established in v0.0D using Godot --headless --path app --import then --script res://tests/run_all.gd (planned names, not executable yet). CI logs suite/test counts, seeds, failures and artifacts; reject zero-test pass. Pinned engine/template/toolchain, pinned action refs, minimal permissions, no privileged fork scripts, build artifact SHA256 and commit/version manifest. Linux per PR import/unit/integration, Windows/Android export smoke on PR or appropriate gated build; macOS iOS feasibility job only when runner/SDK available; signing separate protected workflow. No CI configured in v0.0B.

| Suite | Required evidence |
|---|---|
| Core | registration uniqueness, invalid config, turn/phase/revision, team seat mapping, duplicate actions, invalid rejection state/RNG unchanged, terminal no-op, forced-transition bound |
| RNG | reference vectors, bounds/rejection cases with injected stream, shuffle permutation, independent streams, platform replay checksum parity, no reseed on resume |
| Per game | documented rules fixtures including edge cases, score/tie/end/illegal choices; at least 100 completed seeded legal matches per shipped preset, diagnostic seed if stuck |
| AI | legality, deterministic budget, private projection, no hidden-state access, stale cancellation, fallback, independent gameplay RNG |
| Storage | round-trip at each action boundary, restore equals uninterrupted sequence, truncation/checksum/schema/rules errors, migration, interrupted writes, disk full, duplicate history reconciliation |
| UI | desktop/phone/tablet sizes, touch/keyboard, handoff privacy, reduced motion, legal highlight, no hidden info/log leaks, offline launch and resume |
| Build | import clean checkout, verify artifact metadata and checksums, real install/launch Windows+Android, iOS signing/device status reported accurately |
| Online later | authorization, duplicate/stale actions, room isolation, hidden state, disconnect/restart, TLS/reconnect, cross-platform completion, load and rate limits |

CORE-01/09/10 -> v0.1A + module C; CORE-02/03/04 -> v0.1B + module A/B; CORE-05 -> v0.1C; CORE-07/08 -> v0.1D; CORE-06 -> v0.1E + module D; CORE-11 -> v0.9; CORE-12 optional and deferred as PRODUCT_SPEC. v0.0C art/asset plan next, then v0.0D minimal shell/test/export foundation. No rule implementation before v0.1B and first game contract v0.2A. Preserve seven-game scope, offline play, no ads/paid advantages; no purchases or production deployment.

## 12. Risk and validation status
- Engine/version and export prerequisites checked against official docs; not installed or executed. Renderer and device floors are selected targets, not verified hardware compatibility.
- Exact SDK/runner revisions and checksum lock, device benchmark baseline, bundle ID ownership and signing availability remain v0.0D gates; device tests required before release.
- RNG algorithm selected; independent vectors and unbiased sampler tests required in v0.1B. Local crash recovery and canonical encoding must be tested, not presumed.
- Full per-game rule contracts, licensing/brand clearance, online threat model/service budget and store compliance remain scheduled later.
- Architecture acceptance: explicit dependencies, domain/action/session contracts, RNG, AI, save/migration, build/CI/test and network boundaries documented; no gameplay or engine files added. Owner reviews PR before merge. No tests/builds/CI executed for documentation-only slice.

## Official references (checked 2026-11-29)
- https://godotengine.org/download/archive/4.7.2-stable/
- https://godotengine.org/download/archive/4.8-rc1/
- https://docs.godotengine.org/en/4.7/about/system_requirements.html
- https://docs.godotengine.org/en/4.7/classes/class_randomnumbergenerator.html
- https://docs.godotengine.org/en/4.7/tutorials/export/exporting_for_android.html
- https://docs.godotengine.org/en/4.7/tutorials/export/exporting_for_ios.html
- https://docs.godotengine.org/en/4.7/tutorials/export/exporting_for_windows.html
