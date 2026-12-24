require("mwc_ghosts_attachments")
ATTACHMENT.Base = "att_sight_reticle"
ATTACHMENT.Name = "Holographic Sight (Ghosts)"
ATTACHMENT.Description = "A holographic sight with a clear aiming reticle."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/eotech.mdl")
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/weapon_attachment_eotech_360.png")
ATTACHMENT.Reticle = {Material = Material("models/mwc/ghosts_shared/eotech_reticle"), Size = 32, Distance = 100,
    Color = Color(255, 255, 255, 255), Attachment = "reticle"}
mwc_ghosts_attachments.MakeShared(ATTACHMENT, "eotech", "optic")

function ATTACHMENT:Render(weapon)
    mwc_scopes.DrawAttachmentDot(self, weapon)
end
