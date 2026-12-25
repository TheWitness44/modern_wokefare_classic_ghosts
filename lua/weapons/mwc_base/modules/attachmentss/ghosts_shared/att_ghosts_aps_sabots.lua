local att = _G.ATTACHMENT
att.Base = "att_ghosts_ammunition"
att.Name = "Finned Tungsten Sabots"
att.Description = "Aftermarket Conversion that turns the APS into a full land weapon. Enhanced penetration at the cost of slower fire rate."
att.Icon = Material("mwc/icons/ghosts_shared/armor_piercing_360.png")
att.ExcludedCategories = {"Barrel"}
att.ExcludedByCategories = {"Barrel"}

local LAND_SPEED = 420 * 39.37
local FIRE_RATE = 0.8
local PENETRATION = 2.5

local getBase = _G.MWC_GetAttachmentBaseClass
local BaseClass = getBase and getBase(att.Base) or nil

function att:Stats(weapon)
    if BaseClass and BaseClass.Stats then
        BaseClass.Stats(self, weapon)
    end
    weapon.ApsDartKind = 2
    weapon.CanFireAboveWater = true
    weapon.CanFireUnderwater = false
    weapon.LandDartSpeed = LAND_SPEED
    weapon.Primary.RPM = weapon.Primary.RPM * FIRE_RATE
    weapon.Projectile = table.Copy(weapon.Projectile)
    weapon.Projectile.Penetrate = true
    weapon.Bullet.GhostsPenetrationMultiplier = (weapon.Bullet.GhostsPenetrationMultiplier or 1) * PENETRATION
end
