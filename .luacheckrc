-- Lint for the client's Lua 5.1; embedded libraries are linted by their own authors.
-- `globals` lists the only globals the addon sets; add each game global it reads to `read_globals`.
std = "lua51"
exclude_files = { "Libs/JigBoltgripToolkit", "Libs/AceLocale-3.0", "Libs/LibStub" }
globals = { "DruidicManalyzerDB", "SlashCmdList", "SLASH_BOLTGRIP1", "BINDING_HEADER_JIGBOLTGRIPTOOLKIT" }
max_line_length = false
ignore = { "21./self", "212" }
read_globals = {
	"EventUtil", "LibStub",
	"Enum", "UnitPowerType", "UnitPower", "UnitPowerMax", "UnitClass", "CreateFrame",
	"PlayerFrame_GetManaBar", "UIParent", "RunNextFrame", "InCombatLockdown", "GetShapeshiftFormID", "C_CurveUtil", "UnitPowerPercent", "BATTLEFIELD_MINIMAP_SHOW_ALWAYS",
}
files["tests"] = { std = "+busted" }
