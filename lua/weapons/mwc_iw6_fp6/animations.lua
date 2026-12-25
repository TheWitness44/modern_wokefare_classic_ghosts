AddCSLuaFile()

local FRAMES = {fire = 9, fire_ads = 9, grip_fire = 9, grip_fire_ads = 9, grip_fire_rechamber = 12, grip_fire_rechamber_ads = 13, grip_idle = 1, grip_pullout = 30, grip_pullout_fast = 15, grip_putaway = 26, grip_putaway_quick = 15, grip_reload_in_1 = 64, grip_reload_in_2 = 79, grip_reload_in_3 = 94, grip_reload_in_4 = 110, grip_reload_in_5 = 124, grip_sprint_in = 6, grip_sprint_loop = 16, grip_sprint_out = 13, idle = 1, pullout = 32, pullout_fast = 15, putaway = 30, putaway_quick = 14, rechamber = 13, rechamber_ads = 13, reload = 124, reload_in_1 = 64, reload_in_2 = 79, reload_in_3 = 94, reload_in_4 = 110, reload_in_5 = 124, sprint_in = 6, sprint_loop = 16, sprint_out = 13}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_fp6." .. name)) end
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
    Holster = clip("putaway", 0.83, nil),
    Holster_Quick = clip("putaway_quick", 0.25, nil),
    Fire = fireNoEject("fire"),
    Fire_Ads = fireNoEject("fire_ads"),
    Rechamber = rechamber("rechamber", 0.37, {{Time = 1 / 30, Callback = snd("chamber")}, {Time = 2 / 30, Callback = ejectShell}}),
    Rechamber_Ads = rechamber("rechamber_ads", 0.37, {{Time = 1 / 30, Callback = snd("chamber")}, {Time = 2 / 30, Callback = ejectShell}}),
    Reload_1 = reloadRechamber("reload_in_1", nil, {{Time = 43 / 30, Callback = snd("chamber")}, {Time = 20 / 30, Callback = snd("insert")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 60 / 30, Callback = snd("reload_end")}}, 20 / 30),
    Reload_2 = reloadRechamber("reload_in_2", nil, {{Time = 57 / 30, Callback = snd("chamber")}, {Time = 20 / 30, Callback = snd("insert")}, {Time = 33 / 30, Callback = snd("insert")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 72 / 30, Callback = snd("reload_end")}}, 33 / 30),
    Reload_3 = reloadRechamber("reload_in_3", nil, {{Time = 71 / 30, Callback = snd("chamber")}, {Time = 20 / 30, Callback = snd("insert")}, {Time = 33 / 30, Callback = snd("insert")}, {Time = 52 / 30, Callback = snd("insert")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 88 / 30, Callback = snd("reload_end")}}, 52 / 30),
    Reload_4 = reloadRechamber("reload_in_4", nil, {{Time = 87 / 30, Callback = snd("chamber")}, {Time = 19 / 30, Callback = snd("insert")}, {Time = 33 / 30, Callback = snd("insert")}, {Time = 52 / 30, Callback = snd("insert")}, {Time = 66 / 30, Callback = snd("insert")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 104 / 30, Callback = snd("reload_end")}}, 66 / 30),
    Reload_5 = reloadRechamber("reload_in_5", nil, {{Time = 100 / 30, Callback = snd("chamber")}, {Time = 23 / 30, Callback = snd("insert")}, {Time = 39 / 30, Callback = snd("insert")}, {Time = 55 / 30, Callback = snd("insert")}, {Time = 70 / 30, Callback = snd("insert")}, {Time = 86 / 30, Callback = snd("insert")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 118 / 30, Callback = snd("reload_end")}}, 86 / 30),
    Reload = reloadRechamber("reload_in_5", nil, {{Time = 100 / 30, Callback = snd("chamber")}, {Time = 23 / 30, Callback = snd("insert")}, {Time = 39 / 30, Callback = snd("insert")}, {Time = 55 / 30, Callback = snd("insert")}, {Time = 70 / 30, Callback = snd("insert")}, {Time = 86 / 30, Callback = snd("insert")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 118 / 30, Callback = snd("reload_end")}}, 86 / 30),
    Reload_Empty = reloadRechamber("reload_in_5", nil, {{Time = 100 / 30, Callback = snd("chamber")}, {Time = 23 / 30, Callback = snd("insert")}, {Time = 39 / 30, Callback = snd("insert")}, {Time = 55 / 30, Callback = snd("insert")}, {Time = 70 / 30, Callback = snd("insert")}, {Time = 86 / 30, Callback = snd("insert")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 118 / 30, Callback = snd("reload_end")}}, 86 / 30),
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

