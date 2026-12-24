require("mwc_recoil")
ATTACHMENT.Base = "att_ghosts_fire_control"
ATTACHMENT.Name = "2-Round Burst"
ATTACHMENT.Description = "Converts fire to a 500 RPM 2-round burst with increased recoil. Damage is unchanged."
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/burst_fire_360.png")
ATTACHMENT.Firemodes = {
    {
        Name = "2-Round Burst",
        OnSet = function(self)
            self.Primary.Automatic = false
            self.Primary.BurstRounds = 2
            self.Primary.BurstDelay = 60 / 500 + 0.16
            return "Firemode_Semi"
        end
    }
}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Primary.Automatic = false
    weapon.Primary.BurstRounds = 2
    weapon.Primary.BurstDelay = 60 / 500 + 0.16
    weapon.Primary.RPM = 500
    mwc_recoil.ScaleViewKick(weapon, 1.2)
end
