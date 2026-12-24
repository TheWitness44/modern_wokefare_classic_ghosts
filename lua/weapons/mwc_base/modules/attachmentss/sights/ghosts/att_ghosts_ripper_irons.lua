ATTACHMENT.Base = "att_sight"
ATTACHMENT.Name = "Backup Iron Sights"
ATTACHMENT.Description = "Removes the integrated hybrid sight to aim down the Evo Pro III's backup iron sights."
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/iron_sight_360.png")
ATTACHMENT.Bodygroups = {
    ["sight"] = 1
}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.RipperBackupIrons = true
    weapon.ViewModelOffsets.Aim.Pos = weapon.ViewModelOffsets.Aim.Pos + Vector(0, 0, 0.592)
end
