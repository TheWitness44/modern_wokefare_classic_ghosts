require("mwc_utils")
require("mwc_ghosts_attachments")
require("mwc_scopes")
require("mwc_hybrid_tilt")
ATTACHMENT.Base = "att_sight_reticle"
ATTACHMENT.Name = "VMR"
ATTACHMENT.Description = "A reflex sight with a variable magnification. Toggle between zoom levels."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/vmr.mdl")
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/scope_vmr_360.png")
ATTACHMENT.Reticle = {Material = Material("models/mwc/ghosts_shared/vmr_reticle"), Size = 36, Distance = 100,
    Color = Color(255, 255, 255, 255), Attachment = "reticle", Rotation = 180}
local TOGGLE_CURVES = {
    On = {
        {0, 0, 0, 0, 0, 0},
        {-0.1223, -0.208, 0.1411, -0.3648, 0.7044, -1.5306},
        {-0.2461, -0.3948, 0.213, -0.7641, 1.4051, -2.4473},
        {0.2128, -3.0146, 0.0846, -1.0723, 1.7841, 17.5865},
        {0.6745, -2.8818, -0.2312, -0.5721, 0.4271, 24.4573},
        {0.433, -1.6925, -0.0146, -0.3032, -0.0293, 16.2959},
        {0.2067, 0.014, 0.139, -0.0854, -0.2072, 1.1333},
        {0.0601, 0.8503, 0.013, 0.0509, -0.2554, -7.0234},
        {0.0331, 0.5052, 0.0026, 0.0898, -0.2066, -4.5617},
        {0.0151, 0.1872, -0.0313, 0.0685, -0.092, -1.8326},
        {-0.0028, -0.1325, 0.0031, 0.0279, 0.0176, 0.3707},
        {0.0003, -0.2222, -0.0016, -0.0008, 0.0699, 1.2835},
        {0.0002, -0.1599, -0.0019, -0.0004, 0.0525, 0.8621},
        {0.0002, -0.0971, -0.0022, -0.0001, 0.035, 0.4407},
        {0.0001, -0.034, -0.0023, 0, 0.0175, 0.0192},
        {0, 0.0295, -0.0023, 0, 0, -0.4022},
        {0.0006, 0.0214, 0.0101, 0.0035, 0, -0.4389},
        {0.0011, 0.0133, 0.0225, 0.007, 0, -0.4756},
        {0.0016, 0.01, 0.0161, 0.0122, 0, -0.3567},
        {0.0021, 0.0066, 0.0097, 0.0175, 0, -0.2378},
        {0.0026, 0.0033, 0.0034, 0.0227, 0, -0.1189},
        {0, 0, 0, 0, 0, 0}
    },
    Off = {
        {0, 0, 0, 0, 0, 0},
        {0.2016, 1.9976, -0.1499, 1.5464, -0.03, -24.3831},
        {0.0314, 2.418, -1.0756, 1.1128, -0.0622, -38.8293},
        {-0.235, 2.6384, -1.872, 0.3261, 1.0666, -46.6031},
        {-0.5532, 2.6225, -2.237, -0.1894, 3.2413, -49.4799},
        {-0.7387, 2.417, -2.2897, -0.2953, 4.6581, -49.4897},
        {-0.7029, 1.1106, -1.2374, -0.2974, 5.1875, -34.9249},
        {-0.5633, 0.1024, -0.5968, -0.2366, 4.7837, -21.8039},
        {-0.4053, -0.5185, -0.2557, -0.1439, 3.6797, -10.3653},
        {-0.2812, -0.7998, -0.1502, -0.0491, 2.2426, -1.4211},
        {-0.1996, -0.7005, -0.1715, 0.0013, 0.8011, 2.8191},
        {-0.1155, -0.3136, -0.1221, 0.0112, 0.1716, 1.8396},
        {-0.0328, -0.0474, -0.0354, 0.007, 0.0105, 0.0175},
        {0, 0.0571, -0.0152, 0, 0, -0.9617},
        {0, 0.0498, -0.0133, 0, 0, -0.8419},
        {0, 0.0426, -0.0114, 0, 0, -0.7222},
        {0, 0.0354, -0.0094, 0, 0, -0.6024},
        {0, 0.0283, -0.0075, 0, 0, -0.4826},
        {0, 0.0211, -0.0056, 0, 0, -0.362},
        {0, 0.0141, -0.0037, 0, 0, -0.2413},
        {0, 0.007, -0.0019, 0, 0, -0.1207},
        {0, 0, 0, 0, 0, 0}
    }
}
ATTACHMENT.ReticleHybrid = {Material = Material("models/mwc/ghosts_shared/vmr_reticle"), Size = 36, Distance = 100,
    Color = Color(255, 255, 255, 255), Attachment = "reticle", Rotation = 180,
    OffAnimation = "Hybrid_Toggle_On", OnAnimation = "Hybrid_Toggle_Off",
    OffSwitchDelay = 4 / 30, OnSwitchDelay = 2 / 30, SwitchDuration = 4 / 30,
    ToggleTilt = true, ToggleCurves = TOGGLE_CURVES, AdsOnly = true}
ATTACHMENT.AdsMotion = "hybrid"
ATTACHMENT.AdsMotionFallback = "reflex"
mwc_ghosts_attachments.MakeShared(ATTACHMENT, "hybrid", "optic")

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

local TOGGLES = {
    Hybrid_Toggle_On = {21 / 30, Sound("mwc_ghosts_attachment.hybrid_toggle_on")},
    Hybrid_Toggle_Off = {21 / 30, Sound("mwc_ghosts_attachment.hybrid_toggle_off")}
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
    mwc_scopes.DrawAttachmentDot(self, weapon)
end
