AddCSLuaFile()

local FRAMES = {ads_acog_down = 12, ads_acog_up = 11, ads_eotech_down = 12, ads_eotech_up = 12, ads_fire = 10, ads_fire_thermal = 10, ads_reflex_down = 12, ads_reflex_up = 12, akimbo_l_fire = 7, akimbo_l_idle = 200, akimbo_l_pullout = 20, akimbo_l_putaway = 12, akimbo_l_reload = 66, akimbo_l_reload_empty = 83, akimbo_l_sprint_in = 10, akimbo_l_sprint_loop = 30, akimbo_l_sprint_out = 10, akimbo_r_fire = 7, akimbo_r_idle = 200, akimbo_r_pullout = 22, akimbo_r_putaway = 14, akimbo_r_reload = 66, akimbo_r_reload_empty = 83, akimbo_r_sprint_in = 10, akimbo_r_sprint_loop = 30, akimbo_r_sprint_out = 10, fire = 5, first_pullout = 52, idle = 1, pullout = 31, pullout_quick = 26, putaway = 14, putaway_quick = 14, recoil = 53, reload = 75, reload_empty = 95, reload_empty_fast = 48, reload_fast = 38, settle = 25, sprint_in = 6, sprint_loop = 16, sprint_out = 9}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_kriss." .. name)) end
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
    Equip = clip("first_pullout", 1.76, {{Time = 0 / 30, Callback = snd("first_lift")}, {Time = 35 / 30, Callback = snd("reload_end")}, {Time = 15 / 30, Callback = snd("stock")}}),
    Draw = clip("pullout", 1.06, {{Time = 14 / 30, Callback = snd("reload_end")}}),
    Draw_Quick = clip("pullout_quick", 0.9, {{Time = 6 / 30, Callback = snd("reload_end")}}),
    Holster = clip("putaway", 0.5, nil),
    Holster_Quick = clip("putaway_quick", 0.26, nil),
    Fire = fire("fire", "Fire_Settle"),
    Fire_Ads = fire("ads_fire"),
    Fire_Settle = clip("settle"),
    Reload = reload("reload", 2.53, {{Time = 38 / 30, Callback = snd("clipin")}, {Time = 10 / 30, Callback = snd("clipout")}, {Time = 57 / 30, Callback = snd("reload_end")}}, 38 / 30),
    Reload_Empty = reload("reload_empty", 3.2, {{Time = 56 / 30, Callback = snd("chamber")}, {Time = 39 / 30, Callback = snd("clipin")}, {Time = 11 / 30, Callback = snd("clipout")}, {Time = 73 / 30, Callback = snd("reload_end")}}, 39 / 30),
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
        Idle = still("idle", 1),
        Inspect = still("idle", 1),
        Equip = clip("first_pullout", 1.76, {{Time = 0 / 30, Callback = snd("first_lift")}, {Time = 35 / 30, Callback = snd("reload_end")}, {Time = 15 / 30, Callback = snd("stock")}}),
        Draw = clip("pullout", 1.06, {{Time = 14 / 30, Callback = snd("reload_end")}}),
        Draw_Quick = clip("pullout_quick", 0.9, {{Time = 6 / 30, Callback = snd("reload_end")}}),
        Holster = clip("putaway", 0.5, nil),
        Holster_Quick = clip("putaway_quick", 0.26, nil),
        Fire = fire("fire"),
        Fire_Ads = fire("ads_fire"),
        Reload = reload("reload", 2.53, {{Time = 38 / 30, Callback = snd("clipin")}, {Time = 10 / 30, Callback = snd("clipout")}, {Time = 57 / 30, Callback = snd("reload_end")}}, 38 / 30),
        Reload_Empty = reload("reload_empty", 3.2, {{Time = 56 / 30, Callback = snd("chamber")}, {Time = 39 / 30, Callback = snd("clipin")}, {Time = 11 / 30, Callback = snd("clipout")}, {Time = 73 / 30, Callback = snd("reload_end")}}, 39 / 30),
        Sprint_In = clip("sprint_in"),
        Sprint_Loop = clip("sprint_loop"),
        Sprint_Out = clip("sprint_out")
    },
    thermal = {
        Fire_Ads = fire("ads_fire_thermal")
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
