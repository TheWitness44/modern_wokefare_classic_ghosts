AddCSLuaFile()

SWEP.Customization = {
    {"att_sight", "att_ghosts_reflex", "att_ghosts_eotech", "att_ghosts_acog", "att_ghosts_thermal_hybrid",
        "att_iw5_reddot", "att_iw4_reddot", "att_iw4_thermal"},
    {"att_underbarrel", "att_ghosts_grip", "att_ghosts_gl", "att_ghosts_shotgun"}
}

require("mwc_utils")
mwc_utils.LoadInjectors(SWEP)
