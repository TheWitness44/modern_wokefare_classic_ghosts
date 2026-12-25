local att = _G.ATTACHMENT
att.Base = "att_ghosts_ammunition"
att.Name = "Smart Fins"
att.Description = "Improves land performance while retaining underwater performance. Reduces ADS speed."
att.Icon = Material("mwc/icons/ghosts_shared/muzzle_break_360.png")
att.RequiresAttachment = "att_ghosts_aps_gasblock"

local ADS_SPEED = 0.85

local getBase = _G.MWC_GetAttachmentBaseClass
local BaseClass = getBase and getBase(att.Base) or nil

function att:Stats(weapon)
    if BaseClass and BaseClass.Stats then
        BaseClass.Stats(self, weapon)
    end
    weapon.ApsDartKind = 1
    weapon.Zoom.GhostsADSSpeedMultiplier = (weapon.Zoom.GhostsADSSpeedMultiplier or 1) * ADS_SPEED
end
