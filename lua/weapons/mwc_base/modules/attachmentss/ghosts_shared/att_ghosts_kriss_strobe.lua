ATTACHMENT.Base = "att_ghosts_builtin_light"
ATTACHMENT.Name = "Strobe Light"
ATTACHMENT.Description = "Built-in strobe light. Press the flashlight key to flash it, blinding whoever is in front "
    .. "of it. Recharges for 25 seconds."
ATTACHMENT.LightAttachment = "muzzle"
ATTACHMENT.LightOffset = Vector(2, 0.5, 0.5) * 0.375

local NW_FLASH = "MWC_StrobeFlash"
local COOLDOWN = 25
local POP, HOLD = 0.15, 0.03
local SPOT_START, SPOT_END, SPOT_LENGTH = 5, 600, 2000
local SPOT_COLOR = Color(87, 165, 210)

require("mwc_ghosts_strobe")

if SERVER then
    local CONE_COS = math.cos(math.atan((SPOT_END - SPOT_START) / SPOT_LENGTH))
    local DRY_CLICK = "mwc_dryfire.iw6_smg_plr"

    function ATTACHMENT:OnLightKey(weapon, ply)
        local now = CurTime()
        local recharging = now < weapon:GetNWFloat(NW_FLASH, -COOLDOWN) + COOLDOWN
        if recharging or weapon:HasFlag("Holstering") or now < ply:GetNWFloat("MW19_EMPEffect", 0) then
            local filter = RecipientFilter()
            filter:AddPlayer(ply)
            weapon:EmitSound(DRY_CLICK, nil, nil, nil, nil, nil, nil, filter)
            return
        end
        weapon:SetNWFloat(NW_FLASH, now)
        weapon:EmitSound("mwc_ghosts_attachment.strobe_on")
        timer.Simple(POP, function()
            if IsValid(weapon) then weapon:EmitSound("mwc_ghosts_attachment.strobe_off") end
        end)
        mwc_ghosts_strobe.Blind(ply, SPOT_LENGTH, CONE_COS)
    end

    return
end

require("mwc_ghostsfx")
require("mwc_utils")

local EFFECT = "iw6:cnd_spotlight_strobe"
local SPOT_FOV = math.deg(math.atan((SPOT_END - SPOT_START) / SPOT_LENGTH)) * 2
local LATE = 1
local GLOW_ONCE = 0.05
local ZERO_ANG = Angle(0, 0, 0)

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

local function isDepthPass(flags)
    flags = flags or STUDIO_RENDER
    return bit.band(flags, STUDIO_SSAODEPTHTEXTURE) ~= 0 or bit.band(flags, STUDIO_SHADOWDEPTHTEXTURE) ~= 0
end

local function strength(age)
    if age <= HOLD then return 1 end
    return math.max(0, 1 - (age - HOLD) / (POP - HOLD))
end

local function newFlash(att, weapon, seenKey)
    local flashAt = weapon:GetNWFloat(NW_FLASH, 0)
    if flashAt == 0 or att[seenKey] == flashAt then return false end
    att[seenKey] = flashAt
    return CurTime() - flashAt < LATE
end

local function glowOnce(ent, attachment, isView, weapon)
    local handle = mwc_ghostsfx.Play(EFFECT, ent, attachment, isView, 1, weapon)
    if handle then timer.Simple(GLOW_ONCE, function() mwc_ghostsfx.Stop(handle) end) end
end

function ATTACHMENT:Render(weapon, _, flags)
    if isDepthPass(flags) then return end
    local vm = weapon:GetViewModel()
    if not IsValid(vm) then return end

    if newFlash(self, weapon, "m_ViewFlashSeen") then
        if IsValid(self.m_PopProj) then self.m_PopProj:Remove() end
        local proj = ProjectedTexture()
        proj:SetTexture("effects/flashlight001")
        proj:SetFOV(SPOT_FOV)
        proj:SetFarZ(SPOT_LENGTH)
        proj:SetColor(SPOT_COLOR)
        self.m_PopProj, self.m_PopStart = proj, UnPredictedCurTime()
        timer.Simple(POP, function()
            if IsValid(proj) then proj:Remove() end
        end)
        glowOnce(vm, self.LightAttachment, true, weapon)
    end

    local proj = self.m_PopProj
    if not IsValid(proj) then return end
    local id = mwc_utils.LookupAttachmentCached(vm, self.LightAttachment)
    local tag = type(id) == "number" and vm:GetAttachment(id)
    if not tag or not tag.Ang then return end
    local pos = LocalToWorld(self.LightOffset, ZERO_ANG, tag.Pos, tag.Ang)
    self:UpdateFlashlightProj(proj, weapon, pos, tag.Ang, strength(UnPredictedCurTime() - self.m_PopStart))
end

function ATTACHMENT:WorldRender(weapon)
    if not newFlash(self, weapon, "m_WorldFlashSeen") then return end
    local id = mwc_utils.LookupAttachmentCached(weapon, self.LightAttachment)
    local tag = type(id) == "number" and weapon:GetAttachment(id)
    if not tag then return end
    local light = DynamicLight(weapon:EntIndex())
    if light then
        light.pos = tag.Pos
        light.r, light.g, light.b = SPOT_COLOR.r, SPOT_COLOR.g, SPOT_COLOR.b
        light.brightness = 2
        light.size = SPOT_END
        light.decay = SPOT_END / (POP - HOLD)
        light.dietime = CurTime() + POP
    end
    glowOnce(weapon, self.LightAttachment, false, weapon)
end

function ATTACHMENT:OnRemove(weapon)
    if IsValid(self.m_PopProj) then self.m_PopProj:Remove() end
    BaseClass.OnRemove(self, weapon)
end
