AddCSLuaFile()

local FRAMES = {
    idle = 1,
    pullout_first_ar = 44, pullout_ar_new = 37, pullout_fast = 16,
    putaway_ar_new = 17, putaway_fast = 7,
    fire_sniper = 20, ads_fire_sniper = 20, ads_fire_ar = 10, thermal_ads_fire_ar = 10,
    reload_sniper = 79, reload_empty_sniper = 96,
    reload_fast_sniper = 41, reload_empty_fast_sniper = 53,
    sprint_in = 6, sprint_loop = 16, sprint_out = 9,
}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_maverick." .. name)) end
end

local function clip(seq, length, events)
    return {Sequences = {seq}, Fps = 30, Length = length or FRAMES[seq] / 30, Events = events}
end

local function still(seq, length)
    return {Sequences = {seq}, Fps = 30, Length = length}
end

local function hold(length)
    return {Base = "Idle", Fps = 30, Length = length}
end

local function fire(seq)
    return clip(seq, nil, {{Time = 0, Callback = function(self)
        self:DoParticle("MuzzleFlash", "muzzle")
        self:DoEjection("eject")
    end}})
end

local function reload(seq, length, events, magTime)
    local anim = clip(seq, length, events)
    anim.MagLength = magTime
    return anim
end

SWEP.Animations = {
    Idle = still("idle", 1),
    Inspect = still("idle", 1),
    Equip = clip("pullout_first_ar", 1.5, {{Time = 16 / 30, Callback = snd("rm22_chamber")}, {Time = 29 / 30, Callback = snd("rm22_end")}}),
    Draw = clip("pullout_ar_new", 1.233, {{Time = 15 / 30, Callback = snd("rm22_end")}}),
    Draw_Quick = clip("pullout_fast", 0.567, nil),
    Holster = clip("putaway_ar_new", 0.567, nil),
    Holster_Quick = clip("putaway_fast", 0.25, nil),
    Fire = fire("fire_sniper"),
    Fire_Ads = fire("ads_fire_ar"),
    Fire_Ads_Scope = fire("ads_fire_sniper"),
    Reload = reload("reload_sniper", 2.667, {
        {Time = 0 / 30, Callback = snd("rm22_lift")},
        {Time = 23 / 30, Callback = snd("rm22_clap")},
        {Time = 26 / 30, Callback = snd("rm22_clipout")},
        {Time = 45 / 30, Callback = snd("rm22_clap")},
        {Time = 50 / 30, Callback = snd("rm22_clipin")},
        {Time = 64 / 30, Callback = snd("rm22_end")},
    }, 50 / 30),
    Reload_Empty = reload("reload_empty_sniper", 3.233, {
        {Time = 0 / 30, Callback = snd("rm22_lift")},
        {Time = 23 / 30, Callback = snd("rm22_clap")},
        {Time = 27 / 30, Callback = snd("rm22_clipout")},
        {Time = 45 / 30, Callback = snd("rm22_clap")},
        {Time = 50 / 30, Callback = snd("rm22_clipin")},
        {Time = 67 / 30, Callback = snd("rm22_chamber")},
        {Time = 81 / 30, Callback = snd("rm22_end")},
    }, 50 / 30),
    Reload_Fast = reload("reload_fast_sniper", 41 / 30, {
        {Time = 0 / 30, Callback = snd("rm22_lift")},
        {Time = 11 / 30, Callback = snd("rm22_clap")},
        {Time = 13 / 30, Callback = snd("rm22_clipout")},
        {Time = 22 / 30, Callback = snd("rm22_clipin")},
        {Time = 34 / 30, Callback = snd("rm22_end")},
    }, 22 / 30),
    Reload_Empty_Fast = reload("reload_empty_fast_sniper", 53 / 30, {
        {Time = 0 / 30, Callback = snd("rm22_lift")},
        {Time = 11 / 30, Callback = snd("rm22_clap")},
        {Time = 13 / 30, Callback = snd("rm22_clipout")},
        {Time = 22 / 30, Callback = snd("rm22_clipin")},
        {Time = 33 / 30, Callback = snd("rm22_chamber")},
        {Time = 45 / 30, Callback = snd("rm22_end")},
    }, 22 / 30),
    Sprint_In = clip("sprint_in"),
    Sprint_Loop = clip("sprint_loop"),
    Sprint_Out = clip("sprint_out"),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.5),
    Ads_Out = hold(0.45),
}

SWEP.GhostsAnimationSets = {
    thermal = {
        Fire_Ads = fire("thermal_ads_fire_ar"),
    },
}

do
    local function swSnd(alias)
        return function(self) self:DoSound(Sound(alias)) end
    end
    local function mw3Switch(seq, frames, marks)
        local events = {}
        for _, mark in ipairs(marks or {}) do
            table.insert(events, {Time = mark[1] / 30, Callback = swSnd(mark[2])})
        end
        return {Sequences = {seq}, Fps = 30, Length = frames / 30, NextSequence = "Idle", Events = events}
    end
    local function attachSwitchAnims(tbl, pfx)
        if not tbl then return end
        tbl.Hybrid_Scope_Up = mw3Switch(pfx .. "hybrid_scope_up", 44, {{0, "mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr"}, {20, "mwc_iw5.nt.weap_hybrid_flip_scope_on_plr"}})
        tbl.Hybrid_Scope_Down = mw3Switch(pfx .. "hybrid_scope_down", 33, {{0, "mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr"}, {11, "mwc_iw5.nt.weap_hybrid_flip_scope_off_plr"}})
        tbl.Hamr_Switch_On = mw3Switch(pfx .. "hamr_reflex_switch_on", 39, {{0, "mwc_iw5.nt.weap_hybrid_scope_lift_plr"}, {12, "mwc_iw5.nt.weap_hybrid_scope_on_plr"}})
        tbl.Hamr_Switch_Off = mw3Switch(pfx .. "hamr_reflex_switch_off", 39, {{0, "mwc_iw5.nt.weap_hybrid_scope_lift_plr"}, {12, "mwc_iw5.nt.weap_hybrid_scope_off_plr"}})
    end
    attachSwitchAnims(SWEP.Animations, "")
end
