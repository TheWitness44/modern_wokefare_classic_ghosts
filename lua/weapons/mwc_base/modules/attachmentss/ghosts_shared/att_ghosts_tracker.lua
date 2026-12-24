require("mwc_utils")
require("mwc_ghosts_attachments")
require("mwc_scopes")
require("mwc_hybrid_tilt")
ATTACHMENT.Base = "att_sight_reticle"
ATTACHMENT.Name = "Tracker"
ATTACHMENT.Description = "A digital sight that highlights enemies. Toggle to switch to the iron sights."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/tracker.mdl")
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/scope_targetfinder_360.png")
ATTACHMENT.Reticle = {Material = Material("models/mwc/ghosts_shared/vmr_reticle"), Size = 0, Distance = 100,
    Color = Color(255, 255, 255, 0), Attachment = "reticle"}
local TOGGLE_CURVES = {
    On = {
        {0, 0, 0, 0, 0, 0},
        {0, 0, 0, 0, 0, 0},
        {1.1925, -0.0653, 0.1781, 0.5438, 0.0032, 0.3095},
        {2.0443, -0.1157, 0.4352, 1.0876, 0.0094, 0.6191},
        {2.0224, -0.1421, 0.5827, 1.3394, 0.0125, 0.7626},
        {0.9092, -0.048, 0.3785, 1.0806, 0.0095, 0.2589},
        {0.1238, 0.1288, -0.0016, 0.5211, 0.0039, -0.6819},
        {-0.4465, 0.2242, -0.1954, -0.042, 0.0004, -1.1856},
        {-0.6893, 0.1068, -0.1607, -0.3008, -0.002, -0.5665},
        {-0.6039, -0.0102, -0.0946, -0.2238, -0.0001, 0.0525},
        {-0.4232, -0.0618, -0.0321, -0.0804, -0.0002, 0.3392},
        {-0.2439, -0.0358, -0.013, -0.0536, -0.0001, 0.2261},
        {-0.0646, -0.0097, 0.0062, -0.0268, 0, 0.1131},
        {0, 0, 0, 0, 0, 0}
    },
    Off = {
        {0, 0, 0, 0, 0, 0},
        {0.6835, -0.0375, 0.1524, 0.3427, 0.0006, 0.1958},
        {1.8543, -0.106, 0.4272, 0.9897, 0.0084, 0.5631},
        {2.0131, -0.1421, 0.5773, 1.3394, 0.0125, 0.7626},
        {0.9049, -0.048, 0.3731, 1.0806, 0.0095, 0.2589},
        {0.1123, 0.1287, -0.0071, 0.5211, 0.0039, -0.6819},
        {-0.4554, 0.2241, -0.201, -0.042, 0.0004, -1.1856},
        {-0.6971, 0.1068, -0.1664, -0.3008, -0.002, -0.5665},
        {-0.6121, -0.0102, -0.1002, -0.2238, -0.0001, 0.0525},
        {-0.4322, -0.0618, -0.0378, -0.0804, -0.0002, 0.3392},
        {-0.2537, -0.0358, -0.0186, -0.0536, -0.0001, 0.2261},
        {-0.0752, -0.0097, 0.0005, -0.0268, 0, 0.1131},
        {0, 0, 0, 0, 0, 0}
    }
}
ATTACHMENT.ReticleHybrid = {Material = Material("models/mwc/ghosts_shared/vmr_reticle"), Size = 0, Distance = 100,
    Color = Color(255, 255, 255, 0), Attachment = "reticle",
    OffAnimation = "Tracker_Toggle_On", OnAnimation = "Tracker_Toggle_Off", ToggleTilt = true,
    ToggleCurves = TOGGLE_CURVES}
ATTACHMENT.OutlineEnemies = true
ATTACHMENT.AdsMotion = "tracker"
ATTACHMENT.AdsMotionFallback = "reflex"
mwc_ghosts_attachments.MakeShared(ATTACHMENT, "tracker", "optic")

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

