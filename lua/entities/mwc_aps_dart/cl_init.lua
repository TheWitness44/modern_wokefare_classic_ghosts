include("shared.lua")

local WATER_CONTENTS_BIT = 32
local AIR_TRACER_MAT = Material("sprites/orangecore1_gmod")
local UW_TRACER_MAT = Material("trails/smoke")
local UW_COLOR = Color(210, 240, 255, 200)
local AIR_STREAK_TIME = 36 / 13976
local AIR_STREAK_FADE = 0.85
local ROD_HALF = 3.5
local STUCK_GLOW_MAT = Material("sprites/light_glow02_add")
local STUCK_GLOW_COLOR = Color(255, 40, 30, 255)

local LAUNCH_BLEND = 256
local MUZZLE = "muzzle"
local LAUNCH_WAIT = 0.25
local TRAIL_LIFE = 0.25
local TRAIL_WIDTH = 2.0
local TRAIL_COLOR = Color(210, 240, 255, 130)
local TRAIL_MAX = 48

ENT.RenderGroup = RENDERGROUP_TRANSLUCENT

local function inWater(pos)
    return bit.band(tonumber(util.PointContents(pos)) or 0, WATER_CONTENTS_BIT) ~= 0
end

local function findAttachment(ent, name)
    if not IsValid(ent) then return end
    local id = ent:LookupAttachment(name)
    if id and id > 0 then return ent, id end
    for _, child in ipairs(ent:GetChildren()) do
        local e, i = findAttachment(child, name)
        if i then return e, i end
    end
end

local function attachmentPos(ent, name)
    local e, id = findAttachment(ent, name)
    local attachment = e and e:GetAttachment(id)
    return attachment and attachment.Pos or nil
end

local function gunMuzzle(owner)
    local weapon = owner:GetActiveWeapon()
    if not IsValid(weapon) then return nil end
    if owner ~= LocalPlayer() or owner:ShouldDrawLocalPlayer() then
        if IsValid(weapon.MWBTPIK_Model) then
            local pos = attachmentPos(weapon.MWBTPIK_Model, MUZZLE)
            if pos then return pos end
        end
        return attachmentPos(weapon, MUZZLE)
    end
    local vm = weapon.GetViewModel and weapon:GetViewModel()
    local pos = attachmentPos(vm, MUZZLE)
    if not pos then return nil end
    local setup = render.GetViewSetup()
    if not setup or not setup.angles or not setup.origin then return nil end
    local k = math.tan(math.rad(setup.fov * 0.5)) / math.tan(math.rad((setup.fovviewmodel or setup.fov) * 0.5))
    local forward = setup.angles:Forward()
    local rel = pos - setup.origin
    local along = forward * rel:Dot(forward)
    return setup.origin + along + (rel - along) * k
end

local SIM_STEP = 1 / 66
local SIM_MAX_STEPS = 64

function ENT:Fly()
    local now = CurTime()
    if not self.m_SimPos then
        local launchTime = self:GetLaunchTime()
        if launchTime > 0 then
            self.m_SimPos, self.m_SimVel, self.m_SimTime = self:GetLaunchPos(), self:GetLaunchVel(), launchTime
        else
            self.m_SimPos, self.m_SimVel, self.m_SimTime = self:GetPos(), self:GetForward() * 2600, now
        end
        self.m_Flight = self.NewFlight(self.m_SimVel, self:GetTumbleSeed(), self:GetLaunchedDry(),
            self:GetWaterSpeedCap(), self:GetDartKind())
    end
    if self.m_SimStopped then return end
    local owner = self:GetOwner()
    local steps = 0
    while self.m_SimTime < now and steps < SIM_MAX_STEPS do
        local dt = math.min(SIM_STEP, now - self.m_SimTime)
        local pos = self.m_SimPos
        local nextPos, vel = self.FlightStep(pos, self.m_SimVel, dt, self.m_Flight)
        local tr = util.TraceLine({start = pos, endpos = nextPos, filter = {owner, self}})
        self.m_SimTime = self.m_SimTime + dt
        if tr.Hit then
            self.m_SimPos, self.m_SimStopped = tr.HitPos, true
            return
        end
        self.m_SimPos, self.m_SimVel = nextPos, vel
        steps = steps + 1
    end
    if self.m_SimTime < now then self.m_SimTime = now end
end

function ENT:SettleLaunch()
    if self.m_LaunchSettled then return end
    local owner = self:GetOwner()
    if not IsValid(owner) or not owner:IsPlayer() then
        self.m_LaunchSeen = self.m_LaunchSeen or CurTime()
        self.m_LaunchSettled = CurTime() - self.m_LaunchSeen > LAUNCH_WAIT
        return
    end
    self.m_LaunchSettled = true
    local muzzle = gunMuzzle(owner)
    if not muzzle then return end
    local tr = util.TraceLine({start = owner:EyePos(), endpos = muzzle, filter = {owner, self}})
    if tr.Hit then return end
    self:Fly()
    local from = self:GetLaunchTime() > 0 and self:GetLaunchPos() or self.m_SimPos
    self.m_LaunchFrom, self.m_LaunchGap = from, muzzle - from
    if self.Trail and inWater(muzzle) then
        table.insert(self.Trail, 1, {pos = muzzle, t = CurTime()})
    end
end

