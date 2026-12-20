# Design

Shows a druid's mana as a thin line along the bottom of the power bar while that bar is not mana. The line fades out near full mana unless Always Show is on.

## Blizzard's form

- Blizzard's third bar under the player's power bar is `AlternatePowerBar` (`Blizzard_UnitFrame/Mainline/AlternatePowerBar.xml`, `AlternatePowerBarBase.xml`). It is 124x9, 2 below the mana bar, in a taller frame (`UI-HUD-UnitFrame-Player-PortraitOn-ClassResource`).
- On Forever it pairs druid mana only with Lunar Power (`AlternatePowerBar.lua:2-5`). Cat and bear show no mana.
- The Personal Resource Display shows druid mana whenever the power bar is not mana (`Blizzard_PersonalResourceDisplay/Camelot/Blizzard_PersonalResourceDisplay.lua:19-21`). The line shows on the same test.
- The fill is Blizzard's mana atlas, as its third bar sets it for mana (`AlternatePowerBarBase.lua:215-217`, `PowerBarColorUtil.lua:18`).
- The line takes what the power bar's fill takes: its rounded mask and no pixel snapping (`Mainline/PlayerFrame.lua:46-49`). It sits on the bar's own level, as every bar inside it does (`Mainline/PlayerFrame.xml:246-248`), so the bar's numbers draw over it.
- Mana may be secret to addon code (`UnitPower`, `SecretWhenUnitPowerRestricted`), so the fade is a curve built with `C_CurveUtil` over `UnitPowerPercent` passed to `SetAlpha`, which takes secrets (`CurveConstants.lua`, `UnitDocumentation.lua`, `SimpleFrameAPIDocumentation.lua`).
- Read at `forever` 28a0b3411 (1.60.1, build 71427).

## Departs from Blizzard

| Blizzard | This module | Measured | Approved | Return when |
|---|---|---|---|---|
| A 9-tall third bar in a taller frame | A 3-tall line inside the power bar's bottom, no text, frame unchanged | Mocks over Deck caps, cat and bear, 1280x800, 1.60.1 (71427) | 2026-12-14, 2026-12-15 (`cairn:ptgn6`) | The owner asks for the full bar |
| The bar always shows | The line fades over the last 5% of mana and is gone at full. "Always Show" keeps it solid | Mac, 2026-12-18 (see Measured) | 2026-12-17 (`cairn:ptgn6`) | The owner asks |

## Measured

On the Deck, 1.60.1 (71427), 441221c, 2026-12-16.

- The line is 124x3 on the bottom edge of the 124x10 power bar, inside its 128x16 mask.
- It shows in bear and cat and hides in caster form, in and out of combat. No error and no blocked action.
- CPU average 0.00 ms, peak 0.6 ms.

On the Mac, 1.60.1 (71542), 7d71fa0, 2026-12-18, UI scale 0.6.

- The line is 124x3 on the bar's bottom edge, inside its 128x16 mask.
- It shows in cat and hides in caster form. No error and no blocked action.
- The fade: solid at about 70% mana, gone at full mana (enlarged captures). The 95-100% ramp was not caught mid-way.
- CPU peak 0.1 ms. Memory 146-154 KB.

On the Deck, 1.60.1 (71542), 93f4066, 2026-12-18: about a minute in cat with the addon on, then with it off.

| | On (20:05-20:07, cat, combat) | Off (20:08-20:12, cat) |
|---|---|---|
| Share of addon time, recent | 0.04% | 0.00% |
| Frames over 1 ms | 0 | 0 |
| Mana events delivered, per 10 s | 12-151 | 54-229 |

- Peak since login stayed at 0.8 ms across both windows.
- Mana events still reach the addon while it is off; the handler returns at once, and the cost reads 0.00%.
- Form ids now name each form: cat (1) and bear (5) show the line; travel (3), aquatic (4) and caster hide it.
- Later the same night (20:30-22:56), 58 shifts, bear and cat in and out of combat: every one showed or hid the line as expected. No error and no blocked action.
- Mana is secret to addon code in every form and in and out of combat: every form line read `mana_readable=false`, 192 on the Deck and 23 on the Mac.
