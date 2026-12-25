AddCSLuaFile()

local FRAMES = {ads_down_acog = 10, ads_down_eotech = 10, ads_down_g28scope = 10, ads_down_reflex = 10, ads_fire = 10, ads_fire_g28scope = 10, ads_thermal_fire = 10, ads_up_acog = 10, ads_up_eotech = 10, ads_up_g28scope = 10, ads_up_reflex = 10, fire = 27, idle = 1, pullout = 31, pullout_fast = 20, pullout_first = 50, putaway = 22, putaway_fast = 15, reload = 89, reload_empty = 104, sprint_in = 5, sprint_loop = 16, sprint_out = 9}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_g28." .. name)) end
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
    Equip = clip("pullout_first", 1.7, {{Time = 19 / 30, Callback = snd("chamber")}}),
    Draw = clip("pullout", 1, nil),
    Draw_Quick = clip("pullout_fast", 0.7, nil),
    Holster = clip("putaway", 0.767, nil),
    Holster_Quick = clip("putaway_fast", 0.33, nil),
    Fire = fire("fire"),
    Fire_Ads = fire("ads_fire"),
    Fire_Scope_Ads = fire("ads_fire_g28scope"),
    Reload = reload("reload", 2.465, {{Time = 52 / 30, Callback = snd("cliphit")}, {Time = 42 / 30, Callback = snd("clipin")}, {Time = 18 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 66 / 30, Callback = snd("reload_end")}}, 42 / 30),
    Reload_Empty = reload("reload_empty", 2.805, {{Time = 52 / 30, Callback = snd("cliphit")}, {Time = 42 / 30, Callback = snd("clipin")}, {Time = 18 / 30, Callback = snd("clipout")}, {Time = 69 / 30, Callback = snd("hit")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 80 / 30, Callback = snd("reload_end")}}, 42 / 30),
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
        Fire_Ads = fire("ads_thermal_fire")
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
