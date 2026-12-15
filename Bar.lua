local _, ns = ...

local MANA = Enum.PowerType.Mana
-- Blizzard's mana fill, the one its own third bar takes (Blizzard_UnitFrame/Mainline/AlternatePowerBarBase.lua:233).
local FILL_ATLAS = "UI-HUD-UnitFrame-Player-PortraitOn-Bar-Mana"
-- A thin line inside the bottom of the 10-tall power bar (Camelot/PlayerFrame.lua:94), in place of Blizzard's 9-tall third
-- bar below it (Mainline/AlternatePowerBarBase.xml; docs/design.md, "Departs from Blizzard"). 3 is 2 px on the Deck caps.
local HEIGHT = 3

local bar

local function Wanted()
	return ns.db.enabled and UnitPowerType("player") ~= MANA
end

local function UpdateValue()
	bar:SetMinMaxValues(0, UnitPowerMax("player", MANA))
	bar:SetValue(UnitPower("player", MANA))
end

function ns.UpdateBar()
	if not bar then return end
	local wanted = Wanted()
	if wanted then UpdateValue() end
	bar:SetShown(wanted)
end

function ns.InitBar()
	local _, class = UnitClass("player")
	if class ~= "DRUID" then return end
	local manaBar = PlayerFrame_GetManaBar()
	-- A child of the power bar draws over its fill, takes the frame's Edit Mode size and hides with it. A plain frame, so it
	-- shows in combat.
	bar = CreateFrame("StatusBar", nil, manaBar)
	bar:SetStatusBarTexture(FILL_ATLAS)
	bar:SetPoint("BOTTOMLEFT", manaBar)
	bar:SetPoint("BOTTOMRIGHT", manaBar)
	bar:SetHeight(HEIGHT)
	bar:Hide()
	ns.bar = bar
	ns.toolkit:EventFrame(ns.module, {
		PLAYER_ENTERING_WORLD = ns.UpdateBar,
		UNIT_DISPLAYPOWER = ns.UpdateBar,
		UNIT_MAXPOWER = function()
			if bar:IsShown() then UpdateValue() end
		end,
		UNIT_POWER_FREQUENT = function(_, powerToken)
			if powerToken == "MANA" and bar:IsShown() then bar:SetValue(UnitPower("player", MANA)) end
		end,
	}, { unit = { UNIT_DISPLAYPOWER = "player", UNIT_MAXPOWER = "player", UNIT_POWER_FREQUENT = "player" } })
	ns.UpdateBar()
end
