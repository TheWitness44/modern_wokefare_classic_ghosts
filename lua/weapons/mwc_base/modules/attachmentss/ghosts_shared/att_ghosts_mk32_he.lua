ATTACHMENT.Base = "att_ghosts_mk32_ammo"
ATTACHMENT.Name = "HE Grenades"
ATTACHMENT.Description = "Loads standard 40mm High-Explosive impact grenades and switches the MK32 to single-fire."
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/weapon_glauncher_360.png")
ATTACHMENT.Firemodes = {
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

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Primary.Automatic = false
    weapon.Primary.BurstRounds = 1
    weapon.Primary.BurstDelay = 0
    weapon.Projectile = {
        Class = "mwc_ghosts_gl_grenade",
        Speed = 2400,
        ArmTime = 375 / 2400
    }
end
