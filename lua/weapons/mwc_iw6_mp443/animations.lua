AddCSLuaFile()

local FRAMES = {["ads_2-hand_fire"] = 6, ads_down_tactical = 8, ads_last_shot = 7, ads_up_l = 5, ["ads_up_l-hand"] = 1, ads_up_tactical = 8, fire = 8, fire_l = 7, fire_r = 8, fire_tactical = 7, idle = 1, idle_l = 190, idle_r = 190, idle_tactical = 300, last_shot = 9, last_shot_l = 7, last_shot_r = 7, last_shot_tactical = 7, melee_tactical = 15, nvg_puton = 43, nvg_takeoff = 46, pullout = 16, pullout_l = 16, pullout_r = 16, pullout_tactical = 29, putaway = 12, putaway_l = 12, putaway_r = 12, putaway_tactical = 30, reload = 56, reload_empty = 62, reload_empty_l = 77, reload_empty_r = 77, reload_empty_tactical = 62, reload_l = 73, reload_r = 77, reload_tactical = 55, sprint_in = 5, sprint_in_l = 5, sprint_in_r = 5, sprint_in_tactical = 9, sprint_loop = 19, sprint_loop_l = 19, sprint_loop_r = 19, sprint_loop_tactical = 16, sprint_out = 6, sprint_out_l = 7, sprint_out_r = 7, sprint_out_tactical = 9}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_mp443." .. name)) end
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
    Equip = clip("pullout", 0.567, nil),
    Draw = clip("pullout", 0.567, nil),
    Draw_Quick = clip("pullout", 0.566, nil),
    Holster = clip("putaway", 0.433, nil),
    Holster_Quick = clip("putaway", 0.533, nil),
    Fire = fire("fire"),
    Fire_Ads = fire("ads_2-hand_fire"),
    Fire_Last = fire("last_shot"),
    Fire_Last_Ads = fire("ads_last_shot"),
    Reload = reload("reload", 1.8, {{Time = 27 / 30, Callback = snd("clipin")}, {Time = 8 / 30, Callback = snd("clipout")}}, 27 / 30),
    Reload_Empty = reload("reload_empty", 2.1, {{Time = 42 / 30, Callback = snd("chamber")}, {Time = 27 / 30, Callback = snd("clipin")}, {Time = 8 / 30, Callback = snd("clipout")}}, 27 / 30),
    Sprint_In = clip("sprint_in"),
    Sprint_Loop = clip("sprint_loop"),
    Sprint_Out = clip("sprint_out"),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.2),
    Ads_Out = hold(0.2),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.35),
    Firemode_Semi = hold(0.35),
    Melee_Own = clip("melee_tactical", 0.533, nil)
}

