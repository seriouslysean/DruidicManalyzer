# Druidic Manalyzer

Hard to keep an eye on your mana once you shapeshift? Druidic Manalyzer watches it for you, so you know when you can shift out and heal.

Client: WoW Forever 1.60.1 (Interface 16001). Blizzard's UI source for this client: [Gethe/wow-ui-source, `forever` branch](https://github.com/Gethe/wow-ui-source/tree/forever).

## Toolkit

This is a module of Jig Boltgrip's Toolkit.

- Follow the toolkit's [rules](https://github.com/seriouslysean/JigBoltgripToolkit/blob/main/docs/rules.md).
- Meet its [quality bar](https://github.com/seriouslysean/JigBoltgripToolkit/blob/main/docs/rules.md#part-4-quality-bar) before a release.
- Add only this module's own rules below.
- Never change `Libs/JigBoltgripToolkit` here, and change it in the toolkit repository.

Check.

- Run only the specs that cover your change while you work.
- Leave `scripts/check`, which runs everything CI runs, to the push, whose hook runs it once.
- Turn the hook on once per clone with `git config core.hooksPath .githooks`, unless the machine's own pre-push hook already runs `scripts/check`.
- Never skip the hook.
- Run `scripts/check` by hand only where no hook runs it.
- Copy a build into the game with `scripts/deploy-deck` or `scripts/deploy-mac`, never a link.
- Give a new script its bit with `git update-index --chmod=+x`.

Build.

- Find Blizzard's form for a job first, from its source.
- Get a measured reason and the maintainer's approval before a departure, and record it in `docs/design.md`, "Departs from Blizzard".
- Check mouse and keyboard and gamepad in game before a release.
- Read saved data and the game's data before stating a game fact or asking for one.
- Put decisions in the toolkit's [docs/decisions](https://github.com/seriouslysean/JigBoltgripToolkit/tree/main/docs/decisions).

Write.

- Write short imperative lines with one idea each in plain, everyday words.
- State the fact and cut filler, history and inline reasons.
- Never join clauses with a colon or semicolon.
- Keep exact names and numbers.
- Write only what was asked.
- Say why or a measurement in a comment, never history.

Answer.

- Restate a missed point in one line and wait for a yes.
- Answer why, or what something means, with the effect seen in game and one example.
- Write the rule the first time a correction costs a round.

Test in game.

- Write steps for one module at a time.
- Give each step one named action.
- Use buttons and menu actions only.
- Never ask to press every one of something.
- Ask for no Reload UI or settings change unless it is the test.

Skills are in the toolkit repository, cloned beside the module, at `.claude/skills/<name>/SKILL.md`.

- Load `module-build` before building or changing a feature or a pattern.
- Load `module-review` after every committed batch, and before every release and Deck copy.
- Load `module-profile` to debug, profile or measure in game.
  - Read the module's records and logs first.
  - Ask only what no file, log or test can answer.
  - Ask one question per run.
- Load `client-audit` on every client update, and when Gethe's `forever` branch moves.

## Rules

- Show one thing, the druid's mana as a line along the bottom of the power bar, only while that bar is not mana.
- Use Blizzard's own pieces: its mana atlas, the power bar's mask, enums and global strings.
- Pass mana only to calls that take secrets (`SetValue`, `SetMinMaxValues`, a curve into `SetAlpha`). Never compare it.
- Tell forms apart by power type and form ID, never by text.
- Name no other addon as a source (toolkit decision 0086).
- Keep it DRY and KISS.
- Write docs and comments imperatively in one voice, with no attributions or quotes of who decided (toolkit decision 0081).
- Globals: only those `.luacheckrc` lists.
- Change `Libs/JigBoltgripToolkit` in the toolkit with a MINOR bump, then copy it here. Never edit these copies.

## Layout

- `Core.lua`: The module's record, the log's state line, saved data and start-up order
- `Line.lua`: The mana line, its fade and its events
- `Settings.lua`: The options page and the chat commands
- `Locales/enUS.lua`: Every player-facing string, English, through AceLocale-3.0
- `Art/Icon.tga`: The TOC's `IconTexture`, for the AddOns list and the addon menu
- `Libs/JigBoltgripToolkit`: The toolkit's core and `Work.lua`, loaded into this addon's namespace as `ns.toolkit`
- `Libs/AceLocale-3.0`, `Libs/LibStub`: The libraries the toolkit and the locale load on

## Docs

- `README.md`: The player page. Its short line is also the TOC Notes and the CurseForge summary
- `docs/design.md`: Blizzard's form, departures from Blizzard, and what was measured
- `docs/data.md`: What is saved
- `docs/voice.md`: The chat lines
- `docs/dev.md`: Setup, checks, commands, working build
- [Toolkit decisions](https://github.com/seriouslysean/JigBoltgripToolkit/blob/main/docs/decisions/README.md): Why, one file per decision

## Checks

- `scripts/check` steps: Lua 5.1 syntax, ShellCheck and shfmt, well-formed XML, file modes, luacheck, conformance as a working build, a beta and a release, and the specs (none yet).
- How the line looks, taint and cost show only in the client.
