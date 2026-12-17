# Design

Shows a druid's mana as a thin line along the bottom of the power bar while that bar is not mana.

## Blizzard's form

- Blizzard's third bar under the player's power bar is `AlternatePowerBar` (`Blizzard_UnitFrame/Mainline/AlternatePowerBar.xml`, `AlternatePowerBarBase.xml`). It is 124x9, 2 below the mana bar, in a taller frame (`UI-HUD-UnitFrame-Player-PortraitOn-ClassResource`).
- On Forever it pairs druid mana only with Lunar Power (`AlternatePowerBar.lua:2-5`). Cat and bear show no mana.
- The Personal Resource Display shows druid mana whenever the power bar is not mana (`Blizzard_PersonalResourceDisplay/Camelot/Blizzard_PersonalResourceDisplay.lua:19-21`). The line shows on the same test.
- The fill is Blizzard's mana atlas, as its third bar sets it for mana (`AlternatePowerBarBase.lua:215-217`, `PowerBarColorUtil.lua:18`).
- The line takes what the power bar's fill takes: its rounded mask and no pixel snapping (`Mainline/PlayerFrame.lua:46-49`). It sits on the bar's own level, as every bar inside it does (`Mainline/PlayerFrame.xml:246-248`), so the bar's numbers draw over it.
- Read at `forever` 28a0b3411 (1.60.1, build 71427).

## Departs from Blizzard

| Blizzard | This module | Measured | Approved | Return when |
|---|---|---|---|---|
| A 9-tall third bar in a taller frame | A 3-tall line inside the power bar's bottom, no text, frame unchanged | Mocks over Deck caps, cat and bear, 1280x800, 1.60.1 (71427) | 2026-12-14, 2026-12-15 (`cairn:ptgn6`) | The owner asks for the full bar |

## To measure

- The line inside the rounded mask, under the numbers. The working build logs one `layout` line the first time the line shows. The numbers' rects are secret while they show a secret value (Deck, 2026-12-16), so a screenshot shows the numbers against the line.
- Rapid shifting in combat. No blocked-action message, and the line keeps up. The working build logs a `form` line each shift.
