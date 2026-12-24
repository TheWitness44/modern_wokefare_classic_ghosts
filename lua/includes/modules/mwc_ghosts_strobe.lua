AddCSLuaFile()
module("mwc_ghosts_strobe", package.seeall)

local NET = "mwc_ghosts_strobe_blind"

if SERVER then
    util.AddNetworkString(NET)

    local PLAYER_SECONDS = 3
    local NPC_SECONDS = 2
    local MIN_SECONDS = 0.25
    local ANGLE_FLOOR, ANGLE_FULL = 0.5, 0.8
    local NPC_FULL_FROM = 0.8
    local TEAM_SCALE, TEAM_OFFSET = 3, 0.75

    local blinded = {}
    local KIND_NPC, KIND_DRG, KIND_LAMBDA = 1, 2, 3

    local function kindOf(ent)
        if ent.IsLambdaPlayer then return KIND_LAMBDA end
        if ent.IsDrGNextbot then return KIND_DRG end
        if ent:IsNPC() then return KIND_NPC end
    end

    local function living(ent)
        if ent:IsPlayer() or ent.IsLambdaPlayer then return ent:Alive() end
        return (ent:IsNPC() or ent:IsNextBot()) and ent:Health() > 0
    end

    local function onAttackersTeam(ent, attacker)
        if ent:IsNPC() then return ent:Disposition(attacker) == D_LI end
        if ent.IsDrGNextbot and ent.GetRelationship then return ent:GetRelationship(attacker) == D_LI end
        return false
    end

    local function holdNPC(npc, untilTime)
        for _, enemy in ipairs(npc:GetKnownEnemies()) do
            if IsValid(enemy) then npc:IgnoreEnemyUntil(enemy, untilTime) end
        end
        if IsValid(npc:GetEnemy()) then npc:SetEnemy(NULL) end
        if npc:IsMoving() then npc:StopMoving() end
    end

    local function blindDrG(bot, seconds, attacker)
        if bot:IsBlind() then
            if bot:GetCooldown("DrGBaseBlind") < seconds then bot:SetCooldown("DrGBaseBlind", seconds) end
            return
        end
        local drg = _G.DrGBase
        if not drg or not drg.Blind then return end
        local blind = drg.Blind()
        blind:SetDuration(seconds)
        blind:SetAttacker(attacker)
        bot:Blind(blind)
    end

    local function blindAI(ent, seconds, attacker)
        local kind = kindOf(ent)
        if kind == nil then return end
        local untilTime = CurTime() + seconds
        local record = blinded[ent]
        if record and record.untilTime >= untilTime then return end
        blinded[ent] = {kind = kind, untilTime = untilTime}
        if kind == KIND_NPC then
            holdNPC(ent, untilTime)
        elseif kind == KIND_DRG then
            blindDrG(ent, seconds, attacker)
        else
            ent.l_moveWaitTime = math.max(ent.l_moveWaitTime or 0, untilTime)
            if ent.CancelMovement then ent:CancelMovement() end
        end
    end

    local function npcSeconds(ent, amount, attacker)
        if onAttackersTeam(ent, attacker) then
            amount = TEAM_SCALE * (amount - TEAM_OFFSET)
            if amount < 0 then return 0 end
        end
        return NPC_SECONDS * (amount > NPC_FULL_FROM and 1 or amount / NPC_FULL_FROM)
    end

    local function playerAmount(ply, fromTarget)
        local angle = (ply:EyeAngles():Forward():Dot(fromTarget) + 1) * 0.5
        if angle < ANGLE_FLOOR then return ANGLE_FLOOR end
        if angle > ANGLE_FULL then return 1 end
        return angle
    end

    function Blind(owner, range, coneCos)
        local origin, aim = owner:GetShootPos(), owner:GetAimVector()
        for _, ent in ipairs(ents.FindInSphere(origin, range)) do
            if ent ~= owner and living(ent) then
                local point = ent:IsNextBot() and ent:WorldSpaceCenter() or ent:EyePos()
                local toTarget = point - origin
                local distance = toTarget:Length()
                if distance > 0 and distance <= range and aim:Dot(toTarget / distance) >= coneCos
                    and not util.TraceLine({start = origin, endpos = point, mask = MASK_OPAQUE, filter = {owner, ent}}).Hit then
                    local amount = 1 - distance / range
                    if ent:IsPlayer() then
                        amount = amount * playerAmount(ent, -toTarget / distance)
                        local seconds = amount * PLAYER_SECONDS
                        if seconds >= MIN_SECONDS then
                            net.Start(NET)
                            net.WriteFloat(seconds)
                            net.WriteFloat(math.Clamp(0.35 + 0.65 * amount, 0.25, 1))
                            net.Send(ent)
                        end
                    else
                        local seconds = npcSeconds(ent, amount, owner)
                        if seconds >= MIN_SECONDS then blindAI(ent, seconds, owner) end
                    end
                end
            end
        end
    end

    hook.Add("Think", "mwc_ghosts_strobe", function()
        local now = CurTime()
        for ent, record in pairs(blinded) do
            if not IsValid(ent) or not living(ent) or now >= record.untilTime then
                blinded[ent] = nil
            elseif record.kind == KIND_NPC then
                holdNPC(ent, record.untilTime)
            end
        end
    end)

    hook.Add("LambdaOnCanSeeEntity", "mwc_ghosts_strobe", function(lambda)
        if blinded[lambda] then return true end
    end)

    return
