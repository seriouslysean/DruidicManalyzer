local _, ns = ...

local MANA = Enum.PowerType.Mana
-- Blizzard's mana fill, the one its own third bar takes (Blizzard_UnitFrame/Mainline/AlternatePowerBarBase.lua:233).
local FILL_ATLAS = "UI-HUD-UnitFrame-Player-PortraitOn-Bar-Mana"
-- Blizzard's third bar is 124x9, 2 below the 10-tall mana bar (Mainline/AlternatePowerBarBase.xml). This one is a third
-- as tall (docs/design.md, "Departs from Blizzard").
local GAP, HEIGHT = 2, 3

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
	-- A child of the player frame takes its Edit Mode size and hides with it; a plain frame, so it shows in combat.
	bar = CreateFrame("StatusBar", nil, PlayerFrame)
	bar:SetStatusBarTexture(FILL_ATLAS)
	bar:SetPoint("TOPLEFT", manaBar, "BOTTOMLEFT", 0, -GAP)
	bar:SetPoint("TOPRIGHT", manaBar, "BOTTOMRIGHT", 0, -GAP)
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
