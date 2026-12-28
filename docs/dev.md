# Development

## Setup

- Copy a build into the game with `scripts/deploy-mac` or `scripts/deploy-deck`, never a link. `/reload` picks up a change.
- Turn on the pre-push hook once per clone with `git config core.hooksPath .githooks`, unless the machine's own pre-push hook already runs `scripts/check`.

## Checks

- `scripts/check` runs every check. `AGENTS.md` lists them.
- There are no specs. How the line looks, taint and cost are untested outside the game.

## Development commands

- `/druidicmanalyzer help` lists them. Each also works as `/boltgrip druidicmanalyzer <command>`.
- `/boltgrip log` shows this session, and `/boltgrip log all` adds the saved ones. `/boltgrip log clear` removes the saved sessions and keeps this session's first line. A working build then writes its `builds` line again.

## Log

- Every build writes the log. The version says how much it keeps (toolkit `docs/rules.md`, "Working build").
- The addon adds the line's state in every build: on or off, power type, shown, Always Show.
- A beta also writes `mana line` when the line shows or hides, or Enable, Always Show or the power type changes, with the form's ID. `why` is `turned_off`, `bar_is_mana` or `bar_not_mana`.
- Mana is secret to addon code, so no line says that the mana line faded at full mana. `always_show=false` says that it can.
- A checkout or test copy also turns on the game's Lua errors and taint log as temporary values, and prints any blocked action in chat.

## Release

- Push a version tag (`v0.1.0-beta.1`). `.github/workflows/release.yml` packages it and publishes it to GitHub and CurseForge. A tag holding "beta" is a beta.
