require("mwc_ghosts_attachments")
ATTACHMENT.Base = "att_sight_reticle"
ATTACHMENT.Name = "Red Dot Sight (Ghosts)"
ATTACHMENT.Description = "A clear red dot sight for quick target acquisition."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/reflex.mdl")
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/weapon_attachment_reflex_360.png")
ATTACHMENT.Reticle = {Material = Material("models/mwc/ghosts_shared/reflex_reticle"), Size = 36, Distance = 100,
    Color = Color(255, 255, 255, 255), Attachment = "reticle"}
mwc_ghosts_attachments.MakeShared(ATTACHMENT, "reflex", "optic")

function ATTACHMENT:Render(weapon)
    mwc_scopes.DrawAttachmentDot(self, weapon)
end
