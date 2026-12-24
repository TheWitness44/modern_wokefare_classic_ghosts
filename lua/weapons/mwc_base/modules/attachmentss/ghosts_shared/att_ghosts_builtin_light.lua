require("mwc_utils")

ATTACHMENT.Base = "att_laser"
ATTACHMENT.Name = "Weapon Flashlight"
ATTACHMENT.Description = "Built-in weapon flashlight. Press the flashlight key to toggle it on and off."
ATTACHMENT.Icon = Material("mwc/attachments/icons/laser/icon_attachment_laser01.vmt")
ATTACHMENT.RenderWithoutModel = true

ATTACHMENT.Flashlight = {
    FlashlightMaterial = Material("effects/flashlight001.vmt"),
    Color = Color(255, 255, 255, 255),
    Attachment = "muzzle"
}
ATTACHMENT.LightFlags = {"FlashlightOn"}
ATTACHMENT.LightModes = {{"FlashlightOn"}}
ATTACHMENT.LightOffset = Vector(0, 0, 0)

if SERVER then return end

local ZERO_ANG = Angle(0, 0, 0)
local AKIMBO_BRIGHTNESS = 0.7

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

local function isDepthPass(flags)
    flags = flags or STUDIO_RENDER
    return bit.band(flags, STUDIO_SSAODEPTHTEXTURE) ~= 0 or bit.band(flags, STUDIO_SHADOWDEPTHTEXTURE) ~= 0
end

local function cleanupLens(lens)
    if not lens then return end
    if IsValid(lens.Proj) then lens.Proj:Remove() end
    if IsValid(lens.Particle) then lens.Particle:StopEmissionAndDestroyImmediately() end
    lens.Proj, lens.Particle = nil, nil
end

local function cleanup(att)
    local lenses = att.m_BuiltinLenses
    if not lenses then return end
    cleanupLens(lenses.Right)
    cleanupLens(lenses.Left)
end

local function lensFrame(vm, attachmentName, boneName)
    if boneName then
        local bone = vm:LookupBone(boneName)
        local m = bone and vm:GetBoneMatrix(bone)
        if not m then return end
        return m:GetTranslation(), m:GetAngles()
    end
    local movedBone, movedOffset = mwc_utils.MovedAttachmentBone(vm, attachmentName)
    if movedBone then return mwc_utils.MovedAttachmentPoint(vm, movedBone, movedOffset) end
    local attId = mwc_utils.LookupAttachmentCached(vm, attachmentName)
    if type(attId) ~= "number" then return end
    local tag = vm:GetAttachment(attId)
    if not tag or not tag.Ang then return end
    return tag.Pos, tag.Ang
end

local function lensFrames(vm, attachmentName, boneName, particleAttachment)
    local origin, ang = lensFrame(vm, attachmentName, boneName)
    if not origin then return end
    local frames = {origin = origin, ang = ang}
    if mwc_utils.MovedAttachmentBone(vm, particleAttachment) ~= nil then
        frames.moved = true
        frames.glowPos, frames.glowAng = lensFrame(vm, particleAttachment)
    end
    return frames
end

local function drawLens(att, weapon, vm, key, frames, particleAttachment, brightness)
    att.m_BuiltinLenses = att.m_BuiltinLenses or {}
    local lens = att.m_BuiltinLenses[key] or {}
    att.m_BuiltinLenses[key] = lens

    if not frames then
        cleanupLens(lens)
        return
    end
    local ang = frames.ang
    local pos = LocalToWorld(att.LightOffset, ZERO_ANG, frames.origin, ang)

    local moved = frames.moved
    if not IsValid(lens.Particle) then
        local p
        if moved then
            p = CreateParticleSystem(vm, "flashlight_mw19", PATTACH_CUSTOMORIGIN)
        else
            local id = mwc_utils.LookupAttachmentCached(vm, particleAttachment)
            p = type(id) == "number" and CreateParticleSystem(vm, "flashlight_mw19", PATTACH_POINT_FOLLOW, id)
        end
        if IsValid(p) then
            p:StartEmission()
            p:SetShouldDraw(false)
            p:SetIsViewModelEffect(true)
            lens.Particle = p
        end
    end

    if IsValid(lens.Particle) then
        local glowPos, glowAng = frames.glowPos, frames.glowAng
        if glowPos then
            lens.Particle:SetControlPoint(0, glowPos)
            lens.Particle:SetControlPointOrientation(0, glowAng:Forward(), glowAng:Right(), glowAng:Up())
        end
        lens.Particle:SetControlPoint(1, pos + ang:Forward() * 0.25)
        lens.Particle:SetControlPointOrientation(1, ang:Forward(), ang:Right(), ang:Up())
        lens.Particle:Render()
    end

    if not IsValid(lens.Proj) then
        local proj = ProjectedTexture()
        proj:SetFOV(50)
        proj:SetTexture("effects/flashlight001")
        lens.Proj = proj
    end

    att:UpdateFlashlightProj(lens.Proj, weapon, pos, ang, brightness)
end

function ATTACHMENT:Render(weapon, _, flags)
    if isDepthPass(flags) then return end

    local owner = weapon:GetOwner()
    local empActive = CurTime() < LocalPlayer():GetNWFloat("MW19_EMPEffect", CurTime())
    if empActive or not weapon:HasFlag("FlashlightOn") or not IsValid(owner)
        or owner:FlashlightIsOn() or weapon:HasFlag("Holstering") then
        cleanup(self)
        return
    end

    local vm = weapon:GetViewModel()
    if not IsValid(vm) then
        cleanup(self)
        return
    end

    local akimbo = self.AkimboLightAttachment ~= nil and weapon.IsAkimbo ~= nil and weapon:IsAkimbo()
    local brightness = akimbo and AKIMBO_BRIGHTNESS or 1
    local right = lensFrames(vm, self.LightAttachment, self.LightBone, "muzzle")
    local left = akimbo and lensFrames(vm, self.AkimboLightAttachment, nil, self.AkimboLightAttachment) or nil
    drawLens(self, weapon, vm, "Right", right, "muzzle", brightness)
    if akimbo then
        drawLens(self, weapon, vm, "Left", left, self.AkimboLightAttachment, brightness)
    elseif self.m_BuiltinLenses then
        cleanupLens(self.m_BuiltinLenses.Left)
    end
end

function ATTACHMENT:OnRemove(weapon)
    cleanup(self)
    BaseClass.OnRemove(self, weapon)
end
