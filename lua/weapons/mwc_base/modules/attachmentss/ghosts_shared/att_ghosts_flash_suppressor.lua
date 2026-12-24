require("mwc_ghosts_attachments")
ATTACHMENT.Base = "att_muzzle"
ATTACHMENT.Name = "Flash Suppressor (Ghosts)"
ATTACHMENT.Description = "Reduces muzzle flash and horizontal recoil."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/flash_ar.mdl")
ATTACHMENT.GhostsModels = {pistol = Model("models/weapons/mwc/ghosts_shared/flash_pistol.mdl")}
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/weapon_attachment_flashsuppress_360.png")
mwc_ghosts_attachments.MakeShared(ATTACHMENT, "flashsuppress", "muzzle")
