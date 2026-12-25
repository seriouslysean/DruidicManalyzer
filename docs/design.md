# Design

Shows a druid's mana as a thin line along the bottom of the power bar while that bar is not mana. The line fades out near full mana unless Always Show is on.

## Blizzard's form

- Blizzard's third bar under the player's power bar is `AlternatePowerBar` (`Blizzard_UnitFrame/Mainline/AlternatePowerBar.xml`, `AlternatePowerBarBase.xml`). It is 124x9, 2 below the mana bar, in a taller frame (`UI-HUD-UnitFrame-Player-PortraitOn-ClassResource`).
- On Forever it pairs druid mana only with Lunar Power (`AlternatePowerBar.lua`). Cat and bear show no mana.
- The Personal Resource Display shows druid mana whenever the power bar is not mana (`Blizzard_PersonalResourceDisplay/Camelot/Blizzard_PersonalResourceDisplay.lua`). The line shows on the same test.
- The fill is Blizzard's mana atlas, as its third bar sets it for mana (`AlternatePowerBarBase.lua`, `PowerBarColorUtil.lua`).
- The line takes what the power bar's fill takes: its rounded mask and no pixel snapping (`Mainline/PlayerFrame.lua`, `PlayerFrame_OnLoadBase`). It sits on the bar's own level, as every bar inside it does (`Mainline/PlayerFrame.xml`), so the bar's numbers draw over it.
- Mana is secret to addon code (`UnitPower`, `SecretWhenUnitPowerRestricted`, see Measured), so the fade is a curve built with `C_CurveUtil` over `UnitPowerPercent` passed to `SetAlpha`, which takes secrets (`CurveConstants.lua`, `UnitDocumentation.lua`, `SimpleFrameAPIDocumentation.lua`).
- Read at `forever` 2b3f09328 (1.60.1, build 71619).

## Departs from Blizzard

| Blizzard | This module | Measured | Approved | Return when |
|---|---|---|---|---|
| A 9-tall third bar in a taller frame | A 3-tall line inside the power bar's bottom, no text, frame unchanged | Mocks over Deck caps, cat and bear, 1280x800, 1.60.1 (71427). The smallest addition: Blizzard's bar needs a taller frame, and a line inside the bar leaves the frame as it is | 2026-12-14, 2026-12-15 | The full bar with mana text is wanted |
| The bar always shows | The line fades over the last 5% of mana and is gone at full. "Always Show" keeps it solid | Mac, 2026-12-18 (see Measured). At full mana there is nothing spent to show, so the line appears only once mana is spent | 2026-12-17 | The fade is not wanted |

## Measured

On the Deck, 1.60.1 (71427), 441221c, 2026-12-16.

- The line is 124x3 on the bottom edge of the 124x10 power bar, inside its 128x16 mask.
- It shows in bear and cat and hides in caster form, in and out of combat. No error and no blocked action.
- CPU average 0.00 ms, peak 0.6 ms.

On the Mac, 1.60.1 (71542), 7d71fa0, 2026-12-18, UI scale 0.6.

- The line is 124x3 on the bar's bottom edge, inside its 128x16 mask.
- It shows in cat and hides in caster form. No error and no blocked action.
- The fade: solid at about 70% mana, gone at full mana (enlarged captures). The ramp was seen mid-way on the Deck, 2026-12-19 and 2026-12-20: the line grew fainter near full mana, then went.
- CPU peak 0.1 ms. Memory 146-154 KB.

On the Deck, 1.60.1 (71542), 93f4066, 2026-12-18: about a minute in cat with the addon on, then with it off.

| | On (20:05-20:07, cat, combat) | Off (20:08-20:12, cat) |
|---|---|---|
| Share of addon time, recent | 0.04% | 0.00% |
| Frames over 1 ms | 0 | 0 |
| Mana events delivered, per 10 s | 12-151 | 54-229 |

- Peak since login stayed at 0.8 ms across both windows.
- Mana events still reach the addon while it is off. The handler returns at once, and the cost reads 0.00%.
- Cat (1) and bear (5) show the line. Travel (3), aquatic (4) and caster hide it. The numbers are form IDs, read a frame after the power event.
- Later the same night (20:30-22:56), 58 shifts, bear and cat in and out of combat. Every one showed or hid the line as expected. No error and no blocked action.
- Mana is secret to addon code in every form, in and out of combat. Every form line read `mana_readable=false`, 192 on the Deck and 23 on the Mac.

On the Deck, 1.60.1 (71619), cc1ccc5, 2026-12-24, from the log.

- The line read as shown in cat (1) and dire bear (8), and hidden in travel form (3). It read as shown at both logins and the one reload in cat. No error and no blocked action named the addon.
- Character Specific Settings kept the druid's own options. The account had the addon off, and the druid's own set kept it on after a new login.
- Longest session with mana events, 14 minutes on the druid: average share of addon time 0.02%, peak 0.9 ms, 159 KB. No frame over 1 ms. One frame in the day's other druid sessions passed it, at 1.0 ms.
