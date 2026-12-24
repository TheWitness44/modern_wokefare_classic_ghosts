AddCSLuaFile()

local MAT_GLOW_CLOUDY = "mwc/ghosts_nx1_fx/orb_core"
local MAT_GLOW_SOFT = "mwc/ghosts_nx1_fx/orb_halo"
local MAT_VEIN_1 = "mwc/ghosts_venomx_fx/veiny_gas_01"
local MAT_VEIN_2 = "mwc/ghosts_venomx_fx/veiny_gas_02"
local MAT_MIST = "mwc/ghosts_venomx_fx/alien_mist"
local MAT_SPLASH_1 = "mwc/ghosts_venomx_fx/acid_splash"
local MAT_SPLASH_2 = "mwc/ghosts_venomx_fx/acid_splash_02"
local MAT_SPLASH_3 = "mwc/ghosts_venomx_fx/acid_splash_03"
local MAT_BUBBLE = "mwc/ghosts_venomx_fx/acid_bubble"

local function pickVein()
    return math.random(1, 2) == 1 and MAT_VEIN_1 or MAT_VEIN_2
end

local function pickSplash()
    return math.random(1, 2) == 1 and MAT_SPLASH_1 or MAT_SPLASH_2
end

local function ringOffset(minR, maxR, scale, minZ, maxZ)
    local a = math.Rand(0, math.pi * 2)
    local r = math.Rand(minR, maxR) * scale
    return Vector(math.cos(a) * r, math.sin(a) * r, math.Rand(minZ or 5, maxZ or 30) * scale)
end

