local att = _G.ATTACHMENT
att.Base = "att_ghosts_ammunition"
att.Name = "Explosive Dart"
att.Description = "Aftermarket Darts that stick into surfaces before exploding. Slower ads speed and locked to semi auto."
att.Icon = Material("mwc/icons/ghosts_shared/weapon_glauncher_360.png")
att.RequiresAttachment = "att_ghosts_aps_gasblock"
att.Firemodes = {
    {
        Name = "Semi Auto",
        OnSet = function(self)
            self.Primary.Automatic = false
            self.Primary.BurstRounds = 1
            self.Primary.BurstDelay = 0
            return "Firemode_Semi"
        end
    }
}

local ADS_SPEED = 0.85
local FIRE_RATE = 0.5
local CLIP_SIZE = 10

local getBase = _G.MWC_GetAttachmentBaseClass
local BaseClass = getBase and getBase(att.Base) or nil

function att:Stats(weapon)
    if BaseClass and BaseClass.Stats then
        BaseClass.Stats(self, weapon)
    end
    weapon.ApsDartKind = 3
    weapon.Zoom.GhostsADSSpeedMultiplier = (weapon.Zoom.GhostsADSSpeedMultiplier or 1) * ADS_SPEED
    weapon.Firemodes = table.Copy(self.Firemodes)
    weapon.Primary.Automatic = false
    weapon.Primary.BurstRounds = 1
    weapon.Primary.BurstDelay = 0
    weapon.Primary.RPM = weapon.Primary.RPM * FIRE_RATE
    weapon.Primary.ClipSize = CLIP_SIZE
end
