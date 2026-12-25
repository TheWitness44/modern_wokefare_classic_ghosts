AddCSLuaFile()

local FRAMES = {fire = 10, idle = 1, idle_empty = 1, pullout = 42, pullout_quick = 26, putaway = 35, putaway_quick = 15, reload = 105, sprint_in = 10, sprint_loop = 30, sprint_out = 10}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_panzerfaust3." .. name)) end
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

local function fire(seq, settle, extra)
    local events = {{Time = 0, Callback = function(self)
        self:DoParticle("MuzzleFlash", "muzzle")
        self:DoEjection("eject")
    end}}
    if extra then for _, e in ipairs(extra) do events[#events + 1] = e end end
    local anim = clip(seq, nil, events)
    if settle then anim.SettleAnimation = settle end
    return anim
end

local function fireNoEject(seq, settle, extra)
    local events = {{Time = 0, Callback = function(self)
        self:DoParticle("MuzzleFlash", "muzzle")
    end}}
    if extra then for _, e in ipairs(extra) do events[#events + 1] = e end end
    local anim = clip(seq, nil, events)
    if settle then anim.SettleAnimation = settle end
    return anim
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
    Equip = clip("pullout", 1.433, {{Time = 26 / 30, Callback = snd("panz3_reload_end")}}),
    Draw = clip("pullout", 1.433, {{Time = 26 / 30, Callback = snd("panz3_reload_end")}}),
    Draw_Quick = clip("pullout_quick", 0.75, nil),
    Holster = clip("putaway", 1.36, nil),
    Holster_Quick = clip("putaway_quick", 0.25, nil),
    Idle_Empty = still("idle_empty", 1),
    Fire = fireNoEject("fire", nil, {{Time = 0, Callback = function(self) self:DoBodygroup("rocket", 1) end}}),
    Fire_Ads = fireNoEject("fire", nil, {{Time = 0, Callback = function(self) self:DoBodygroup("rocket", 1) end}}),
    Reload = reload("reload", 3.53, {{Time = 0 / 30, Callback = snd("panz3_lift")}, {Time = 82 / 30, Callback = snd("panz3_reload_end")}, {Time = 46 / 30, Callback = snd("panz3_rockin")}, {Time = 56 / 30, Callback = snd("rpg_twist")}, {Time = 3 / 30, Callback = function(self) self:DoBodygroup("rocket", 0) end}}, 46 / 30),
    Reload_Empty = reload("reload", 3.53, {{Time = 0 / 30, Callback = snd("panz3_lift")}, {Time = 82 / 30, Callback = snd("panz3_reload_end")}, {Time = 46 / 30, Callback = snd("panz3_rockin")}, {Time = 56 / 30, Callback = snd("rpg_twist")}, {Time = 3 / 30, Callback = function(self) self:DoBodygroup("rocket", 0) end}}, 46 / 30),
    Sprint_In = clip("sprint_in"),
    Sprint_Loop = clip("sprint_loop"),
    Sprint_Out = clip("sprint_out"),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.5),
    Ads_Out = hold(0.5),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.35),
    Firemode_Semi = hold(0.35)
}

SWEP.GhostsAnimationSets = {
    grip = {
        Idle = still("idle", 1),
        Inspect = still("idle", 1),
        Equip = clip("pullout", 1.433, {{Time = 26 / 30, Callback = snd("panz3_reload_end")}}),
        Draw = clip("pullout", 1.433, {{Time = 26 / 30, Callback = snd("panz3_reload_end")}}),
        Draw_Quick = clip("pullout_quick", 0.75, nil),
        Holster = clip("putaway", 1.36, nil),
        Holster_Quick = clip("putaway_quick", 0.25, nil),
        Idle_Empty = still("idle_empty", 1),
        Fire = fireNoEject("fire"),
        Fire_Ads = fireNoEject("fire"),
        Reload = reload("reload", 3.53, {{Time = 0 / 30, Callback = snd("panz3_lift")}, {Time = 82 / 30, Callback = snd("panz3_reload_end")}, {Time = 46 / 30, Callback = snd("panz3_rockin")}, {Time = 56 / 30, Callback = snd("rpg_twist")}, {Time = 3 / 30, Callback = function(self) self:DoBodygroup("rocket", 0) end}}, 46 / 30),
        Reload_Empty = reload("reload", 3.53, {{Time = 0 / 30, Callback = snd("panz3_lift")}, {Time = 82 / 30, Callback = snd("panz3_reload_end")}, {Time = 46 / 30, Callback = snd("panz3_rockin")}, {Time = 56 / 30, Callback = snd("rpg_twist")}, {Time = 3 / 30, Callback = function(self) self:DoBodygroup("rocket", 0) end}}, 46 / 30),
        Sprint_In = clip("sprint_in"),
        Sprint_Loop = clip("sprint_loop"),
        Sprint_Out = clip("sprint_out")
    }
}
