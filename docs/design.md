# Design

Shows a druid's mana as a thin line along the bottom of the power bar while that bar is not mana.

## Blizzard's form

- Blizzard's third bar under the player's power bar is `AlternatePowerBar` (`Blizzard_UnitFrame/Mainline/AlternatePowerBar.xml`, `AlternatePowerBarBase.xml`). It is 124x9, 2 below the mana bar, in a taller frame (`UI-HUD-UnitFrame-Player-PortraitOn-ClassResource`).
- On Forever it pairs druid mana only with Lunar Power (`AlternatePowerBar.lua:2-5`). Cat and bear show no mana.
- The Personal Resource Display shows druid mana whenever the power bar is not mana (`Blizzard_PersonalResourceDisplay/Camelot/Blizzard_PersonalResourceDisplay.lua:19-21`). The sliver shows on the same test.
- The fill is Blizzard's mana atlas, as its third bar sets it (`AlternatePowerBarBase.lua:233`).
- Read at `forever` 28a0b3411 (1.60.1, build 71427).

## Departs from Blizzard

| Blizzard | This module | Measured | Approved | Return when |
|---|---|---|---|---|
| A 9-tall third bar in a taller frame | A 3-tall line inside the power bar's bottom, no text, frame unchanged | Mocks over Deck caps, cat and bear, 1280x800 | 2026-12-14, 2026-12-15 (`cairn:ptgn6`) | The owner asks for the full bar |

## To measure

- The line against the power bar's rounded mask and its numbers. The working build logs a `layout` line and one `atlas` line per atlas each session.
- Rapid shifting in combat. No blocked-action message, the bar keeps up.
- Frame time on the Deck.
