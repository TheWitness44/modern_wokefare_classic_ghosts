require("mwc_ghosts_attachments")
ATTACHMENT.Base = "att_sight_reticle"
ATTACHMENT.Name = "ACOG Scope (Ghosts)"
ATTACHMENT.Description = "A 3x combat scope for precision at medium range."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/acog.mdl")
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/weapon_attachment_acog_360.png")
ATTACHMENT.Reticle = {Material = Material("models/mwc/ghosts_shared/acog_reticle"), Size = 24, Distance = 100,
    Color = Color(255, 255, 255, 255), Attachment = "reticle", Rotation = 90}
ATTACHMENT.Magnification = 3
ATTACHMENT.ViewModelFovMultiplier = 0.55
mwc_ghosts_attachments.MakeShared(ATTACHMENT, "acog", "optic")

function ATTACHMENT:Render(weapon)
    if IsValid(self.m_Model) then
        local lens = self.m_Model:FindBodygroupByName("lens")
        if lens >= 0 then self.m_Model:SetBodygroup(lens, 1) end
    end
    mwc_scopes.DrawAttachmentDot(self, weapon)
end
