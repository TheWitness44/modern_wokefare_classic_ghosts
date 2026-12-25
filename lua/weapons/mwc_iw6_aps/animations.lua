AddCSLuaFile()

local FRAMES = {
    land_idle = 1,
    land_pullout = 30,
    land_putaway = 25,
    land_sprint_in = 9,
    land_sprint_loop = 14,
    land_sprint_out = 9,
    land_fire_recoil = 5,
    land_fire_ads = 10,
    land_settle = 22,
    land_reload = 98,
    land_reload_empty = 95,
    ads_fire = 20,
    alt_drop = 21,
    alt_raise = 60,
    fire = 19,
    first_raise = 65,
    idle = 83,
    quick_raise = 25,
    reload = 98,
    reload_empty = 98,
    reload_empty_relaxed = 95,
    reload_empty_uw = 95,
    sprint_in = 34,
    sprint_loop = 19,
    sprint_out = 66,
    swim_in = 29,
    swim_loop = 34
}

local function fadSnd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_fads." .. name)) end
end

local function apsSnd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_aps." .. name)) end
end

local function clip(seq, length, events, fps)
    return {Sequences = {seq}, Fps = fps or 30, Length = length or FRAMES[seq] / (fps or 30), Events = events}
end

local function still(seq, length)
    return {Sequences = {seq}, Fps = 30, Length = length}
end

local function hold(length, events)
    return {Base = "Idle", Fps = 30, Length = length, Events = events}
end

local function holdUW(length, events)
    return {Base = "Idle_UW", Fps = 30, Length = length, Events = events, Continue = true}
end

local function fire(seq, settle, isUnderwater)
    local events = {{Time = 0, Callback = function(self)
        if not isUnderwater then
            self:DoParticle("MuzzleFlash", "muzzle")
        end
        self:DoEjection("eject")
    end}}
    local anim = clip(seq, nil, events)
    if settle then anim.SettleAnimation = settle end
    return anim
end

local function reload(seq, length, events, magTime)
    local anim = clip(seq, length, events, 30)
    anim.MagLength = magTime
    return anim
end

local RELOAD_EVENTS = {
    {Time = 0 / 30, Callback = fadSnd("lift")},
    {Time = 11 / 30, Callback = fadSnd("clipout")},
    {Time = 52 / 30, Callback = fadSnd("clipin")},
    {Time = 82 / 30, Callback = fadSnd("reload_end")}
}

local RELOAD_EMPTY_EVENTS = {
    {Time = 0 / 30, Callback = fadSnd("lift")},
    {Time = 11 / 30, Callback = fadSnd("clipout")},
    {Time = 52 / 30, Callback = fadSnd("clipin")},
    {Time = 72 / 30, Callback = fadSnd("chamber")},
    {Time = 86 / 30, Callback = fadSnd("reload_end")}
}

local RELOAD_UW_EVENTS = {
    {Time = 0 / 30, Callback = apsSnd("lift")},
    {Time = 11 / 30, Callback = apsSnd("clipout")},
    {Time = 52 / 30, Callback = apsSnd("clipin")}
}

local RELOAD_EMPTY_UW_EVENTS = {
    {Time = 0 / 30, Callback = apsSnd("lift")},
    {Time = 11 / 30, Callback = apsSnd("clipout")},
    {Time = 52 / 30, Callback = apsSnd("clipin")},
    {Time = 72 / 30, Callback = apsSnd("chamber")},
    {Time = 86 / 30, Callback = apsSnd("hit")}
}

SWEP.Animations = {
    Idle = still("land_idle", 1),
    Inspect = still("land_idle", 1),
    Equip = clip("land_pullout", 0.9, nil),
    Draw = clip("land_pullout", 0.75, nil),
    Draw_Quick = clip("land_pullout", 0.5, nil),
    Holster = clip("land_putaway", 0.55, nil),
    Holster_Quick = clip("land_putaway", 0.25, nil),
    Fire = fire("land_fire_recoil", "Fire_Settle", false),
    Fire_Ads = fire("land_fire_ads", nil, false),
    Fire_Settle = clip("land_settle"),
    Reload = reload("land_reload", 3.26, RELOAD_EVENTS, 53 / 30),
    Reload_Empty = reload("land_reload_empty", 3.16, RELOAD_EMPTY_EVENTS, 53 / 30),
    Sprint_In = clip("land_sprint_in"),
    Sprint_Loop = clip("land_sprint_loop", 0.58, nil, 24.1379),
    Sprint_Out = clip("land_sprint_out"),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},

    Idle_UW = {Sequences = {"idle"}, Fps = 30, Length = FRAMES.idle / 30, Continue = true},
    Inspect_UW = holdUW(1),
    Equip_UW = clip("first_raise_uw", 1.1, nil),
    Draw_UW = clip("quick_raise", 0.5, nil),
    Draw_Quick_UW = clip("quick_raise", 0.75, nil),
    Holster_UW = clip("alt_drop_uw", 0.5, nil),
    Holster_Quick_UW = clip("alt_drop_uw", 0.25, nil),
    Fire_UW = fire("fire", nil, true),
    Fire_Ads_UW = fire("ads_fire", nil, true),
    Reload_UW = reload("reload", 3.26, RELOAD_UW_EVENTS, 53 / 30),
    Reload_Empty_UW = reload("reload_empty_uw", 3.16, RELOAD_EMPTY_UW_EVENTS, 53 / 30),
    Sprint_In_UW = clip("sprint_in_uw", FRAMES.sprint_in / 30, nil, FRAMES.sprint_in / 0.8),
    Sprint_Loop_UW = clip("sprint_loop", FRAMES.sprint_loop / 30, nil, FRAMES.sprint_loop / 0.66),
    Sprint_Out_UW = clip("sprint_out_uw", 38 / 30),
    Ads_In_UW = holdUW(0.3),
    Ads_Out_UW = holdUW(0.75),
    Jog_Out_UW = holdUW(1),
    Jump_UW = holdUW(1),
    Land_UW = holdUW(1),
    Firemode_Auto_UW = holdUW(0.35),
    Firemode_Semi_UW = holdUW(0.35),

    Ads_In = hold(0.25),
    Ads_Out = hold(0.25),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.35),
    Firemode_Semi = hold(0.35)
}
