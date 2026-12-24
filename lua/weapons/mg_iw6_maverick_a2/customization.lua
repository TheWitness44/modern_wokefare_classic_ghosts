AddCSLuaFile()

SWEP.Customization = {
    {"att_ghosts_maverick_a2_scope", "att_sight", "att_ghosts_reflex", "att_ghosts_eotech", "att_ghosts_acog",
        "att_ghosts_thermal_hybrid", "att_ghosts_vmr", "att_ghosts_tracker"}
}

require("mwc_utils")
mwc_utils.LoadInjectors(SWEP)