SWEP.GhostsAnimationSets = {
    grip = {
        Idle = still("grip_idle", 1),
        Inspect = still("grip_idle", 1),
        Equip = clip("grip_pullout", 1, nil),
        Draw = clip("grip_pullout", 1, nil),
        Draw_Quick = clip("grip_pullout_fast", 0.5, nil),
        Holster = clip("grip_putaway", 0.83, nil),
        Holster_Quick = clip("grip_putaway_quick", 0.25, nil),
        Fire = fireNoEject("grip_fire"),
        Fire_Ads = fireNoEject("grip_fire_ads"),
        Rechamber = rechamber("grip_fire_rechamber", 0.37, {{Time = 1 / 30, Callback = snd("chamber")}, {Time = 2 / 30, Callback = ejectShell}}),
        Rechamber_Ads = rechamber("grip_fire_rechamber_ads", 0.37, {{Time = 1 / 30, Callback = snd("chamber")}, {Time = 2 / 30, Callback = ejectShell}}),
        Reload_1 = reloadRechamber("grip_reload_in_1", nil, {{Time = 43 / 30, Callback = snd("chamber")}, {Time = 20 / 30, Callback = snd("insert")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 60 / 30, Callback = snd("reload_end")}}, 20 / 30),
        Reload_2 = reloadRechamber("grip_reload_in_2", nil, {{Time = 57 / 30, Callback = snd("chamber")}, {Time = 20 / 30, Callback = snd("insert")}, {Time = 33 / 30, Callback = snd("insert")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 72 / 30, Callback = snd("reload_end")}}, 33 / 30),
        Reload_3 = reloadRechamber("grip_reload_in_3", nil, {{Time = 71 / 30, Callback = snd("chamber")}, {Time = 20 / 30, Callback = snd("insert")}, {Time = 33 / 30, Callback = snd("insert")}, {Time = 52 / 30, Callback = snd("insert")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 88 / 30, Callback = snd("reload_end")}}, 52 / 30),
        Reload_4 = reloadRechamber("grip_reload_in_4", nil, {{Time = 87 / 30, Callback = snd("chamber")}, {Time = 19 / 30, Callback = snd("insert")}, {Time = 33 / 30, Callback = snd("insert")}, {Time = 52 / 30, Callback = snd("insert")}, {Time = 66 / 30, Callback = snd("insert")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 104 / 30, Callback = snd("reload_end")}}, 66 / 30),
        Reload_5 = reloadRechamber("grip_reload_in_5", nil, {{Time = 100 / 30, Callback = snd("chamber")}, {Time = 23 / 30, Callback = snd("insert")}, {Time = 39 / 30, Callback = snd("insert")}, {Time = 55 / 30, Callback = snd("insert")}, {Time = 70 / 30, Callback = snd("insert")}, {Time = 86 / 30, Callback = snd("insert")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 118 / 30, Callback = snd("reload_end")}}, 86 / 30),
        Reload = reloadRechamber("grip_reload_in_5", nil, {{Time = 100 / 30, Callback = snd("chamber")}, {Time = 23 / 30, Callback = snd("insert")}, {Time = 39 / 30, Callback = snd("insert")}, {Time = 55 / 30, Callback = snd("insert")}, {Time = 70 / 30, Callback = snd("insert")}, {Time = 86 / 30, Callback = snd("insert")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 118 / 30, Callback = snd("reload_end")}}, 86 / 30),
        Reload_Empty = reloadRechamber("grip_reload_in_5", nil, {{Time = 100 / 30, Callback = snd("chamber")}, {Time = 23 / 30, Callback = snd("insert")}, {Time = 39 / 30, Callback = snd("insert")}, {Time = 55 / 30, Callback = snd("insert")}, {Time = 70 / 30, Callback = snd("insert")}, {Time = 86 / 30, Callback = snd("insert")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 118 / 30, Callback = snd("reload_end")}}, 86 / 30),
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
