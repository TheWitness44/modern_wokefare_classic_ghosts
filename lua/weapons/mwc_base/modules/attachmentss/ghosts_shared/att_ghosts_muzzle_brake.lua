require("mwc_ghosts_attachments")
ATTACHMENT.Base = "att_muzzle"
ATTACHMENT.Name = "Muzzle Brake (Ghosts)"
ATTACHMENT.Description = "Extends the distance before bullet damage falls off."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/brake_ar.mdl")
ATTACHMENT.GhostsModels = {
    dmr = Model("models/weapons/mwc/ghosts_shared/brake_sniper.mdl"),
    sniper = Model("models/weapons/mwc/ghosts_shared/brake_sniper.mdl"),
    pistol = Model("models/weapons/mwc/ghosts_shared/brake_pistol.mdl")
}
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/muzzle_break_360.png")
mwc_ghosts_attachments.MakeShared(ATTACHMENT, "barrelrange", "muzzle")
