require("mwc_ghosts_attachments")
ATTACHMENT.Base = "att_ghosts_fire_control"
ATTACHMENT.Name = "Full-Automatic (Ghosts)"
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/full_auto_360.png")
mwc_ghosts_attachments.MakeShared(ATTACHMENT, "firetypeauto")

function ATTACHMENT:Description(weapon)
    if weapon.GhostsAttachmentClass == "dmr" then
        return "Converts semi-automatic fire to full auto with a faster fire rate. Reduces damage and increases recoil."
    end
    if weapon.GhostsFullAutoDamage then
        return "Converts burst fire to full auto with a faster fire rate and reduced damage."
    end
    return "Converts fire to full auto."
end