function EFFECT:Init(data)
    local pos = data:GetOrigin()
    local normal = data:GetNormal()
    if normal:LengthSqr() < 0.01 then normal = Vector(0, 0, 1) end
    local scale = math.Clamp(data:GetScale() or 1, 0.25, 3)
    local flags = data:GetFlags() or 0

    local emitter = ParticleEmitter(pos, false)
    if not emitter then return end

    if flags == 3 then
        for i = 1, 2 do
            local s = emitter:Add(MAT_SPLASH_3, pos + VectorRand() * 2)
            if s then
                s:SetVelocity(normal * math.Rand(15, 40) + VectorRand() * 20)
                s:SetDieTime(math.Rand(0.15, 0.22))
                s:SetStartAlpha(185)
                s:SetEndAlpha(0)
                s:SetStartSize(math.Rand(3, 5) * scale)
                s:SetEndSize(math.Rand(9, 14) * scale)
                s:SetRoll(math.Rand(0, 360))
                s:SetColor(138, 248, 34)
                s:SetAirResistance(90)
            end
        end

        local d = emitter:Add(MAT_BUBBLE, pos + VectorRand() * 2)
        if d then
            d:SetVelocity(VectorRand() * 24 + Vector(0, 0, -25))
            d:SetDieTime(0.38)
            d:SetStartAlpha(200)
            d:SetEndAlpha(0)
            d:SetStartSize(4 * scale)
            d:SetEndSize(7 * scale)
            d:SetColor(140, 248, 36)
            d:SetGravity(Vector(0, 0, -140))
        end

        emitter:Finish()
        return
    end

    if flags == 2 then
        local g = emitter:Add(MAT_GLOW_CLOUDY, pos)
        if g then
            g:SetVelocity(normal * 30)
            g:SetDieTime(0.15)
            g:SetStartAlpha(115)
            g:SetEndAlpha(0)
            g:SetStartSize(14 * scale)
            g:SetEndSize(34 * scale)
            g:SetRoll(math.Rand(0, 360))
            g:SetColor(220, 243, 99)
        end

        for i = 1, 2 do
            local p = emitter:Add(pickVein(), pos + normal * math.Rand(2, 6))
            if p then
                p:SetVelocity(normal * math.Rand(45, 85) + VectorRand() * 14)
                p:SetDieTime(math.Rand(0.20, 0.30))
                p:SetStartAlpha(120)
                p:SetEndAlpha(0)
                p:SetStartSize(8 * scale)
                p:SetEndSize(16 * scale)
                p:SetRoll(math.Rand(0, 360))
                p:SetRollDelta(math.Rand(-2, 2))
                p:SetColor(153, 227, 66)
                p:SetAirResistance(120)
            end
        end

        local s = emitter:Add(MAT_SPLASH_3, pos + normal * 4)
        if s then
            s:SetVelocity(normal * math.Rand(85, 140) + VectorRand() * 24)
            s:SetDieTime(math.Rand(0.20, 0.25))
            s:SetStartAlpha(190)
            s:SetEndAlpha(0)
            s:SetStartSize(4 * scale)
            s:SetEndSize(10 * scale)
            s:SetRoll(math.Rand(0, 360))
            s:SetColor(186, 242, 79)
            s:SetAirResistance(95)
        end

        emitter:Finish()

        local dl = DynamicLight(math.random(20000, 89999))
        if dl then
            dl.pos = pos
            dl.r = 224
            dl.g = 245
            dl.b = 107
            dl.brightness = 2.8
            dl.Decay = 1600
            dl.Size = 85 * scale
            dl.DieTime = CurTime() + 0.15
        end
        return
    end

    if flags == 1 then
        local off = ringOffset(45, 165, scale, 5, 28)
        local p = emitter:Add(pickVein(), pos + off)
        if p then
            p:SetVelocity(Vector(math.Rand(-10, 10), math.Rand(-10, 10), math.Rand(6, 18)))
            p:SetDieTime(math.Rand(2.2, 2.6))
            p:SetStartAlpha(math.Rand(75, 105))
            p:SetEndAlpha(0)
            p:SetStartSize(math.Rand(44, 68) * scale)
            p:SetEndSize(math.Rand(96, 128) * scale)
            p:SetRoll(math.Rand(0, 360))
            p:SetRollDelta(math.Rand(-0.35, 0.35))
            p:SetColor(math.random(102, 165), math.random(204, 236), math.random(16, 48))
            p:SetAirResistance(35)
            p:SetGravity(Vector(0, 0, 4))
        end

        for i = 1, 2 do
            local boff = ringOffset(15, 185, scale, 4, 24)
            local b = emitter:Add(MAT_BUBBLE, pos + boff)
            if b then
                b:SetVelocity(Vector(math.Rand(-16, 16), math.Rand(-16, 16), math.Rand(28, 72)))
                b:SetDieTime(math.Rand(0.40, 0.78))
                b:SetStartAlpha(215)
                b:SetEndAlpha(0)
                b:SetStartSize(math.Rand(3, 6) * scale)
                b:SetEndSize(math.Rand(6, 12) * scale)
                b:SetRoll(math.Rand(0, 360))
                b:SetColor(148, 248, 42)
                b:SetAirResistance(25)
            end
        end

        emitter:Finish()
        return
    end

    for i = 1, 2 do
        local f = emitter:Add(MAT_GLOW_CLOUDY, pos + normal * 10 + VectorRand() * 10)
        if f then
            f:SetVelocity(Vector(math.Rand(-20, 20), math.Rand(-20, 20), math.Rand(12, 40)))
            f:SetDieTime(math.Rand(0.24, 0.40))
            f:SetStartAlpha(185)
            f:SetEndAlpha(0)
            f:SetStartSize(math.Rand(32, 48) * scale)
            f:SetEndSize(math.Rand(105, 145) * scale)
            f:SetRoll(math.Rand(0, 360))
            f:SetColor(235, 245, 96)
            f:SetAirResistance(65)
        end
    end

    for i = 1, 10 do
        local a = (i / 10) * math.pi * 2 + math.Rand(-0.22, 0.22)
        local elev = math.Rand(0.12, 0.78)
        local dir = Vector(math.cos(a), math.sin(a), elev):GetNormalized()
        local s = emitter:Add(pickSplash(), pos + normal * 8 + dir * math.Rand(10, 32))
        if s then
            s:SetVelocity(dir * math.Rand(145, 290) * scale)
            s:SetDieTime(math.Rand(0.55, 0.80))
            s:SetStartAlpha(210)
            s:SetEndAlpha(0)
            s:SetStartSize(math.Rand(24, 38) * scale)
            s:SetEndSize(math.Rand(95, 138) * scale)
            s:SetRoll(math.Rand(0, 360))
            s:SetRollDelta(math.Rand(-2.2, 2.2))
            s:SetColor(225, 250, 145)
            s:SetAirResistance(95)
            s:SetGravity(Vector(0, 0, -210))
        end
    end

    for i = 1, 10 do
        local a = math.Rand(0, math.pi * 2)
        local dir = Vector(math.cos(a), math.sin(a), math.Rand(0.25, 0.95)):GetNormalized()
        local d = emitter:Add(MAT_SPLASH_3, pos + normal * 6 + VectorRand() * 8)
        if d then
            d:SetVelocity(dir * math.Rand(165, 340) * scale)
            d:SetDieTime(math.Rand(0.50, 0.95))
            d:SetStartAlpha(220)
            d:SetEndAlpha(0)
            d:SetStartSize(math.Rand(10, 18) * scale)
            d:SetEndSize(math.Rand(22, 36) * scale)
            d:SetRoll(math.Rand(0, 360))
            d:SetRollDelta(math.Rand(-3.5, 3.5))
            d:SetColor(224, 252, 135)
            d:SetAirResistance(45)
            d:SetGravity(Vector(0, 0, -340))
            d:SetCollide(true)
            d:SetBounce(0.2)
        end
    end

    for i = 1, 6 do
        local off = ringOffset(10, 55, scale, 6, 26)
        local dir = Vector(off.x, off.y, math.Rand(16, 48)):GetNormalized()
        local p = emitter:Add(pickVein(), pos + off)
        if p then
            p:SetVelocity(dir * math.Rand(45, 95) * scale + Vector(0, 0, math.Rand(8, 22)))
            p:SetDieTime(math.Rand(1.0, 1.5))
            p:SetStartAlpha(math.Rand(95, 125))
            p:SetEndAlpha(0)
            p:SetStartSize(math.Rand(42, 62) * scale)
            p:SetEndSize(math.Rand(95, 125) * scale)
            p:SetRoll(math.Rand(0, 360))
            p:SetRollDelta(math.Rand(-0.5, 0.5))
            if i <= 2 then
                p:SetColor(198, 236, 82)
            else
                p:SetColor(110, 204, 18)
            end
            p:SetAirResistance(55)
            p:SetGravity(Vector(0, 0, 8))
        end
    end

    for i = 1, 4 do
        local off = ringOffset(50, 145, scale, 6, 24)
        local m = emitter:Add(MAT_MIST, pos + off)
        if m then
            m:SetVelocity(Vector(math.Rand(-8, 8), math.Rand(-8, 8), math.Rand(4, 12)))
            m:SetDieTime(math.Rand(3.5, 4.8))
            m:SetStartAlpha(math.Rand(52, 75))
            m:SetEndAlpha(0)
            m:SetStartSize(math.Rand(75, 102) * scale)
            m:SetEndSize(math.Rand(112, 142) * scale)
            m:SetRoll(math.Rand(0, 360))
            m:SetRollDelta(math.Rand(-0.25, 0.25))
            m:SetColor(138, 245, 36)
            m:SetAirResistance(35)
        end
    end

    for i = 1, 8 do
        local off = ringOffset(12, 150, scale, 5, 22)
        local b = emitter:Add(MAT_BUBBLE, pos + off)
        if b then
            b:SetVelocity(Vector(math.Rand(-20, 20), math.Rand(-20, 20), math.Rand(34, 88)))
            b:SetDieTime(math.Rand(0.42, 0.85))
            b:SetStartAlpha(225)
            b:SetEndAlpha(0)
            b:SetStartSize(math.Rand(5, 9) * scale)
            b:SetEndSize(math.Rand(10, 16) * scale)
            b:SetRoll(math.Rand(0, 360))
            b:SetColor(248, 239, 74)
            b:SetAirResistance(30)
        end
    end

    emitter:Finish()

    local dl = DynamicLight(math.random(10000, 99999))
    if dl then
        dl.pos = pos + normal * 18
        dl.r = 220
        dl.g = 245
        dl.b = 85
        dl.brightness = 4.6
        dl.Decay = 900
        dl.Size = 300 * scale
        dl.DieTime = CurTime() + 0.50
    end
end

function EFFECT:Think()
    return false
end

function EFFECT:Render()
end
