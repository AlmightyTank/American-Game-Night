# American Game Night
A cozy, offline-first collection of traditional tabletop games familiar to American families and regional communities. Games need not have originated in the United States.

**Status:** v0.0D — application/build foundation. Shell only; no playable games.

## Project documents
- [Master product specification](docs/PRODUCT_SPEC.md)
- [Ruleset inventory and source notes](docs/RULESETS.md)
- [Development roadmap and acceptance gates](docs/ROADMAP.md)
- [Technical architecture](docs/TECHNICAL_ARCHITECTURE.md)
- [Visual identity and component standards](docs/VISUAL_IDENTITY.md)
- [Interface wireframes](docs/UI_WIREFRAMES.md)
- [Production asset inventory](docs/ASSET_INVENTORY.md)

## Product boundaries
Seven planned launch games: Farkle, Ship Captain and Crew, Shut the Box, Wahoo, Pegs and Jokers, Texas 42, and Pitch. One reusable 2D tabletop application, not seven separate apps. Offline play first; online rooms later. No real-money wagers, cash-out or paid competitive advantages.

Targets: Windows portable, Android and iOS. Godot 4.7.2 Stable, typed GDScript and the Compatibility renderer are the selected architecture baseline, subject to build and device validation. The project and CI foundation are in place; see build instructions and current Actions results.

The repository is public; no license has been selected. Public visibility does not itself grant reuse rights. Do not add third-party assets without documenting their rights.

Next: v0.1A — Main Menu and Game Library after v0.0D checks and merge.

## Development
See [build and validation guide](docs/BUILD_FOUNDATION.md). CI artifacts are test builds, not releases. No game logic or production artwork yet.
