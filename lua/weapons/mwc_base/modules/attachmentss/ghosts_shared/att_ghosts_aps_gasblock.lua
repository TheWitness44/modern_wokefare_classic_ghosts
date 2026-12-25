local att = _G.ATTACHMENT
att.Base = "att_ghosts_barrel"
att.Name = "Gas Block Modification"
att.Description = "Allows for the weapon to fire while above water."
att.Icon = Material("mwc/icons/ghosts_shared/chrome_lined_360.png")

local getBase = _G.MWC_GetAttachmentBaseClass
local BaseClass = getBase and getBase(att.Base) or nil

function att:Stats(weapon)
    if BaseClass and BaseClass.Stats then
        BaseClass.Stats(self, weapon)
    end
    weapon.CanFireAboveWater = true
end