local TOGGLES = {
    Tracker_Toggle_On = {0.467, Sound("mwc_ghosts_attachment.tracker_close")},
    Tracker_Toggle_Off = {0.433, Sound("mwc_ghosts_attachment.tracker_open")}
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

local FRONT_SIGHT_REST = 4.5
local FRONT_SIGHTS = {
    c_iw6_ak12 = {8.6434, 0.0122},
    c_iw6_ameli = {3.2098, 0},
    c_iw6_arx160 = {9.9518, -0.0304},
    c_iw6_bren = {8.6436, 0.0122},
    c_iw6_cbjms = {5.6123, -0.0401},
    c_iw6_fads = {3.1403, 0.1206},
    c_iw6_fp6 = {5.5, 0},
    c_iw6_g28 = {8.6435, 0.0123},
    c_iw6_gm6 = {11.5, 0},
    c_ghosts_ia2 = {8.6433, 0.0122},
    c_ghosts_l115 = {4.8, 0},
    c_iw6_k7 = {4.1376, 0.0122},
    c_iw6_kriss = {5.8663, 0.0122},
    c_iw6_lsat = {4.4347, 0.0121},
    c_iw6_m27 = {8.6434, 0.0122},
    c_iw6_magnum = {3.15, 0},
    c_iw6_maul = {3.55, 0},
    c_iw6_maverick = {8.0306, 0},
    c_iw6_maverick_a2 = {8.0306, 0},
    c_iw6_microtar = {5.5114, 0.002},
    c_iw6_mk14 = {8.6435, 0.0122},
    c_iw6_msbs = {10.4044, 0.0123},
    c_iw6_mts255 = {4.6, 0},
    c_iw6_pp19 = {4.5, 0},
    c_iw6_r5rgp = {5.2194, 0.0123},
    c_iw6_ripper = {6.85, 0, "j_extension", 2.463045},
    c_ghosts_ripper_t7 = {6.85, 0, "j_extension", 2.463045},
    c_iw6_sc2010 = {14.3469, -0.1277},
    c_iw6_svu = {8.6433, 0.0123},
    c_iw6_usr = {3.6, 0},
    c_iw6_uts15 = {5.5, 0},
    c_iw6_vepr = {7.2122, -0.0001},
    c_iw6_vks = {6.0, 0},
    c_iw3_g36c = {6.2, 0},
    c_iw3_m16a4 = {8.0, 0},
    c_iw3_m4 = {6.5, 0},
    c_aa12 = {5.5, 0},
    c_acr = {7.5, 0},
    c_f2000 = {4.5, 0},
    c_fal = {3.4, 0},
    c_famas = {5.5, 0},
    c_l86 = {3.5, 0},
    c_m16a4 = {7.0, 0},
    c_m200 = {4.0, 0},
    c_m21ebr = {4.2, 0},
    c_m240 = {4.5, 0},
    c_m4a1 = {6.5, 0},
    c_mg4 = {3.4, 0},
    c_mp5k = {4.5, 0},
    c_scarh = {7.0, 0},
    c_tar21 = {4.5, 0},
    c_tmp = {3.5, 0},
    c_ump45 = {6.0, 0},
    c_vector = {4.5, 0},
    c_wa2000 = {4.5, 0},
    c_iw5_acr = {7.5, 0},
    c_iw5_as50 = {7.5, 0},
    c_iw5_barrett = {8.0, 0},
    c_iw5_cm901 = {7.5, 0},
    c_iw5_fad = {6.0, 0},
    c_iw5_fmg9 = {4.1, 0},
    c_iw5_g36c = {4.8, 0},
    c_iw5_ksg = {7.0, 0},
    c_iw5_l118a = {6.0, 0},
    c_iw5_l86 = {3.8, 0},
    c_iw5_m16a4 = {7.0, 0},
    c_iw5_m4a1 = {7.0, 0},
    c_iw5_mg36 = {4.6, 0},
    c_iw5_mk46 = {3.8, 0},
    c_iw5_mp5 = {4.4, 0},
    c_iw5_mp7 = {5.5, 0},
    c_iw5_mp9 = {3.5, 0},
    c_iw5_msr = {7.5, 0},
    c_iw5_pm9 = {3.6, 0},
    c_iw5_rsass = {7.5, 0},
    c_iw5_scarl = {7.0, 0},
    c_iw5_striker = {3.8, 0},
    c_iw5_ump45 = {5.5, 0},
    c_mk14 = {5.0, 0}
}

local frontPos = Vector()

local function followDeltaX(model, weapon, followName, restOffset)
    local host = (model == weapon.m_TpModel or model:GetOwner() == weapon) and weapon
        or (weapon.GetViewModel and weapon:GetViewModel())
    if not host or not IsValid(host) then return 0 end
    if model.m_GhostsFollowVM ~= host then
        model.m_GhostsFollowVM = host
        local mount = weapon.UniversalSightMounts and weapon.UniversalSightMounts.att_ghosts_tracker
        local baseName = mount and ((host == weapon and mount.WorldBone) or mount.Bone) or "tag_target_finder"
        model.m_GhostsFollowBase = host:LookupBone(baseName)
        model.m_GhostsFollowBone = host:LookupBone(followName)
    end
    local baseBone, followBone = model.m_GhostsFollowBase, model.m_GhostsFollowBone
    if not baseBone or baseBone < 0 or not followBone or followBone < 0 then return 0 end
    local baseMat, followMat = host:GetBoneMatrix(baseBone), host:GetBoneMatrix(followBone)
    if not baseMat or not followMat then return 0 end
    return (baseMat:GetInverseTR() * followMat):GetTranslation().x - restOffset
end

local function placeFrontSight(model, weapon)
    local viewmodel = string.match(weapon.VModel or "", "([^/]+)%.mdl$")
    local spot = FRONT_SIGHTS[viewmodel]
    if not (spot and spot[3]) and model.m_GhostsFrontSightVM == viewmodel then return end
    model.m_GhostsFrontSightVM = viewmodel
    local bone = model.m_GhostsFrontSightBone
    if not bone then
        bone = model:LookupBone("j_frontironsight0_target_finder")
        model.m_GhostsFrontSightBone = bone
    end
    if not bone then return end
    if spot then
        local dx = spot[3] and followDeltaX(model, weapon, spot[3], spot[4]) or 0
        frontPos:SetUnpacked(spot[1] - FRONT_SIGHT_REST + dx, 0, spot[2])
        model:ManipulateBonePosition(bone, frontPos)
    else
        model:ManipulateBonePosition(bone, vector_origin)
    end
end

local ATT = rawget(_G, "ATTACHMENT")

function ATT:PreWorldModelRender(weapon, tpModel)
    if not IsValid(tpModel) then return end
    placeFrontSight(tpModel, weapon)
    self:UpdateFlip(weapon, tpModel)
    tpModel:SetupBones()
end

function ATTACHMENT:Render(weapon)
    local model = self.m_Model
    if not IsValid(model) then return end
    placeFrontSight(model, weapon)
    self:UpdateFlip(weapon)
    local lensGroup = model:FindBodygroupByName("lens")
    if lensGroup >= 0 and model:GetBodygroup(lensGroup) ~= 0 then model:SetBodygroup(lensGroup, 0) end
    model:SetupBones()
    model:DrawModel()
end

local OUTLINE = Color(255, 40, 40)
local RANGE_SQR = 6000 * 6000

local function outlinesAimed(ply)
    local weapon = ply:GetActiveWeapon()
    if not IsValid(weapon) or not weapon.GetAttachmentInUseForSlot or not weapon.m_CustomizationInUse then return false end
    if not weapon.GetAimDelta or weapon:GetAimDelta() < 0.95 or weapon:GetAimMode() ~= 0 then return false end
    for slot in pairs(weapon.m_CustomizationInUse) do
        local sight = weapon:GetAttachmentInUseForSlot(slot)
        if sight and sight.OutlineEnemies then return true end
    end
    return false
end

local ALLIES = {npc_citizen = true, npc_alyx = true, npc_barney = true, npc_monk = true, npc_vortigaunt = true,
    npc_dog = true, npc_eli = true, npc_kleiner = true, npc_mossman = true, npc_magnusson = true, npc_fisherman = true}

local function hostile(ent, ply)
    if ent == ply or ent:Health() <= 0 then return false end
    if ent:IsPlayer() then
        return not (GAMEMODE.TeamBased and ent:Team() == ply:Team())
    end
    return not ALLIES[ent:GetClass()]
end

hook.Add("PreDrawHalos", "mwc_ghosts_tracker_outlines", function()
    local ply = LocalPlayer()
    if not IsValid(ply) or not outlinesAimed(ply) then return end
    local eye = ply:EyePos()
    local targets = {}
    for _, ent in ents.Iterator() do
        if IsValid(ent) and (ent:IsNPC() or ent:IsPlayer() or ent:IsNextBot()) and not ent:IsDormant()
            and ent:GetPos():DistToSqr(eye) < RANGE_SQR and hostile(ent, ply) then
            targets[#targets + 1] = ent
        end
    end
    if #targets > 0 then halo.Add(targets, OUTLINE, 2, 2, 1, true, false) end
end)
