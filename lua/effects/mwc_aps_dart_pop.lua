local FLASH_MAT = "sprites/light_glow02_add"
local SPARK_MAT = "effects/spark"
local SMOKE_MAT = "particle/particle_smokegrenade"
local BUBBLE_MAT = "effects/bubble"
local SPARKS, PUFFS, BUBBLES = 8, 3, 6
local SPARK_GRAVITY = Vector(0, 0, -600)
local BUBBLE_GRAVITY = Vector(0, 0, 60)

local function addFlash(emitter, pos)
    local p = emitter:Add(FLASH_MAT, pos)
    if not p then return end
    p:SetDieTime(0.08)
    p:SetStartAlpha(110)
    p:SetEndAlpha(0)
    p:SetStartSize(20)
    p:SetEndSize(8)
    p:SetColor(255, 180, 110)
end

local function addBubbles(emitter, pos, normal)
    for _ = 1, BUBBLES do
        local p = emitter:Add(BUBBLE_MAT, pos + VectorRand() * 3)
        if p then
            p:SetVelocity(normal * math.Rand(20, 60) + VectorRand() * 20)
            p:SetDieTime(math.Rand(0.6, 1.2))
            p:SetStartAlpha(200)
            p:SetEndAlpha(0)
            local size = math.Rand(1, 3)
            p:SetStartSize(size)
            p:SetEndSize(size)
            p:SetGravity(BUBBLE_GRAVITY)
        end
    end
end

local function addSparks(emitter, pos, normal)
    for _ = 1, SPARKS do
        local p = emitter:Add(SPARK_MAT, pos)
        if p then
            p:SetVelocity((normal + VectorRand() * 0.8):GetNormalized() * math.Rand(120, 260))
            p:SetDieTime(math.Rand(0.15, 0.3))
            p:SetStartAlpha(200)
            p:SetEndAlpha(0)
            p:SetStartSize(1)
            p:SetEndSize(0)
            p:SetStartLength(6)
            p:SetEndLength(2)
            p:SetGravity(SPARK_GRAVITY)
            p:SetColor(255, 200, 140)
        end
    end
end

local function addSmoke(emitter, pos, normal)
    for _ = 1, PUFFS do
        local p = emitter:Add(SMOKE_MAT, pos + normal)
        if p then
            p:SetVelocity((normal + VectorRand() * 0.5):GetNormalized() * math.Rand(10, 30))
            p:SetAirResistance(60)
            p:SetDieTime(math.Rand(0.7, 1.1))
            p:SetStartAlpha(70)
            p:SetEndAlpha(0)
            p:SetStartSize(4)
            p:SetEndSize(math.Rand(18, 26))
            p:SetRoll(math.Rand(0, 360))
            p:SetRollDelta(math.Rand(-1, 1))
            local grey = math.random(90, 120)
            p:SetColor(grey, grey, grey)
        end
    end
end

function EFFECT:Init(data)
    local pos = data:GetOrigin()
    local normal = data:GetNormal()
    if normal:IsZero() then normal = Vector(0, 0, 1) end
    local emitter = ParticleEmitter(pos)
    if not emitter then return end
    local start = pos + normal
    addFlash(emitter, start)
    if bit.band(util.PointContents(pos) , CONTENTS_WATER ) ~= 0 then
        addBubbles(emitter, start, normal)
    else
        addSparks(emitter, start, normal)
        addSmoke(emitter, start, normal)
    end
    emitter:Finish()
end

function EFFECT:Think()
    return false
end

function EFFECT:Render()
end
