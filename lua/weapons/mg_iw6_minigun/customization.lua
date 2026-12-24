AddCSLuaFile()

SWEP.Customization = {
}

require("mwc_utils")
local mwc_utils = _G.mwc_utils
if mwc_utils then
    mwc_utils.LoadInjectors(SWEP)
end
