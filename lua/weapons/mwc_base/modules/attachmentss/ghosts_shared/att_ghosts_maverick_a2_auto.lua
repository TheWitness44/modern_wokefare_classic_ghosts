ATTACHMENT.Base = "att_ghosts_fire_control"
ATTACHMENT.Name = "Full-Automatic"
ATTACHMENT.Description = "Converts fire to 445 RPM full auto. Lowers damage to 3-shot upper / 4-shot lower & legs (1 headshot + 1 upper torso kills in 2 shots at all ranges)."
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/full_auto_360.png")
ATTACHMENT.Firemodes = {
    {
        Name = "Full Auto",
        OnSet = function(self)
            self.Primary.Automatic = true
            self.Primary.BurstRounds = 1
            self.Primary.BurstDelay = 0
            return "Firemode_Auto"
        end
    }
}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Primary.Automatic = true
    weapon.Primary.BurstRounds = 1
    weapon.Primary.BurstDelay = 0
    weapon.Primary.RPM = 445
    weapon.Bullet.Damage = {40, 40}
    weapon.Bullet.HeadshotMultiplier = 1.5 / 2
    if istable(weapon.Bullet.GhostsLocationDamage) then
        weapon.Bullet.GhostsLocationDamage[HITGROUP_HEAD] = 1.5
    end
    if weapon.GhostsRelativeLocationDamage then
        weapon.GhostsRelativeLocationDamage[HITGROUP_HEAD] = 1.5
    end
end
