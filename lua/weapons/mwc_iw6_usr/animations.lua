AddCSLuaFile()

local FRAMES = {acog_ads_fire = 7, acog_ads_rechamber = 33, ads_fire = 7, ads_rechamber = 33, first_pullout = 60, idle = 1, pullout = 40, pullout_fast = 27, putaway = 29, putaway_fast = 10, reload = 104, reload_empty = 140, sprint_in = 6, sprint_loop = 16, sprint_out = 9, thermal_fire = 7, thermal_rechamber = 33}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_usr." .. name)) end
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
    Equip = clip("first_pullout", 2.03, {{Time = 24 / 30, Callback = snd("bolt_close")}}),
    Draw = clip("pullout", 1.36, nil),
    Draw_Quick = clip("pullout_fast", 0.5, nil),
    Holster = clip("putaway", 1, nil),
    Holster_Quick = clip("putaway_fast", 0.33, nil),
    Fire = fireNoEject("ads_fire"),
    Fire_Ads = fireNoEject("ads_fire"),
    Rechamber = rechamber("ads_rechamber", 0.8, {{Time = 18 / 30, Callback = snd("bolt_close")}, {Time = 3 / 30, Callback = snd("bolt_open")}, {Time = 7 / 30, Callback = ejectShell}}),
    Rechamber_Ads = rechamber("ads_rechamber", 0.8, {{Time = 18 / 30, Callback = snd("bolt_close")}, {Time = 3 / 30, Callback = snd("bolt_open")}, {Time = 7 / 30, Callback = ejectShell}}),
    Reload = reload("reload", 3.5, {{Time = 68 / 30, Callback = snd("clipin")}, {Time = 27 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}}, 68 / 30),
    Reload_Empty = reloadRechamber("reload_empty", 4.7, {{Time = 121 / 30, Callback = snd("bolt_close")}, {Time = 11 / 30, Callback = snd("bolt_open")}, {Time = 98 / 30, Callback = snd("clipin")}, {Time = 57 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}}, 98 / 30),
    Sprint_In = clip("sprint_in"),
    Sprint_Loop = clip("sprint_loop"),
    Sprint_Out = clip("sprint_out"),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.48),
    Ads_Out = hold(0.4),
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
        Equip = clip("first_pullout", 2.03, {{Time = 24 / 30, Callback = snd("bolt_close")}}),
        Draw = clip("pullout", 1.36, nil),
        Draw_Quick = clip("pullout_fast", 0.5, nil),
        Holster = clip("putaway", 1, nil),
        Holster_Quick = clip("putaway_fast", 0.33, nil),
        Fire = fireNoEject("ads_fire"),
        Fire_Ads = fireNoEject("ads_fire"),
        Rechamber = rechamber("ads_rechamber", 0.8, {{Time = 18 / 30, Callback = snd("bolt_close")}, {Time = 3 / 30, Callback = snd("bolt_open")}, {Time = 7 / 30, Callback = ejectShell}}),
        Rechamber_Ads = rechamber("ads_rechamber", 0.8, {{Time = 18 / 30, Callback = snd("bolt_close")}, {Time = 3 / 30, Callback = snd("bolt_open")}, {Time = 7 / 30, Callback = ejectShell}}),
        Reload = reload("reload", 3.5, {{Time = 68 / 30, Callback = snd("clipin")}, {Time = 27 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}}, 68 / 30),
        Reload_Empty = reloadRechamber("reload_empty", 4.7, {{Time = 121 / 30, Callback = snd("bolt_close")}, {Time = 11 / 30, Callback = snd("bolt_open")}, {Time = 98 / 30, Callback = snd("clipin")}, {Time = 57 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}}, 98 / 30),
        Sprint_In = clip("sprint_in"),
        Sprint_Loop = clip("sprint_loop"),
        Sprint_Out = clip("sprint_out")
    },
    acog = {
        Fire_Ads = fireNoEject("acog_ads_fire"),
        Rechamber_Ads = rechamber("acog_ads_rechamber", 0.8, {{Time = 18 / 30, Callback = snd("bolt_close")}, {Time = 2 / 30, Callback = snd("bolt_open")}, {Time = 6 / 30, Callback = ejectShell}})
    },
    thermal = {
        Fire_Ads = fireNoEject("thermal_fire"),
        Rechamber_Ads = rechamber("thermal_rechamber", 0.8, {{Time = 18 / 30, Callback = snd("bolt_close")}, {Time = 3 / 30, Callback = snd("bolt_open")}, {Time = 7 / 30, Callback = ejectShell}})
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
    attachSwitchAnims(SWEP.GhostsAnimationSets and SWEP.GhostsAnimationSets.grip, "")
end
