# Development

## Setup

- Copy a build into the game with `scripts/deploy-mac` or `scripts/deploy-deck`, never a link. `/reload` picks up a change.
- Turn the hook on: `git config core.hooksPath .githooks`.

## Checks

- `scripts/check` runs every check. `AGENTS.md` lists them.
- There are no specs. How the line looks, taint and cost are untested outside the game.

## Commands

Each also works as `/boltgrip druidicmanalyzer <command>`.

- `/druidicmanalyzer`: options.
- `/druidicmanalyzer help`: every command.

## Development commands

- `/druidicmanalyzer help` lists them in a checkout. A beta or release has none.
- A beta or release writes the line's state into its log's state line.
- `/boltgrip log` shows each addon's run.

## Working build

- Code between `--@debug@` and `--@end-debug@` runs in a checkout and in every beta and release (tester builds, toolkit `docs/rules.md`, "Tester build").
- A tester build's log keeps only the lines the kit lists.
- In a checkout, `lib:StartLog` also turns on the game's Lua errors and taint log as temporary values, and a chat line naming any blocked action.

## Release

- Push a version tag (`v0.1.0-beta.1`). `.github/workflows/release.yml` packages it and publishes it to GitHub and CurseForge. A tag holding "beta" is a beta.
