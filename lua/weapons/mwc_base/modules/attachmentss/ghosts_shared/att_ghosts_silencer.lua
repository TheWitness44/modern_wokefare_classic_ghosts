require("mwc_ghosts_attachments")
ATTACHMENT.Base = "att_suppressor"
ATTACHMENT.Name = "Silencer (Ghosts)"
ATTACHMENT.Description = "Suppresses firing sound and muzzle flash at the cost of damage range."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/silencer_medium.mdl")
ATTACHMENT.GhostsModels = {
    dmr = Model("models/weapons/mwc/ghosts_shared/silencer_large.mdl"),
    sniper = Model("models/weapons/mwc/ghosts_shared/silencer_large.mdl"),
    smg = Model("models/weapons/mwc/ghosts_shared/silencer_small.mdl"),
    pistol = Model("models/weapons/mwc/ghosts_shared/silencer_pistol.mdl")
}
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/mod_silencer_360.png")
mwc_ghosts_attachments.MakeShared(ATTACHMENT, "silencer", "muzzle")
