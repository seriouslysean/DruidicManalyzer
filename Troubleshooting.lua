-- The debug block is kept in every beta and release, whose log keeps only listed lines (toolkit docs/rules.md, "Tester build").
local _, ns = ...

local toolkit = ns.toolkit

--@debug@
ns.module.state = function()
	return "enabled", ns.db.enabled, "power_type", UnitPowerType("player"), "shown", ns.line and ns.line:IsShown()
end

-- question layout: does the line sit inside the power bar's rounded mask, and how far is it from the numbers' bottoms?
-- question form: does the line show and hide with each shift, in and out of combat?

local function Rect(region)
	if not region then return "none" end
	local left, bottom, width, height = region:GetRect()
	if not left then return "unset" end
	return ("%.1f,%.1f,%.1f,%.1f"):format(left, bottom, width, height)
end

local function LayoutRecord()
	local manaBar = PlayerFrame_GetManaBar()
	toolkit:Trace(ns.module, "layout", "mana_bar", Rect(manaBar), "mask", Rect(manaBar.ManaBarMask), "line", Rect(ns.line),
		"text", Rect(manaBar.ManaBarText), "left_text", Rect(manaBar.LeftText), "right_text", Rect(manaBar.RightText),
		"scale", manaBar:GetEffectiveScale(), "ui_scale", (UIParent:GetEffectiveScale()))
end

-- The line's own event frame may run after this one, so its state is read a frame later.
local recorded
local function FormRecord()
	local shown = ns.line:IsShown()
	toolkit:Trace(ns.module, "form", "power_type", UnitPowerType("player"), "shown", shown, "combat", (InCombatLockdown()))
	-- The first time the line shows, its rect is real. One layout record a session (rules.md, "Working build").
	if shown and not recorded then
		recorded = true
		LayoutRecord()
	end
end

local handlers = {
	UNIT_DISPLAYPOWER = function(unit)
		if unit == "player" and ns.line then RunNextFrame(FormRecord) end
	end,
}

function ns.StartWorkingLog()
	toolkit:StartLog(ns.module, ns.db, handlers)
end
--@end-debug@
