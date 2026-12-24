AddCSLuaFile()

SWEP.Customization = {
    {"att_sight", "att_ghosts_reflex", "att_ghosts_eotech", "att_ghosts_acog", "att_ghosts_thermal_hybrid", "att_ghosts_vmr", "att_ghosts_tracker"},
    {"att_underbarrel", "att_ghosts_grip"}
}

require("mwc_utils")
mwc_utils.LoadInjectors(SWEP)
