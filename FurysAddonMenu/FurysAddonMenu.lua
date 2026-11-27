-- Fury's Addons Menu: a small optional library for Fury's addons. It holds the one key of the
-- Fury sidebar (Controls > Keybindings > Fury's Addons) and the sidebar's saved settings, so the
-- key shows once and the settings are kept once, however many Fury addons are installed.
--
-- Each Fury addon puts itself on the list below (FurysAddonMenu.entries) and the newest one builds
-- the sidebar and sets FurysAddonMenu.Toggle. On its own this library does nothing you can see.

FurysAddonMenu = { entries = {}, lib = 0 }
FurysAddonMenu.Toggle = function() end   -- replaced by the first Fury addon that builds the sidebar

ZO_CreateStringId("SI_BINDING_NAME_FURYSADDONMENU_TOGGLE", "Show or hide the Fury sidebar")

-- The sidebar's settings (shown, place, row or column, size, locked, hidden in combat), one set
-- for the whole PC.
local function OnLoaded(_, name)
    if name ~= "FurysAddonMenu" then return end
    EVENT_MANAGER:UnregisterForEvent("FurysAddonMenu", EVENT_ADD_ON_LOADED)
    FurysAddonMenu_SV = FurysAddonMenu_SV or {}
    FurysAddonMenu.sv = FurysAddonMenu_SV
end
EVENT_MANAGER:RegisterForEvent("FurysAddonMenu", EVENT_ADD_ON_LOADED, OnLoaded)