SWEP.GhostsAnimationSets = {
    grip = {
        Idle = still("idle", 1),
        Inspect = still("idle", 1),
        Equip = clip("pullout", 0.567, nil),
        Draw = clip("pullout", 0.567, nil),
        Draw_Quick = clip("pullout", 0.566, nil),
        Holster = clip("putaway", 0.433, nil),
        Holster_Quick = clip("putaway", 0.533, nil),
        Fire = fire("fire"),
        Fire_Ads = fire("ads_2-hand_fire"),
        Fire_Last = fire("last_shot"),
        Fire_Last_Ads = fire("ads_last_shot"),
        Reload = reload("reload", 1.8, {{Time = 27 / 30, Callback = snd("clipin")}, {Time = 8 / 30, Callback = snd("clipout")}}, 27 / 30),
        Reload_Empty = reload("reload_empty", 2.1, {{Time = 42 / 30, Callback = snd("chamber")}, {Time = 27 / 30, Callback = snd("clipin")}, {Time = 8 / 30, Callback = snd("clipout")}}, 27 / 30),
        Sprint_In = clip("sprint_in"),
        Sprint_Loop = clip("sprint_loop"),
        Sprint_Out = clip("sprint_out")
    },
    iw4_tactical = {
        Idle = still("idle_tactical", 1),
        Inspect = still("idle_tactical", 1),
        Equip = clip("pullout_tactical", 0.567, nil),
        Draw = clip("pullout_tactical", 0.567, nil),
        Draw_Quick = clip("pullout_tactical", 0.566, nil),
        Holster = clip("putaway_tactical", 0.433, nil),
        Holster_Quick = clip("putaway_tactical", 0.533, nil),
        Fire = fire("fire_tactical"),
        Fire_Ads = fire("fire_tactical"),
        Fire_Last = fire("last_shot_tactical"),
        Fire_Last_Ads = fire("last_shot_tactical"),
        Reload = reload("reload_tactical", 1.8, {{Time = 35 / 30, Callback = snd("clipin")}, {Time = 15 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("p99_lift")}}, 35 / 30),
        Reload_Empty = reload("reload_empty_tactical", 2.1, {{Time = 49 / 30, Callback = snd("chamber")}, {Time = 35 / 30, Callback = snd("clipin")}, {Time = 16 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("p99_lift")}}, 35 / 30),
        Sprint_In = clip("sprint_in_tactical"),
        Sprint_Loop = clip("sprint_loop_tactical"),
        Sprint_Out = clip("sprint_out_tactical"),
        Melee_Own = clip("melee_tactical", 0.533, nil),
        Super_Sprint_In = {Base = "Sprint_In"},
        Super_Sprint_Loop = {Base = "Sprint_Loop"},
        Super_Sprint_Out = {Base = "Sprint_Out"},
        Ads_In = hold(0.2),
        Ads_Out = hold(0.2),
        Jog_Out = hold(1),
        Jump = hold(1),
        Land = hold(1)
    },
    iw4_akimbo = {
        Idle = still("idle_r", 1),
        Inspect = still("idle_r", 1),
        Equip = clip("pullout_r", 0.567, nil),
        Draw = clip("pullout_r", 0.567, nil),
        Draw_Quick = clip("pullout_r", 0.566, nil),
        Holster = clip("putaway_r", 0.433, nil),
        Holster_Quick = clip("putaway_r", 0.533, nil),
        Fire = fire("fire_r"),
        Fire_Ads = fire("ads_2-hand_fire"),
        Fire_Last = fire("last_shot_r"),
        Fire_Last_Ads = fire("ads_last_shot"),
        Reload = reload("reload_r", nil, {{Time = 43 / 30, Callback = snd("clipin")}, {Time = 15 / 30, Callback = snd("clipout")}}, 43 / 30),
        Reload_Empty = reload("reload_empty_r", nil, {{Time = 64 / 30, Callback = snd("chamber")}, {Time = 42 / 30, Callback = snd("clipin")}, {Time = 16 / 30, Callback = snd("clipout")}}, 42 / 30),
        Sprint_In = clip("sprint_in_r"),
        Sprint_Loop = clip("sprint_loop_r"),
        Sprint_Out = clip("sprint_out_r"),
        Super_Sprint_In = {Base = "Sprint_In"},
        Super_Sprint_Loop = {Base = "Sprint_Loop"},
        Super_Sprint_Out = {Base = "Sprint_Out"},
        Ads_In = hold(0.1),
        Ads_Out = hold(0.1),
        Jog_Out = hold(1),
        Jump = hold(1),
        Land = hold(1)
    }
}

SWEP.AkimboLeft = {
    Fire = "fire_l",
    Idle = "idle_l",
    Reloads = {
        {Clip = "reload_l", Frames = 73, Add = 1.4667, Time = 2.4333, Anim = "Reload", Marks = {{44, "mwc_ghosts_mp443.clipin"}, {17, "mwc_ghosts_mp443.clipout"}}},
        {Clip = "reload_empty_l", Frames = 77, Add = 1.4667, Time = 2.5667, Anim = "Reload_Empty", Marks = {{62, "mwc_ghosts_mp443.chamber"}, {44, "mwc_ghosts_mp443.clipin"}, {18, "mwc_ghosts_mp443.clipout"}, {0, "mwc_ghosts_mp443.p99_lift"}}}
    },
    Shared = {
        pullout_r = "pullout_l",
        putaway_r = "putaway_l",
        sprint_in_r = "sprint_in_l",
        sprint_loop_r = "sprint_loop_l",
        sprint_out_r = "sprint_out_l"
    }
}
