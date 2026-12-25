AddCSLuaFile()

local FRAMES = {ads_fire_last = 7, ads_up_l = 5, akimbo_fire_l = 7, akimbo_fire_r = 8, akimbo_idle_l = 190, akimbo_idle_r = 190, akimbo_last_shot_l = 7, akimbo_last_shot_r = 8, akimbo_pullout_l = 16, akimbo_pullout_r = 16, akimbo_putaway_l = 12, akimbo_putaway_r = 12, akimbo_reload_empty_l = 77, akimbo_reload_empty_r = 77, akimbo_reload_l = 73, akimbo_reload_r = 73, akimbo_sprint_in_l = 5, akimbo_sprint_in_r = 5, akimbo_sprint_loop_l = 19, akimbo_sprint_loop_r = 19, akimbo_sprint_out_l = 7, akimbo_sprint_out_r = 7, fire = 7, fire_ads = 7, fire_last = 7, idle = 1, pullout = 16, putaway = 20, reload = 63, reload_empty = 66, sprint_in = 5, sprint_loop = 19, sprint_out = 6, tac_ads_down = 8, tac_ads_fire = 7, tac_ads_fire_last = 7, tac_ads_up = 8, tac_fire = 8, tac_fire_last = 7, tac_idle = 300, tac_melee = 15, tac_pullout = 29, tac_putaway = 20, tac_putaway_quick = 11, tac_reload = 61, tac_reload_empty = 67, tac_sprint_in = 9, tac_sprint_loop = 16, tac_sprint_out = 9}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_p226." .. name)) end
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
    Equip = clip("pullout", 0.566, nil),
    Draw = clip("pullout", 0.566, nil),
    Draw_Quick = clip("pullout", 0.566, nil),
    Holster = clip("putaway", 0.533, nil),
    Holster_Quick = clip("putaway", 0.533, nil),
    Fire = fire("fire"),
    Fire_Ads = fire("fire_ads"),
    Fire_Last = fire("fire_last"),
    Fire_Last_Ads = fire("ads_fire_last"),
    Reload = reload("reload", 2.2, {{Time = 38 / 30, Callback = snd("clipin")}, {Time = 8 / 30, Callback = snd("clipout")}}, 38 / 30),
    Reload_Empty = reload("reload_empty", 2.2, {{Time = 53 / 30, Callback = snd("chamber")}, {Time = 42 / 30, Callback = snd("clipin")}, {Time = 8 / 30, Callback = snd("clipout")}}, 42 / 30),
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
    Melee_Own = clip("tac_melee", 0.53, nil)
}

SWEP.GhostsAnimationSets = {
    grip = {
        Idle = still("idle", 1),
        Inspect = still("idle", 1),
        Equip = clip("pullout", 0.566, nil),
        Draw = clip("pullout", 0.566, nil),
        Draw_Quick = clip("pullout", 0.566, nil),
        Holster = clip("putaway", 0.533, nil),
        Holster_Quick = clip("putaway", 0.533, nil),
        Fire = fire("fire"),
        Fire_Ads = fire("fire_ads"),
        Fire_Last = fire("fire_last"),
        Fire_Last_Ads = fire("ads_fire_last"),
        Reload = reload("reload", 2.2, {{Time = 38 / 30, Callback = snd("clipin")}, {Time = 8 / 30, Callback = snd("clipout")}}, 38 / 30),
        Reload_Empty = reload("reload_empty", 2.2, {{Time = 53 / 30, Callback = snd("chamber")}, {Time = 42 / 30, Callback = snd("clipin")}, {Time = 8 / 30, Callback = snd("clipout")}}, 42 / 30),
        Sprint_In = clip("sprint_in"),
        Sprint_Loop = clip("sprint_loop"),
        Sprint_Out = clip("sprint_out")
    },
    iw4_tactical = {
        Idle = still("tac_idle", 1),
        Inspect = still("tac_idle", 1),
        Equip = clip("tac_pullout", 0.566, nil),
        Draw = clip("tac_pullout", 0.566, nil),
        Draw_Quick = clip("tac_pullout", 0.5, nil),
        Holster = clip("tac_putaway", 0.533, nil),
        Holster_Quick = clip("tac_putaway_quick", 0.533, nil),
        Fire = fire("tac_fire"),
        Fire_Ads = fire("tac_ads_fire"),
        Fire_Last = fire("tac_fire_last"),
        Fire_Last_Ads = fire("tac_ads_fire_last"),
        Reload = reload("tac_reload", 2.2, {{Time = 31 / 30, Callback = snd("clipin")}, {Time = 11 / 30, Callback = snd("clipout")}}, 31 / 30),
        Reload_Empty = reload("tac_reload_empty", 2.2, {{Time = 48 / 30, Callback = snd("chamber")}, {Time = 30 / 30, Callback = snd("clipin")}, {Time = 11 / 30, Callback = snd("clipout")}}, 30 / 30),
        Sprint_In = clip("tac_sprint_in"),
        Sprint_Loop = clip("tac_sprint_loop"),
        Sprint_Out = clip("tac_sprint_out"),
        Melee_Own = clip("tac_melee", 0.53, nil),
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
        Idle = still("akimbo_idle_r", 1),
        Inspect = still("akimbo_idle_r", 1),
        Equip = clip("akimbo_pullout_r", 0.566, nil),
        Draw = clip("akimbo_pullout_r", 0.566, nil),
        Draw_Quick = clip("akimbo_pullout_r", 0.566, nil),
        Holster = clip("akimbo_putaway_r", 0.533, nil),
        Holster_Quick = clip("akimbo_putaway_r", 0.533, nil),
        Fire = fire("akimbo_fire_r"),
        Fire_Ads = fire("fire_ads"),
        Fire_Last = fire("akimbo_last_shot_r"),
        Fire_Last_Ads = fire("ads_fire_last"),
        Reload = reload("akimbo_reload_r", nil, {{Time = 38 / 30, Callback = snd("clipin")}, {Time = 13 / 30, Callback = snd("clipout")}}, 38 / 30),
        Reload_Empty = reload("akimbo_reload_empty_r", nil, {{Time = 63 / 30, Callback = snd("chamber")}, {Time = 42 / 30, Callback = snd("clipin")}, {Time = 13 / 30, Callback = snd("clipout")}}, 42 / 30),
        Sprint_In = clip("akimbo_sprint_in_r"),
        Sprint_Loop = clip("akimbo_sprint_loop_r"),
        Sprint_Out = clip("akimbo_sprint_out_r"),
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
    Fire = "akimbo_fire_l",
    Idle = "akimbo_idle_l",
    Reloads = {
        {Clip = "akimbo_reload_l", Frames = 73, Add = 1.3667, Time = 2.4333, Anim = "Reload", Marks = {{41, "mwc_ghosts_p226.clipin"}, {13, "mwc_ghosts_p226.clipout"}}},
        {Clip = "akimbo_reload_empty_l", Frames = 77, Add = 1.4, Time = 2.5667, Anim = "Reload_Empty", Marks = {{60, "mwc_ghosts_p226.chamber"}, {42, "mwc_ghosts_p226.clipin"}, {15, "mwc_ghosts_p226.clipout"}}}
    },
    Shared = {
        akimbo_pullout_r = "akimbo_pullout_l",
        akimbo_putaway_r = "akimbo_putaway_l",
        akimbo_sprint_in_r = "akimbo_sprint_in_l",
        akimbo_sprint_loop_r = "akimbo_sprint_loop_l",
        akimbo_sprint_out_r = "akimbo_sprint_out_l"
    }
}
