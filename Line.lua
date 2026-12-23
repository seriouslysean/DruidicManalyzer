local _, ns = ...

local MANA = Enum.PowerType.Mana
-- Blizzard's mana fill, the one its own third bar takes for mana (Blizzard_UnitFrame/Mainline/AlternatePowerBarBase.lua,
-- UpdateArt, from PowerBarColor["MANA"].atlasElementName).
local FILL_ATLAS = "UI-HUD-UnitFrame-Player-PortraitOn-Bar-Mana"
-- Inside the bottom of the 10-tall power bar (Blizzard_UnitFrame/Camelot/PlayerFrame.lua), in place of Blizzard's 9-tall
-- third bar below it (docs/design.md, "Departs from Blizzard"). 3 is 2 px on the Deck caps.
local HEIGHT = 3
-- Mana may be secret to addon code (UnitPower, SecretWhenUnitPowerRestricted), so the fade is a curve over the mana
-- percent, built with C_CurveUtil as Blizzard_SharedXMLBase/CurveConstants.lua builds its own. Solid to 95%, gone at full.
local FADE = C_CurveUtil.CreateCurve()
FADE:SetType(Enum.LuaCurveType.Linear)
FADE:AddPoint(0, 1)
FADE:AddPoint(0.95, 1)
FADE:AddPoint(1, 0)

local line

local function Wanted()
	return ns.options.enabled and UnitPowerType("player") ~= MANA
end

local function UpdateMana()
	line:SetValue(UnitPower("player", MANA))
	line:SetAlpha(ns.options.alwaysShow and 1 or UnitPowerPercent("player", MANA, false, FADE))
end

-- The mana itself is secret, so a line that faded at full mana still reads as shown; always_show says whether it can fade.
-- Read a frame after the power event, when the form ID is the new form's (docs/design.md, "Measured").
local logged
local function LogChange()
	local shown, power, always = line:IsShown(), UnitPowerType("player"), ns.options.alwaysShow
	local why = shown and "bar_not_mana" or ns.options.enabled and "bar_is_mana" or "turned_off"
	local state = ("%s %s %s"):format(why, tostring(power), tostring(always))
	if state == logged then return end
	logged = state
	ns.module.log.beta("mana line", "shown", shown, "why", why, "form_id", (GetShapeshiftFormID()), "power_type", power,
		"always_show", always)
end

function ns.UpdateLine()
	if not line then return end
	local wanted = Wanted()
	if wanted then
		line:SetMinMaxValues(0, UnitPowerMax("player", MANA))
		UpdateMana()
	end
	line:SetShown(wanted)
	if ns.module.log.BETA then RunNextFrame(LogChange) end
end

function ns.InitLine()
	local _, class = UnitClass("player")
	if class ~= ns.module.class then return end
	local manaBar = PlayerFrame_GetManaBar()
	-- A child of the power bar takes the frame's Edit Mode size and hides with it.
	line = CreateFrame("StatusBar", nil, manaBar)
	-- On the power bar's own level, as every bar inside it is (Mainline/PlayerFrame.xml), so its OVERLAY numbers draw over
	-- the line. ARTWORK 1 puts the line over the power bar's ARTWORK fill.
	line:SetUsingParentLevel(true)
	line:SetStatusBarTexture(FILL_ATLAS)
	local fill = line:GetStatusBarTexture()
	fill:SetDrawLayer("ARTWORK", 1)
	-- The power bar's fill takes these three (Mainline/PlayerFrame.lua, PlayerFrame_OnLoadBase): the rounded mask, and no pixel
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
		UNIT_MAXPOWER = ns.UpdateLine,
		UNIT_POWER_FREQUENT = function(_, powerToken)
			if powerToken == "MANA" and line:IsShown() then UpdateMana() end
		end,
	}, { unit = { UNIT_DISPLAYPOWER = "player", UNIT_MAXPOWER = "player", UNIT_POWER_FREQUENT = "player" } })
end
