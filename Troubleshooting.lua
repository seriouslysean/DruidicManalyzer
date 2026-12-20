-- The debug block is kept in every beta and release, whose log keeps only listed lines (toolkit docs/rules.md, "Tester build").
local _, ns = ...

--@debug@
local toolkit = ns.toolkit

ns.module.state = function()
	return "enabled", ns.db.enabled, "power_type", UnitPowerType("player"), "shown", ns.line and ns.line:IsShown(),
		"always_show", ns.db.alwaysShow
end

function ns.StartWorkingLog()
	toolkit:StartLog(ns.module, ns.db)
end
--@end-debug@