function ENT:DrawnPosDir()
    if self:GetStuck() then return self:GetPos(), self:GetForward() end
    self:Fly()
    local pos = self.m_SimPos
    local vel = self.m_SimVel
    local fwd = vel:LengthSqr() > 1 and vel:GetNormalized() or self:GetForward()
    local from = self.m_LaunchFrom
    if not from then return pos, fwd end
    local f = pos:Distance(from) / LAUNCH_BLEND
    if f >= 1 then return pos, fwd end
    local gap = self.m_LaunchGap
    local drawn = pos + gap * (1 - f * f * (3 - 2 * f))
    local dir = fwd - gap * (6 * f * (1 - f) / LAUNCH_BLEND)
    return drawn, dir:GetNormalized()
end

function ENT:Initialize()
    self.NextBubble = 0
    self.Trail = {}
    self:SettleLaunch()
end

function ENT:Draw()
end

local function drawTrail(trail, now)
    local n = #trail
    if n < 2 then return end
    render.SetMaterial(UW_TRACER_MAT)
    render.StartBeam(n)
    for i = 1, n do
        local p = trail[i]
        local life = math.Clamp(1 - (now - p.t) / TRAIL_LIFE, 0, 1)
        render.AddBeam(p.pos, TRAIL_WIDTH * life, (i - 1) / (n - 1),
            Color(TRAIL_COLOR.r, TRAIL_COLOR.g, TRAIL_COLOR.b, TRAIL_COLOR.a * life))
    end
    render.EndBeam()
end

function ENT:DrawTranslucent()
    local pos, fwd = self:DrawnPosDir()

    if self:GetStuck() then
        local stuckFor = CurTime() - (self.m_StuckAt or CurTime())
        render.SetMaterial(AIR_TRACER_MAT)
        render.DrawBeam(pos - fwd * ROD_HALF * 2, pos, 0.9, 0, 1, Color(255, 235, 200, 255))
        if math.sin(stuckFor * (12 + stuckFor * 40)) > 0 then
            render.SetMaterial(STUCK_GLOW_MAT)
            render.DrawSprite(pos - fwd * ROD_HALF * 2, 6, 6, STUCK_GLOW_COLOR)
        end
        return
    end

    if inWater(pos) then
        drawTrail(self.Trail, CurTime())
        render.SetMaterial(UW_TRACER_MAT)
        render.DrawBeam(pos - fwd * 28, pos, 1.4, 0, 1, UW_COLOR)
    else
        local flight = self.m_Flight
        local tumble = flight and flight.tumble or 0
        local speed = self.m_SimVel and self.m_SimVel:Length() or 0
        local streak = math.Clamp(speed * AIR_STREAK_TIME, 2, 36)
        render.SetMaterial(AIR_TRACER_MAT)
        render.DrawBeam(pos - fwd * streak, pos, 0.9, 0, 0.5,
            Color(255, 255, 255, 255 * (1 - AIR_STREAK_FADE * tumble)))
        local up, side = flight and flight.up, flight and flight.side
        if up and side and tumble > 0 then
            local a = flight.spin * flight.airTime
            local across = up - fwd * up:Dot(fwd)
            if across:LengthSqr() < 1e-4 then across = side - fwd * side:Dot(fwd) end
            across:Normalize()
            local axis = fwd * math.cos(a) + across * math.sin(a)
            render.DrawBeam(pos - axis * ROD_HALF, pos + axis * ROD_HALF, 0.9, 0, 1,
                Color(255, 235, 200, 255 * tumble))
        end
    end
end

function ENT:Think()
    self:SettleLaunch()
    local now = CurTime()
    if self:GetStuck() then
        self.m_StuckAt = self.m_StuckAt or now
        self.Trail = {}
        local p = self:GetPos()
        self:SetRenderBoundsWS(p - Vector(16, 16, 16), p + Vector(16, 16, 16))
        return
    end
    local pos = self:DrawnPosDir()
    local wet = inWater(pos)

    local trail = self.Trail
    while trail[1] and now - trail[1].t > TRAIL_LIFE do
        table.remove(trail, 1)
    end
    if wet then
        trail[#trail + 1] = {pos = pos, t = now}
        if #trail > TRAIL_MAX then table.remove(trail, 1) end
    end

    local mins, maxs = pos - Vector(40, 40, 40), pos + Vector(40, 40, 40)
    for i = 1, #trail do
        local p = trail[i].pos
        mins.x, mins.y, mins.z = math.min(mins.x, p.x), math.min(mins.y, p.y), math.min(mins.z, p.z)
        maxs.x, maxs.y, maxs.z = math.max(maxs.x, p.x), math.max(maxs.y, p.y), math.max(maxs.z, p.z)
    end
    self:SetRenderBoundsWS(mins, maxs)

    if now < (self.NextBubble or 0) or not wet then return end
    self.NextBubble = now + 0.015

    local emitter = ParticleEmitter(pos)
    if not emitter then return end
    local p = emitter:Add("effects/bubble", pos)
    if p then
        p:SetVelocity(VectorRand() * 14 + Vector(0, 0, 28))
        p:SetDieTime(math.Rand(0.25, 0.55))
        p:SetStartAlpha(180)
        p:SetEndAlpha(0)
        p:SetStartSize(math.Rand(1.2, 2.4))
        p:SetEndSize(math.Rand(0.4, 1.0))
        p:SetColor(215, 240, 255)
    end
    emitter:Finish()
end
