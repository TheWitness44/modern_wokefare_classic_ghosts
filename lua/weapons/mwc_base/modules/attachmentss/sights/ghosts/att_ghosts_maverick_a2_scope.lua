ATTACHMENT.Base = "att_optic"
ATTACHMENT.Name = "RM-22 SPR Scope"
ATTACHMENT.Description = "The RM-22 SPR's standard sniper scope. Supports three zoom levels with the Variable Zoom Lens."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/maverick_a2_scope.mdl")
ATTACHMENT.Icon = Material("mwc/icons/ghosts_maverick_a2/weapon")
ATTACHMENT.Bodygroups = {}
ATTACHMENT.AttachmentBodygroups = {}
ATTACHMENT.AimPos = Vector(0, 0, 0)
ATTACHMENT.AimAng = Angle(0, 0, 0)
ATTACHMENT.Magnification = 6
ATTACHMENT.Optic = {
    HideModel = Model("models/weapons/mwc/ghosts_shared/maverick_a2_scope_hide.mdl"),
    LensHideMaterial = Material("models/mwc/ghosts_iw6_scopes/maverick_a2_lens_rt"),
    LensBodygroup = "lens", FOV = 15, Thermal = false, HideWeapon = false
}
ATTACHMENT.Reticle = {
    Material = Material("models/mwc/ghosts_iw6_scopes/maverick_a2_hud"), Size = 3000, Distance = 100,
    Color = Color(255, 255, 255, 255), Attachment = "reticle", AnchorPos = Vector(-4.8455, 0, 1.3424),
    LensRadius = 0.7642, LensScale = 1
}
ATTACHMENT.GhostsVariableZoomFOVs = {25, 15, 8}
ATTACHMENT.AdsMotion = "native_scope"
ATTACHMENT.OutlineEnemies = true

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Zoom.GhostsADSFOV = 15
    weapon.Zoom.FovMultiplier = 15 / 65
    weapon.Zoom.CanHoldBreath = true
end

if SERVER then return end

local HIDDEN, SHOWN = Vector(0, 0, 0), Vector(1, 1, 1)

function ATTACHMENT:DrawLensView()
    if MWC_GhostsOutline and MWC_GhostsOutline.Draw then
        MWC_GhostsOutline.Draw()
    end
end

function ATTACHMENT:Render(weapon, model, flags)
    local mdl = self.m_Model
    if IsValid(mdl) then
        if mdl.m_HipScreenBone == nil then mdl.m_HipScreenBone = mdl:LookupBone("tag_lense_hide") or -1 end
        local open = mwc_scopes.IsLensOpen(weapon, self)
        if mdl.m_HipScreenBone >= 0 and mdl.m_HipScreenHidden ~= open then
            mdl.m_HipScreenHidden = open
            mdl:ManipulateBoneScale(mdl.m_HipScreenBone, open and HIDDEN or SHOWN)
        end
    end
    BaseClass.Render(self, weapon, model, flags)
end
