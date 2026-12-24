require("mwc_ghosts_attachments")
ATTACHMENT.Base = "att_grip"
ATTACHMENT.Name = "Foregrip (Ghosts)"
ATTACHMENT.Description = "A foregrip that reduces recoil for steadier fire."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/grip.mdl")
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/mod_foregrip_360.png")
mwc_ghosts_attachments.MakeShared(ATTACHMENT, "grip", "grip")
