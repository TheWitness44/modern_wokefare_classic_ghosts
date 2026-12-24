require("mwc_utils")
require("mwc_ghosts_attachments")
require("mwc_scopes")
require("mwc_hybrid_tilt")
ATTACHMENT.Base = "att_optic"
ATTACHMENT.Name = "Thermal Hybrid (Ghosts)"
ATTACHMENT.Description = "A thermal scope that highlights targets. Flips aside for a red dot sight."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/thermal_hybrid.mdl")
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/weapon_attachment_thermal_360.png")
ATTACHMENT.Reticle = {Material = Material("models/mwc/ghosts_shared/thermal_reticle_mul"), Size = 3000,
    Distance = 100, Color = Color(255, 255, 255, 255), Attachment = "reticle", LensRadius = 0.54, LensScale = 1.15,
    Surround = Color(0, 0, 0, 255)}
ATTACHMENT.Magnification = 3
ATTACHMENT.Optic = {HideModel = Model("models/weapons/mwc/ghosts_shared/thermal_hide.mdl"),
    LensHideMaterial = Material("models/mwc/ghosts_shared/thermal_lens_rt"), LensBodygroup = "lens",
    FOV = 20, Thermal = true, ThermalStyle = "classic", HideWeapon = false}
ATTACHMENT.ReticleHybrid = {Material = Material("models/mwc/ghosts_shared/thermal_hybrid_dot"), Size = 36,
    Distance = 100, Color = Color(255, 255, 255, 255), Attachment = "reticle_dot",
    OffAnimation = "Thermal_Toggle_On", OnAnimation = "Thermal_Toggle_Off",
    OffSwitchDelay = 3 / 30, OnSwitchDelay = 3 / 30, SwitchDuration = 4 / 30, ToggleTilt = true, AdsOnly = true}
mwc_ghosts_attachments.MakeShared(ATTACHMENT, "thermal", "optic")

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

local FLIP_TIME, UNFLIP_TIME = 26 / 30, 23 / 30

local TOGGLES = {
    Thermal_Toggle_On = {FLIP_TIME, Sound("mwc_ghosts_attachment.thermal_toggle_off")},
    Thermal_Toggle_Off = {UNFLIP_TIME, Sound("mwc_ghosts_attachment.thermal_toggle_on")}
}

local function toggleHold(idle, length, sound)
    return {Base = idle, Fps = 30, Length = length,
        Events = {{Time = 0, Callback = function(weapon) weapon:DoSound(sound) end}}}
end

function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)
    local animations = weapon.Animations
    local suffixes = {""}
    for name in pairs(animations) do
        local suffix = string.match(name, "^Idle(_.+)$")
        if suffix then suffixes[#suffixes + 1] = suffix end
    end
    for name, toggle in pairs(TOGGLES) do
        for _, suffix in ipairs(suffixes) do
            if not animations[name .. suffix] then
                animations[name .. suffix] = toggleHold("Idle" .. suffix, toggle[1], toggle[2])
            end
        end
    end
end

if SERVER then return end

local ALTERNATE = 0.3

function ATTACHMENT:UpdateFlip(weapon, model)
    model = model or self.m_Model
    if not IsValid(model) then return end
    local name, cycle = mwc_hybrid_tilt.GetFlipState(weapon)
    self.m_FlipSequences = self.m_FlipSequences or {}
    local sequence = self.m_FlipSequences[name] or model:LookupSequence(name)
    self.m_FlipSequences[name] = sequence
    if model:GetSequence() ~= sequence then model:ResetSequence(sequence) end
    model:SetPlaybackRate(0)
    model:SetCycle(math.Clamp(cycle, 0, 1))
    model:InvalidateBoneCache()
end

local ATT = rawget(_G, "ATTACHMENT")

function ATT:PreWorldModelRender(weapon, tpModel)
    if not IsValid(tpModel) then return end
    self:UpdateFlip(weapon, tpModel)
    tpModel:SetupBones()
end

function ATTACHMENT:Render(weapon)
    if not IsValid(self.m_Model) then return end
    self:UpdateFlip(weapon)
    if weapon:GetAimModeDelta() <= ALTERNATE then
        BaseClass.Render(self, weapon)
        return
    end

    local lensGroup = self.m_Model:FindBodygroupByName(self.Optic.LensBodygroup)
    if lensGroup >= 0 then self.m_Model:SetBodygroup(lensGroup, 1) end
    self.m_Model:SetupBones()
    local att = mwc_utils.GetFastAttachment(self.m_Model, self.ReticleHybrid.Attachment)
    local reticle = self.Reticle
    self.Reticle = self.ReticleHybrid
    if not att or att.Pos == vector_origin then
        mwc_scopes.DrawCollimatedDot(self, weapon)
    else
        local frame = Matrix()
        frame:SetTranslation(att.Pos)
        frame:SetAngles(att.Ang)
        mwc_scopes.DrawCollimatedDot(self, weapon, att.Pos, frame)
    end
    self.Reticle = reticle
end
