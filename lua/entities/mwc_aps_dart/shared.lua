AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "APS Underwater Dart"
ENT.Spawnable = false
ENT.AdminOnly = false

local WATER_CONTENTS_BIT = 32
local WATER_DRAG = 0.85
local WATER_GRAVITY = 65

local AIR_GRAVITY = 386
local M = 39.37
local TUMBLE_RAMP = 236
local LIFT_TURN_MIN, LIFT_TURN_MAX = 0.5, 2.0
local SPIN_MIN, SPIN_MAX = 40, 60

local KINDS = {
    [0] = {kStable = 0.00025, kTumble = 0.0158, startMin = 6 * M, startMax = 14 * M, liftMin = 0.05, liftMax = 0.16},
    [1] = {kStable = 0.003, kTumble = 0.003, startMin = math.huge, startMax = math.huge, liftMin = 0, liftMax = 0},
    [2] = {kStable = 0.001, kTumble = 0.001, startMin = math.huge, startMax = math.huge, liftMin = 0, liftMax = 0},
    [3] = {kStable = 0.00025, kTumble = 0.0158, startMin = 6 * M, startMax = 14 * M, liftMin = 0.05, liftMax = 0.16}
}
ENT.Kinds = KINDS
ENT.KIND_STANDARD, ENT.KIND_FINS, ENT.KIND_SABOT, ENT.KIND_EXPLOSIVE = 0, 1, 2, 3

function ENT:SetupDataTables()
    self:NetworkVar("Vector", 0, "LaunchPos")
    self:NetworkVar("Vector", 1, "LaunchVel")
    self:NetworkVar("Float", 0, "LaunchTime")
    self:NetworkVar("Int", 0, "TumbleSeed")
    self:NetworkVar("Bool", 0, "LaunchedDry")
    self:NetworkVar("Float", 1, "WaterSpeedCap")
    self:NetworkVar("Int", 1, "DartKind")
    self:NetworkVar("Bool", 1, "Stuck")
end

local function inWater(pos)
    return bit.band(tonumber(util.PointContents(pos)) or 0, WATER_CONTENTS_BIT) ~= 0
end
ENT.InWater = inWater

function ENT.NewFlight(launchVel, seed, launchedDry, waterCap, kind)
    local spec = KINDS[kind or 0] or KINDS[0]
    local dir = launchVel:GetNormalized()
    local side = dir:Cross(Vector(0, 0, 1))
    if side:LengthSqr() < 0.01 then side = dir:Cross(Vector(1, 0, 0)) end
    side:Normalize()
    local up = side:Cross(dir)
    local function rand(salt, lo, hi)
        if lo == hi then return lo end
        local x = ((seed % 2097152) * 16807 + salt * 7919 + 1) % 2147483647
        for _ = 1, 3 do x = (x * 16807) % 2147483647 end
        return lo + (hi - lo) * (x / 2147483647)
    end
    local turn = rand(1, LIFT_TURN_MIN, LIFT_TURN_MAX) * (rand(2, 0, 1) < 0.5 and -1 or 1)
    return {
        airDist = 0, airTime = 0, tumble = 0,
        kStable = spec.kStable / M, kTumble = spec.kTumble / M,
        tumbleStart = rand(3, spec.startMin, spec.startMax),
        lift = rand(4, spec.liftMin, spec.liftMax),
        liftPhase = rand(5, 0, math.pi * 2), liftTurn = turn,
        spin = rand(6, SPIN_MIN, SPIN_MAX),
        side = side, up = up,
        launchedDry = launchedDry == true, waterCap = waterCap or 0, capped = false
    }
end

function ENT.FlightStep(pos, vel, dt, flight)
    local wet = inWater(pos)
    if wet then
        if flight and flight.launchedDry and not flight.capped and flight.waterCap > 0 then
            flight.capped = true
            local speed = vel:Length()
            if speed > flight.waterCap then vel = vel * (flight.waterCap / speed) end
        end
        vel = vel * math.max(0, 1 - WATER_DRAG * dt)
        vel.z = vel.z - WATER_GRAVITY * dt
        return pos + vel * dt, vel, wet
    end

    local speed = vel:Length()
    local tumble = 0
    local kStable, kTumble = 0.00025 / M, 0.0158 / M
    if flight then
        tumble = math.Clamp((flight.airDist - flight.tumbleStart) / TUMBLE_RAMP, 0, 1)
        flight.tumble = tumble
        kStable, kTumble = flight.kStable, flight.kTumble
    end
    local k = kStable + (kTumble - kStable) * tumble
    vel = vel * (1 / (1 + k * speed * dt))
    if tumble > 0 and speed > 1 then
        local a = flight.liftPhase + flight.liftTurn * flight.airTime
        local push = flight.side * math.cos(a) + flight.up * math.sin(a)
        local fwd = vel:GetNormalized()
        push = push - fwd * push:Dot(fwd)
        if push:LengthSqr() > 1e-6 then
            push:Normalize()
            vel = vel + push * (tumble * flight.lift * k * speed * speed * dt)
        end
    end
    vel.z = vel.z - AIR_GRAVITY * dt
    local nextPos = pos + vel * dt
    if flight then
        flight.airDist = flight.airDist + pos:Distance(nextPos)
        flight.airTime = flight.airTime + dt
    end
    return nextPos, vel, wet
end
