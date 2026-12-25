AddCSLuaFile()

local FRAMES = {drop = 25, fire = 34, idle = 14, pullout = 70, settle = 35, sprint_loop = 47}

local function clip(seq, length, events, fps)
    return {Sequences = {seq}, Fps = fps or 30, Length = length or FRAMES[seq] / (fps or 30), Events = events}
end

local function still(seq, length)
    return {Sequences = {seq}, Fps = 30, Length = length}
end

local function hold(length, events)
    return {Base = "Idle", Fps = 30, Length = length, Events = events}
end

local function fireAnim(seq, settle)
    local anim = clip(seq, nil, {
        {Time = 0, Callback = function(self)
            self:DoParticle("MuzzleFlash", "muzzle")
            self:DoEjection("eject")
        end}
    })
    if settle then anim.SettleAnimation = settle end
    return anim
end

SWEP.Animations = {
    Idle = still("idle", 14 / 30),
    Inspect = still("idle", 1),
    Equip = clip("pullout", 1.867, nil, 70 / 1.867),
    Draw = clip("pullout", 1.867, nil, 70 / 1.867),
    Draw_Quick = clip("pullout", 1.867, nil, 70 / 1.867),
    Holster = clip("drop", 0.533, nil, 25 / 0.533),
    Holster_Quick = clip("drop", 0.25, nil, 25 / 0.25),
    Fire = fireAnim("fire"),
    Fire_Last = fireAnim("fire"),
    Fire_Settle = clip("settle", 35 / 30),
    Sprint_In = hold(0.25),
    Sprint_Loop = clip("sprint_loop", 47 / 30),
    Sprint_Out = hold(0.25),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.4),
    Ads_Out = hold(0.4),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.35)
}