end

local flash = {started = 0, finish = 0, intensity = 0}

local function strength()
    local now = CurTime()
    if now >= flash.finish then return 0 end
    local total = math.max(flash.finish - flash.started, 0.001)
    local elapsed = math.max(0, now - flash.started)
    local hold = math.min(0.45, total * 0.3)
    if elapsed <= hold then return flash.intensity end
    local u = math.Clamp((elapsed - hold) / math.max(total - hold, 0.001), 0, 1)
    return flash.intensity * (1 - u) * (1 - u)
end

net.Receive(NET, function()
    local seconds = math.Clamp(net.ReadFloat(), 0, 8)
    local intensity = math.Clamp(net.ReadFloat(), 0, 1)
    if seconds <= 0 or intensity <= 0 then return end
    local now = CurTime()
    local current = strength()
    flash.started = now
    flash.finish = math.max(flash.finish, now + seconds)
    flash.intensity = math.max(intensity, current)
end)

hook.Add("HUDPaint", "mwc_ghosts_strobe", function()
    local s = strength()
    if s <= 0 then return end
    surface.SetDrawColor(255, 255, 255, math.floor(255 * s))
    surface.DrawRect(0, 0, ScrW(), ScrH())
end)

hook.Add("RenderScreenspaceEffects", "mwc_ghosts_strobe", function()
    local s = strength()
    if s <= 0 then return end
    DrawBloom(0.4, 1 + 2.2 * s, 9, 9, 3, 1, 1, 1, 1)
    DrawColorModify({
        ["$pp_colour_addr"] = 0.2 * s,
        ["$pp_colour_addg"] = 0.2 * s,
        ["$pp_colour_addb"] = 0.2 * s,
        ["$pp_colour_brightness"] = 0.15 * s,
        ["$pp_colour_contrast"] = 1 - 0.3 * s,
        ["$pp_colour_colour"] = 1 - 0.5 * s,
        ["$pp_colour_mulr"] = 0,
        ["$pp_colour_mulg"] = 0,
        ["$pp_colour_mulb"] = 0
    })
end)

hook.Add("Think", "mwc_ghosts_strobe", function()
    if CurTime() >= flash.finish then return end
    local ply = LocalPlayer()
    if IsValid(ply) and not ply:Alive() then flash.started, flash.finish, flash.intensity = 0, 0, 0 end
end)
