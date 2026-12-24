AddCSLuaFile()

local FRAMES = {ads_down_acog = 13, ads_down_eotech = 13, ads_down_reflex = 13, ads_fire = 20, ads_fire_thermal = 10, ads_up_acog = 13, ads_up_eotech = 13, ads_up_reflex = 13, fire = 5, first_pullout = 59, idle = 1, nvg_off = 50, nvg_on = 50, pullout = 40, pullout_quick = 29, putaway = 20, putaway_quick = 10, recoil = 63, reload = 89, reload_empty = 113, settle = 22, sprint_in = 6, sprint_loop = 15, sprint_out = 6}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_pp19." .. name)) end
end

local function attSnd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_attachment." .. name)) end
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
    Equip = clip("first_pullout", 2, {{Time = 14 / 30, Callback = snd("chamber")}, {Time = 33 / 30, Callback = snd("reload_end")}}),
    Draw = clip("pullout", 1.36, {{Time = 19 / 30, Callback = snd("reload_end")}}),
    Draw_Quick = clip("pullout_quick", 1, {{Time = 9 / 30, Callback = snd("reload_end")}}),
    Holster = clip("putaway", 0.7, nil),
    Holster_Quick = clip("putaway_quick", 0.25, {{Time = 0 / 30, Callback = snd("lift")}}),
    Fire = fire("fire", "Fire_Settle"),
    Fire_Ads = fire("ads_fire"),
    Fire_Settle = clip("settle"),
    Reload = reload("reload", 3, {{Time = 49 / 30, Callback = snd("clipin")}, {Time = 1 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 70 / 30, Callback = snd("reload_end")}}, 49 / 30),
    Reload_Empty = reload("reload_empty", 3.8, {{Time = 74 / 30, Callback = snd("chamber")}, {Time = 47 / 30, Callback = snd("clipin")}, {Time = 1 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 89 / 30, Callback = snd("reload_end")}}, 47 / 30),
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
        Equip = clip("first_pullout", 2, {{Time = 14 / 30, Callback = snd("chamber")}, {Time = 33 / 30, Callback = snd("reload_end")}}),
        Draw = clip("pullout", 1.36, {{Time = 19 / 30, Callback = snd("reload_end")}}),
        Draw_Quick = clip("pullout_quick", 1, {{Time = 9 / 30, Callback = snd("reload_end")}}),
        Holster = clip("putaway", 0.7, nil),
        Holster_Quick = clip("putaway_quick", 0.25, {{Time = 0 / 30, Callback = snd("lift")}}),
        Fire = fire("fire"),
        Fire_Ads = fire("ads_fire"),
        Reload = reload("reload", 3, {{Time = 49 / 30, Callback = snd("clipin")}, {Time = 1 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 70 / 30, Callback = snd("reload_end")}}, 49 / 30),
        Reload_Empty = reload("reload_empty", 3.8, {{Time = 74 / 30, Callback = snd("chamber")}, {Time = 47 / 30, Callback = snd("clipin")}, {Time = 1 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 89 / 30, Callback = snd("reload_end")}}, 47 / 30),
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
