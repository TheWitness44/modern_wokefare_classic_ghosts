AddCSLuaFile()

SWEP.Customization = {
    {"att_sight", "att_ghosts_reflex", "att_ghosts_acog", "att_ghosts_thermal_hybrid", "att_ghosts_vmr"},
    {"att_ghosts_barrel", "att_ghosts_aps_gasblock"},
    {"att_ghosts_ammunition", "att_ghosts_aps_smart_fins", "att_ghosts_aps_sabots", "att_ghosts_aps_explosive"}
}

require("mwc_utils")
local utils = _G.mwc_utils
if utils then
    utils.LoadInjectors(SWEP)
end
