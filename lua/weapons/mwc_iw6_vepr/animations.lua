AddCSLuaFile()

local FRAMES = {ads_fire = 7, ads_thermal_fire = 10, fire = 3, first_time_pullout = 50, grip_ads_fire = 7, grip_fire = 3, grip_first_time_pullout = 50, grip_idle = 1, grip_pullout = 32, grip_putaway = 15, grip_quick_pullout = 28, grip_reload = 89, grip_reload_empty = 111, grip_settle = 29, grip_sprint_in = 6, grip_sprint_loop = 16, grip_sprint_out = 9, idle = 1, pullout = 32, putaway = 15, quick_pullout = 28, recoil = 63, reload = 89, reload_empty = 111, settle = 25, sprint_in = 6, sprint_loop = 16, sprint_out = 9}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_vepr." .. name)) end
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
    Equip = clip("first_time_pullout", 1.66, {{Time = 23 / 30, Callback = snd("chamber")}, {Time = 8 / 30, Callback = snd("lift")}, {Time = 38 / 30, Callback = snd("lift")}}),
    Draw = clip("pullout", 1.066, {{Time = 4 / 30, Callback = snd("ak47_lift")}}),
    Draw_Quick = clip("quick_pullout", 1, nil),
    Holster = clip("putaway", 0.5, {{Time = 3 / 30, Callback = snd("ak47_lift")}}),
    Holster_Quick = clip("putaway", 0.25, {{Time = 3 / 30, Callback = snd("ak47_lift")}}),
    Fire = fire("fire", "Fire_Settle"),
    Fire_Ads = fire("ads_fire"),
    Fire_Settle = clip("settle"),
    Reload = reload("reload", 2.96, {{Time = 48 / 30, Callback = snd("clipin")}, {Time = 22 / 30, Callback = snd("clipout")}, {Time = 4 / 30, Callback = snd("lift")}, {Time = 69 / 30, Callback = snd("reload_end")}}, 48 / 30),
    Reload_Empty = reload("reload_empty", 3.7, {{Time = 72 / 30, Callback = snd("chamber")}, {Time = 48 / 30, Callback = snd("clipin")}, {Time = 22 / 30, Callback = snd("clipout")}, {Time = 4 / 30, Callback = snd("lift")}, {Time = 91 / 30, Callback = snd("reload_end")}}, 48 / 30),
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
        Equip = clip("grip_first_time_pullout", 1.66, {{Time = 20 / 30, Callback = snd("chamber")}, {Time = 8 / 30, Callback = snd("lift")}, {Time = 34 / 30, Callback = snd("lift")}}),
        Draw = clip("grip_pullout", 1.066, {{Time = 4 / 30, Callback = snd("lift")}}),
        Draw_Quick = clip("grip_quick_pullout", 1, nil),
        Holster = clip("grip_putaway", 0.5, {{Time = 3 / 30, Callback = snd("lift")}}),
        Holster_Quick = clip("grip_putaway", 0.25, {{Time = 3 / 30, Callback = snd("lift")}}),
        Fire = fire("grip_fire", "Fire_Settle"),
        Fire_Ads = fire("grip_ads_fire"),
        Fire_Settle = clip("grip_settle"),
        Reload = reload("grip_reload", 2.96, {{Time = 0 / 30, Callback = snd("thermal_toggle_off")}, {Time = 50 / 30, Callback = snd("clipin")}, {Time = 22 / 30, Callback = snd("clipout")}, {Time = 4 / 30, Callback = snd("lift")}, {Time = 65 / 30, Callback = snd("lift")}}, 50 / 30),
        Reload_Empty = reload("grip_reload_empty", 3.7, {{Time = 72 / 30, Callback = snd("chamber")}, {Time = 51 / 30, Callback = snd("clipin")}, {Time = 22 / 30, Callback = snd("clipout")}, {Time = 8 / 30, Callback = snd("lift")}, {Time = 87 / 30, Callback = snd("lift")}}, 51 / 30),
        Sprint_In = clip("grip_sprint_in"),
        Sprint_Loop = clip("grip_sprint_loop"),
        Sprint_Out = clip("grip_sprint_out")
    },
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
    attachSwitchAnims(SWEP.GhostsAnimationSets and SWEP.GhostsAnimationSets.grip, "grip_")
end
