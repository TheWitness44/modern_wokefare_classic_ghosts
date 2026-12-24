require("mwc_ghosts_attachments")
ATTACHMENT.Base = "att_optic"
ATTACHMENT.Name = "L115A3 Scope (Ghosts)"
ATTACHMENT.Description = "A sniper scope for precision at long range. Supports three zoom levels with the Variable "
    .. "Zoom Lens."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/vzscope.mdl")
ATTACHMENT.Icon = Material("mwc/icons/ghosts_l115/weapon")
ATTACHMENT.Reticle = {Material = Material("models/mwc/ghosts_shared/vzscope_reticle"), Size = 3000, Distance = 100,
    Color = Color(255, 255, 255, 255), Attachment = "reticle", LensRadius = 0.663, LensScale = 1.15,
    Surround = Color(0, 0, 0, 255)}
ATTACHMENT.Magnification = 6
ATTACHMENT.Optic = {HideModel = Model("models/weapons/mwc/ghosts_shared/vzscope_hide.mdl"),
    LensHideMaterial = Material("models/mwc/ghosts_shared/vzscope_lens_rt"), LensBodygroup = "lens",
    FOV = 15, Thermal = false, HideWeapon = false}
ATTACHMENT.GhostsVariableZoomFOVs = {25, 15, 8}
mwc_ghosts_attachments.MakeShared(ATTACHMENT, "l115a3vzscope", "optic")

function ATTACHMENT:Stats(weapon)
    mwc_ghosts_attachments.ApplyStats(self, weapon)
    weapon.Zoom.GhostsADSFOV = self.Optic.FOV
    weapon.Zoom.FovMultiplier = self.Optic.FOV / 65
    weapon.Zoom.CanHoldBreath = true
end
