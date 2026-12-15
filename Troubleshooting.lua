-- The debug block is kept in every beta and release, whose log keeps only listed lines (toolkit docs/rules.md, "Tester build").
local _, ns = ...

local toolkit = ns.toolkit

--@debug@
ns.module.state = function()
	return "enabled", ns.db.enabled, "power_type", UnitPowerType("player"), "shown", ns.bar and ns.bar:IsShown()
end

-- The frame's art pieces and the live rects the sliver's border is cut to match; one record a session (rules.md,
-- "Working build"). Answers the open question in docs/design.md, "To measure".
local ATLASES = { "UI-HUD-UnitFrame-Player-PortraitOn", "UI-HUD-UnitFrame-Player-PortraitOn-ClassResource",
	"UI-HUD-UnitFrame-Player-PortraitOn-Bar-Mana" }

local function Rect(frame)
	if not frame then return "none" end
	local left, bottom, width, height = frame:GetRect()
	if not left then return "unset" end
	return ("%.1f,%.1f,%.1f,%.1f"):format(left, bottom, width, height)
end

local function LayoutRecord()
	local container = PlayerFrame.PlayerFrameContainer
	toolkit:Trace(ns.module, "layout", "frame", Rect(PlayerFrame), "frame_texture", Rect(container.FrameTexture),
		"frame_atlas", container.FrameTexture:GetAtlas(), "mana_bar", Rect(PlayerFrame_GetManaBar()), "sliver", Rect(ns.bar),
		"scale", PlayerFrame:GetEffectiveScale(), "ui_scale", (UIParent:GetEffectiveScale()))
	for _, atlas in ipairs(ATLASES) do
		local info = C_Texture.GetAtlasInfo(atlas)
		if info then
			toolkit:Trace(ns.module, "atlas", "name", atlas, "file", info.file or info.filename, "width", info.width,
				"height", info.height, "left", info.leftTexCoord, "right", info.rightTexCoord, "top", info.topTexCoord,
				"bottom", info.bottomTexCoord)
		else
			toolkit:Trace(ns.module, "atlas", "name", atlas, "missing", true)
		end
	end
end

local recorded
local handlers = {
	UNIT_DISPLAYPOWER = function(unit)
		if unit ~= "player" then return end
		toolkit:Trace(ns.module, "form", "power_type", UnitPowerType("player"), "shown", ns.bar and ns.bar:IsShown(),
			"combat", (InCombatLockdown()))
		-- The first time the sliver shows, its rect is real too.
		if not recorded and ns.bar and ns.bar:IsShown() then
			recorded = true
			RunNextFrame(LayoutRecord)
		end
	end,
	PLAYER_ENTERING_WORLD = function()
		RunNextFrame(LayoutRecord)
	end,
}

function ns.StartWorkingLog()
	toolkit:StartLog(ns.module, ns.db, handlers)
end
--@end-debug@
