ATTACHMENT.Base = "att_optic"
ATTACHMENT.Magnification = 3
ATTACHMENT.Name = "Ghosts CQ-T Scope"
ATTACHMENT.Description = "A 3x CQ-T scope for precision at medium range."
ATTACHMENT.Model = Model("models/weapons/mwc/c_ghosts_ia2_scope.mdl")
ATTACHMENT.Icon = Material("mwc/icons/ghosts_ia2/scope.png")
ATTACHMENT.Bodygroups = {}
ATTACHMENT.AttachmentBodygroups = {}
ATTACHMENT.AimPos = Vector(0, 0, 0)
ATTACHMENT.AimAng = Angle(0, 0, 0)
ATTACHMENT.Optic = {
    HideModel = Model("models/weapons/mwc/c_ghosts_ia2_scope_hide.mdl"),
    LensHideMaterial = Material("models/mwc/ghosts_cqt/ghosts_cqt_lens_rt"),
    LensBodygroup = "lens", FOV = 25, Thermal = false, HideWeapon = false
}
ATTACHMENT.Reticle = {
    Material = Material("models/mwc/ghosts_cqt/reticle"), Size = 3000,
    Color = Color(255, 255, 255, 255), Attachment = "reticle",
    Surround = Color(0, 0, 0, 255)
}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Init(weapon)
    local mount = mwc_sight_mounts.Find(weapon, self)
    if mount and mount.Slide then
        self.VElement.Position = self.VElement.Position + mount.Slide
        self.AimPos = self.AimPos - Vector(0, mount.Slide.y, mount.Slide.z)
    end
    BaseClass.Init(self, weapon)
end

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Animations.Ads_In.Fps = weapon.Animations.Ads_In.Fps * 0.95
    weapon.Animations.Ads_Out.Fps = weapon.Animations.Ads_Out.Fps * 0.95
    weapon.Zoom.ViewModelFovMultiplier = weapon.Zoom.ViewModelFovMultiplier * 0.55
    weapon.Zoom.FovMultiplier = 0.4
    weapon.Zoom.CanHoldBreath = true
end
