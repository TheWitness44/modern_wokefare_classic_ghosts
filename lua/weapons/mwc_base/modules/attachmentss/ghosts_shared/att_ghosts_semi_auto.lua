require("mwc_ghosts_attachments")
ATTACHMENT.Base = "att_ghosts_fire_control"
ATTACHMENT.Name = "Semi-Automatic (Ghosts)"
ATTACHMENT.Description = "Converts automatic fire to single shots with increased damage."
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/single_fire_360.png")
mwc_ghosts_attachments.MakeShared(ATTACHMENT, "firetypesingle")
