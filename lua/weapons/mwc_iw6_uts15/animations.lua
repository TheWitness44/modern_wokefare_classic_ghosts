AddCSLuaFile()

local FRAMES = {fire = 10, fire_ads = 9, grip_fire = 10, grip_fire_ads = 9, grip_idle = 1, grip_pullout = 29, grip_pullout_fast = 33, grip_putaway = 26, grip_putaway_fast = 14, grip_rechamber = 18, grip_rechamber_ads = 13, grip_reload_end = 43, grip_reload_loop = 21, grip_reload_start = 50, grip_sprint_in = 6, grip_sprint_loop = 15, grip_sprint_out = 5, idle = 1, pullout = 29, pullout_fast = 33, putaway = 26, putaway_fast = 14, rechamber = 18, rechamber_ads = 12, reload_empty = 1, reload_end = 41, reload_loop = 21, reload_start = 50, sprint_in = 6, sprint_loop = 16, sprint_out = 5}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_uts15." .. name)) end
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
    Equip = clip("pullout", 1, nil),
    Draw = clip("pullout", 1, nil),
    Draw_Quick = clip("pullout_fast", 0.5, nil),
    Holster = clip("putaway", 0.75, nil),
    Holster_Quick = clip("putaway_fast", 0.25, nil),
    Fire = fireNoEject("fire"),
    Fire_Ads = fireNoEject("fire_ads"),
    Rechamber = rechamber("rechamber", 0.37, {{Time = 0 / 30, Callback = snd("chamber")}, {Time = 1 / 30, Callback = ejectShell}}),
    Rechamber_Ads = rechamber("rechamber_ads", 0.37, {{Time = 0 / 30, Callback = snd("chamber")}, {Time = 1 / 30, Callback = ejectShell}}),
    Reload_Start = reload("reload_start", 1.667, {{Time = 0 / 30, Callback = snd("lift")}, {Time = 33 / 30, Callback = snd("uts15_load")}}, 33 / 30),
    Reload_Loop = reload("reload_loop", 0.7, {{Time = 5 / 30, Callback = snd("uts15_load")}}, 5 / 30),
    Reload_End = clip("reload_end", 1.367, {{Time = 14 / 30, Callback = snd("chamber")}, {Time = 1 / 30, Callback = snd("grab")}, {Time = 31 / 30, Callback = snd("reload_end")}}),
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
    Firemode_Semi = hold(0.35)
}

SWEP.IW4SegmentedReload = {
    Start = {Time = 1.667, Add = 1.1},
    Loop = {Time = 0.7, Add = 0.1667},
    End = {Time = 1.367}
}

SWEP.GhostsAnimationSets = {
    grip = {
        Idle = still("grip_idle", 1),
        Inspect = still("grip_idle", 1),
        Equip = clip("grip_pullout", 1, nil),
        Draw = clip("grip_pullout", 1, nil),
        Draw_Quick = clip("grip_pullout_fast", 0.5, nil),
        Holster = clip("grip_putaway", 0.75, nil),
        Holster_Quick = clip("grip_putaway_fast", 0.25, nil),
        Fire = fireNoEject("grip_fire"),
        Fire_Ads = fireNoEject("grip_fire_ads"),
        Rechamber = rechamber("grip_rechamber", 0.37, {{Time = 0 / 30, Callback = snd("chamber")}, {Time = 1 / 30, Callback = ejectShell}}),
        Rechamber_Ads = rechamber("grip_rechamber_ads", 0.37, {{Time = 1 / 30, Callback = snd("chamber")}, {Time = 2 / 30, Callback = ejectShell}}),
        Reload_Start = reload("grip_reload_start", 1.667, {{Time = 0 / 30, Callback = snd("lift")}, {Time = 33 / 30, Callback = snd("uts15_load")}}, 33 / 30),
        Reload_Loop = reload("grip_reload_loop", 0.7, {{Time = 5 / 30, Callback = snd("uts15_load")}}, 5 / 30),
        Reload_End = clip("grip_reload_end", 1.367, {{Time = 14 / 30, Callback = snd("chamber")}, {Time = 2 / 30, Callback = snd("grab")}, {Time = 33 / 30, Callback = snd("reload_end")}}),
        Sprint_In = clip("grip_sprint_in"),
        Sprint_Loop = clip("grip_sprint_loop"),
        Sprint_Out = clip("grip_sprint_out")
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
    attachSwitchAnims(SWEP.GhostsAnimationSets and SWEP.GhostsAnimationSets.grip, "grip_")
end
