require("mwc_ghosts_attachments")
ATTACHMENT.Base = "att_ghosts_barrel"
ATTACHMENT.Name = "Chrome Lined (Ghosts)"
ATTACHMENT.Description = "Increases damage at the cost of greater recoil and idle sway. Cannot be combined with fire "
    .. "control attachments."
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/chrome_lined_360.png")
ATTACHMENT.ExcludedByCategories = {"Fire Control"}
mwc_ghosts_attachments.MakeShared(ATTACHMENT, "barrelbored")
