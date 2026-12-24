AddCSLuaFile()

local FRAMES = {fire = 14, idle = 1, pullout = 33, putaway = 17, putaway_fast = 14, reload = 86, sprint_in = 10, sprint_loop = 16, sprint_out = 9}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_rgm." .. name)) end
end

local function attSnd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_attachment." .. name)) end
end

local function clip(seq, length, events)
    return {Sequences = {seq}, Fps = 30, Length = length or FRAMES[seq] / 30, Events = events}
end

local function still(seq, length)
    return {Sequences = {seq}, Fps = 30, Length = length}
end

local function hold(length, events)
    return {Base = "Idle", Fps = 30, Length = length, Events = events}
end

local function ejectShell(self)
    self:DoEjection("eject")
end

local function fire(seq)
    return clip(seq, nil, {{Time = 0, Callback = function(self)
        self:DoParticle("MuzzleFlash", "muzzle")
        self:DoEjection("eject")
    end}})
end

local function fireNoEject(seq)
    return clip(seq, nil, {{Time = 0, Callback = function(self)
        self:DoParticle("MuzzleFlash", "muzzle")
    end}})
end

local function rechamber(seq, length, events)
    local anim = clip(seq, length, events)
    anim.NextSequence = "Idle"
    return anim
end

local function reload(seq, length, events, magTime)
    local anim = clip(seq, length, events)
    anim.MagLength = magTime
    return anim
end

local function reloadRechamber(seq, length, events, magTime)
    local anim = reload(seq, length, events, magTime)
    anim.Rechamber = true
    return anim
end

local function thenPlay(anim, name)
    anim.NextSequence = name
    return anim
end

SWEP.Animations = {
    Idle = still("idle", 1),
    Inspect = still("idle", 1),
    Equip = clip("pullout", 1.133, nil),
    Draw = clip("pullout", 1.133, nil),
    Draw_Quick = clip("pullout", 0.75, nil),
    Holster = clip("putaway", 0.6, nil),
    Holster_Quick = clip("putaway_fast", 0.25, nil),
    Fire = fireNoEject("fire"),
    Fire_Ads = fireNoEject("fire"),
    Reload = reload("reload", 2.867, {{Time = 11 / 30, Callback = snd("eject")}, {Time = 80 / 30, Callback = snd("reload_end")}, {Time = 59 / 30, Callback = snd("roundin")}}, 59 / 30),
    Reload_Empty = reload("reload", 2.867, {{Time = 11 / 30, Callback = snd("eject")}, {Time = 80 / 30, Callback = snd("reload_end")}, {Time = 59 / 30, Callback = snd("roundin")}}, 59 / 30),
    Sprint_In = clip("sprint_in"),
    Sprint_Loop = clip("sprint_loop"),
    Sprint_Out = clip("sprint_out"),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.4),
    Ads_Out = hold(0.4),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.35),
    Firemode_Semi = hold(0.35)
}
