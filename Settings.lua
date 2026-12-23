local addonName, ns = ...
local L = ns.L

-- One table drives the chat help and the Commands rows; the kit adds the "open the options" entry and help.
ns.commands = {}

function ns.InitSettings()
	local toolkit = ns.toolkit
	local module = toolkit:RegisterModule(addonName)
	toolkit:BuildOptions(module, ns.options, {
		{ place = "lead", rows = {
			{ kind = "checkbox", key = "enabled", label = L["Enable Druidic Manalyzer"], default = true,
				tooltip = L["Display your mana on your rage or energy bar while shapeshifted. Only works for druids."], onChange = ns.UpdateLine },
			{ kind = "checkbox", key = "alwaysShow", label = BATTLEFIELD_MINIMAP_SHOW_ALWAYS, default = false, under = "enabled",
				tooltip = L["Always display your mana, even when it's full."], onChange = ns.UpdateLine },
		} },
	})
	toolkit:RegisterCommands(module, ns.commands)
	toolkit:FinishModule(module)
end
