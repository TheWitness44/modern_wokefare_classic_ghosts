require("mwc_ghosts_attachments")
ATTACHMENT.Base = "att_ghosts_fire_control"
ATTACHMENT.Name = "Burst Fire (Ghosts)"
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/burst_fire_360.png")
mwc_ghosts_attachments.MakeShared(ATTACHMENT, "firetypeburst")

function ATTACHMENT:Description(weapon)
    if weapon.GhostsAttachmentClass == "dmr" then
        return "Converts fire to bursts with a faster fire rate and slightly reduced recoil. Damage is unchanged."
    end
    return "Converts automatic fire to bursts with a small damage increase and slightly reduced recoil."
end
