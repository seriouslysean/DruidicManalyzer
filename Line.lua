local _, ns = ...

local MANA = Enum.PowerType.Mana
-- Blizzard's mana fill, the one its own third bar takes for mana (Blizzard_UnitFrame/Mainline/AlternatePowerBarBase.lua,
-- UpdateArt, from PowerBarColor["MANA"].atlasElementName).
local FILL_ATLAS = "UI-HUD-UnitFrame-Player-PortraitOn-Bar-Mana"
-- Inside the bottom of the 10-tall power bar (Blizzard_UnitFrame/Camelot/PlayerFrame.lua), in place of Blizzard's 9-tall
-- third bar below it (docs/design.md, "Departs from Blizzard"). 3 is 2 px on the Deck caps.
local HEIGHT = 3
-- Mana is secret, so the line's fade comes from Blizzard's curve over the mana percent, never a read of it
-- (Blizzard_SharedXMLBase/CurveConstants.lua). Solid to 95%, gone at full.
local FADE = C_CurveUtil.CreateCurve()
FADE:SetType(Enum.LuaCurveType.Linear)
FADE:AddPoint(0, 1)
FADE:AddPoint(0.95, 1)
FADE:AddPoint(1, 0)

local line

local function Wanted()
	return ns.db.enabled and UnitPowerType("player") ~= MANA
end

local function UpdateValue()
	line:SetValue(UnitPower("player", MANA))
	line:SetAlpha(ns.db.alwaysShow and 1 or UnitPowerPercent("player", MANA, false, FADE))
end

local function UpdateMinMax()
	line:SetMinMaxValues(0, UnitPowerMax("player", MANA))
end

function ns.UpdateLine()
	if not line then return end
	local wanted = Wanted()
	if wanted then
		UpdateMinMax()
		UpdateValue()
	end
	line:SetShown(wanted)
end

function ns.InitLine()
	local _, class = UnitClass("player")
	if class ~= "DRUID" then return end
	local manaBar = PlayerFrame_GetManaBar()
	-- A child of the power bar takes the frame's Edit Mode size and hides with it.
	line = CreateFrame("StatusBar", nil, manaBar)
	-- On the power bar's own level, as every bar inside it is (Mainline/PlayerFrame.xml), so its OVERLAY numbers draw over
	-- the line. ARTWORK 1 puts the line over the power bar's ARTWORK fill.
	line:SetUsingParentLevel(true)
	line:SetStatusBarTexture(FILL_ATLAS)
	local fill = line:GetStatusBarTexture()
	fill:SetDrawLayer("ARTWORK", 1)
	-- The power bar's fill takes these three (Mainline/PlayerFrame.lua, PlayerFrame_OnLoad): the rounded mask, and no pixel
	-- snapping, so the line keeps the fill's edges at any Edit Mode size.
	fill:AddMaskTexture(manaBar.ManaBarMask)
	fill:SetTexelSnappingBias(0)
	fill:SetSnapToPixelGrid(false)
	line:SetPoint("BOTTOMLEFT", manaBar)
	line:SetPoint("BOTTOMRIGHT", manaBar)
	line:SetHeight(HEIGHT)
	line:Hide()
	ns.line = line
	ns.toolkit:EventFrame(ns.module, {
		PLAYER_ENTERING_WORLD = ns.UpdateLine,
		UNIT_DISPLAYPOWER = ns.UpdateLine,
		UNIT_MAXPOWER = function()
			if line:IsShown() then
				UpdateMinMax()
				UpdateValue()
			end
		end,
		UNIT_POWER_FREQUENT = function(_, powerToken)
			if powerToken == "MANA" and line:IsShown() then UpdateValue() end
		end,
	}, { unit = { UNIT_DISPLAYPOWER = "player", UNIT_MAXPOWER = "player", UNIT_POWER_FREQUENT = "player" } })
	ns.UpdateLine()
end
