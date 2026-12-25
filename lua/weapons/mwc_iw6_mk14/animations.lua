AddCSLuaFile()

local FRAMES = {fire = 23, fire_ads = 7, fire_ads_last = 23, fire_last = 23, idle = 1, pullout = 33, pullout_fast = 29, pullout_first = 57, putaway = 18, putaway_fast = 9, reload = 88, reload_empty = 120, scope_fire_ads = 7, scope_fire_ads_last = 7, sprint_in = 6, sprint_loop = 16, sprint_out = 9, thermal_fire_ads = 7}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_mk14." .. name)) end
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

local function fire(seq, settle)
    local anim = clip(seq, nil, {{Time = 0, Callback = function(self)
        self:DoParticle("MuzzleFlash", "muzzle")
        self:DoEjection("eject")
    end}})
    if settle then anim.SettleAnimation = settle end
    return anim
end

local function fireNoEject(seq, settle)
    local anim = clip(seq, nil, {{Time = 0, Callback = function(self)
        self:DoParticle("MuzzleFlash", "muzzle")
    end}})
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
    Equip = clip("pullout_first", 1.933, {{Time = 16 / 30, Callback = snd("chamber")}}),
    Draw = clip("pullout", 1.133, nil),
    Draw_Quick = clip("pullout_fast", 1, nil),
    Holster = clip("putaway", 0.633, nil),
    Holster_Quick = clip("putaway_fast", 0.33, nil),
    Fire = fire("fire"),
    Fire_Ads = fire("fire_ads"),
    Fire_Scope_Ads = fire("scope_fire_ads"),
    Fire_Scope_Ads_Last = fire("scope_fire_ads_last"),
    Fire_Last = fire("fire_last"),
    Fire_Last_Ads = fire("fire_ads_last"),
    Reload = reload("reload", 2.967, {{Time = 54 / 30, Callback = snd("clipin")}, {Time = 21 / 30, Callback = snd("clipout")}, {Time = 16 / 30, Callback = snd("grab")}, {Time = 0 / 30, Callback = snd("lift")}}, 54 / 30),
    Reload_Empty = reload("reload_empty", 4, {{Time = 81 / 30, Callback = snd("chamber")}, {Time = 52 / 30, Callback = snd("clipin")}, {Time = 20 / 30, Callback = snd("clipout")}, {Time = 17 / 30, Callback = snd("grab")}, {Time = 0 / 30, Callback = snd("lift")}}, 52 / 30),
    Sprint_In = clip("sprint_in"),
    Sprint_Loop = clip("sprint_loop"),
    Sprint_Out = clip("sprint_out"),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.3),
    Ads_Out = hold(0.3),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.35),
    Firemode_Semi = hold(0.35)
}

SWEP.GhostsAnimationSets = {
    thermal = {
        Fire_Ads = fire("thermal_fire_ads")
    }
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
