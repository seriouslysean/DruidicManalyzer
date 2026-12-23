local addonName, ns = ...
-- The toolkit's work file (Libs/JigBoltgripToolkit/Work.lua) has set ns.toolkit by now; the locale is looked up once.
ns.L = LibStub("AceLocale-3.0"):GetLocale(addonName)

-- The module's record, from file load on: every file names the module to the kit with ns.module. The class
-- is the one whose color the name takes in chat.
ns.module = ns.toolkit:NewModule(addonName, "DRUID", "druidicmanalyzer")

-- What the log's state line says, in every build.
ns.module.state = function()
	return "enabled", ns.options.enabled, "power_type", UnitPowerType("player"), "shown", ns.line and ns.line:IsShown(),
		"always_show", ns.options.alwaysShow
end

-- Saved data is read here only, once the game has loaded it. InitSettings runs before anything reads an option, since the
-- game saves a checkbox's default as its row is made.
EventUtil.ContinueOnAddOnLoaded(addonName, function()
	ns.db = ns.toolkit:LoadSaved(ns.module, addonName .. "DB", { schema = 1, migrations = {}, defaults = {},
		character = addonName .. "CharDB" })
	-- Every option is read here: the account's set, or this character's own once it has one.
	ns.options = ns.toolkit:CharacterSettings(ns.module, ns.db)
	ns.InitSettings()
	ns.InitLine()
	ns.toolkit:StartLog(ns.module, ns.db, {})
end)
