AddCSLuaFile()

local FRAMES = {ads_down_acog = 10, ads_down_eotech = 10, ads_down_reflex = 10, ads_down_tactical = 8, ads_fire = 6, ads_fire_tactical = 6, ads_up_acog = 10, ads_up_eotech = 10, ads_up_reflex = 10, ads_up_tactical = 8, fire = 6, fire_tactical = 6, idle = 1, idle_tactical = 300, melee_tactical = 15, pullout = 16, pullout_fast = 16, pullout_tactical = 28, putaway = 10, putaway_fast = 10, putaway_tactical = 30, recoil = 15, reload = 63, reload_empty = 88, reload_tactical = 88, reload_tactical_partial = 59, settle = 22, settle_tactical = 22, sprint_in = 5, sprint_in_tactical = 9, sprint_loop = 19, sprint_loop_tactical = 16, sprint_out = 6, sprint_out_tactical = 9}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_pdw." .. name)) end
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
    Equip = clip("pullout", 0.56, nil),
    Draw = clip("pullout", 0.56, nil),
    Draw_Quick = clip("pullout_fast", 0.3, nil),
    Holster = clip("putaway", 0.4, nil),
    Holster_Quick = clip("putaway_fast", 0.36, nil),
    Fire = fire("fire"),
    Fire_Ads = fire("ads_fire"),
    Reload = reload("reload", 63 / 30, {{Time = 33 / 30, Callback = snd("clipin")}, {Time = 12 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 59 / 30, Callback = snd("reload_end")}}, 33 / 30),
    Reload_Empty = reload("reload_empty", 2.96, {{Time = 65 / 30, Callback = snd("chamber")}, {Time = 33 / 30, Callback = snd("clipin")}, {Time = 12 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 84 / 30, Callback = snd("reload_end")}}, 33 / 30),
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
    Firemode_Semi = hold(0.35),
    Melee_Own = clip("melee_tactical", 0.53, nil)
}

SWEP.GhostsAnimationSets = {
    grip = {
        Idle = still("idle", 1),
        Inspect = still("idle", 1),
        Equip = clip("pullout", 0.56, nil),
        Draw = clip("pullout", 0.56, nil),
        Draw_Quick = clip("pullout_fast", 0.3, nil),
        Holster = clip("putaway", 0.4, nil),
        Holster_Quick = clip("putaway_fast", 0.36, nil),
        Fire = fire("fire"),
        Fire_Ads = fire("ads_fire"),
        Reload = reload("reload", 63 / 30, {{Time = 33 / 30, Callback = snd("clipin")}, {Time = 12 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 59 / 30, Callback = snd("reload_end")}}, 33 / 30),
        Reload_Empty = reload("reload_empty", 2.96, {{Time = 65 / 30, Callback = snd("chamber")}, {Time = 33 / 30, Callback = snd("clipin")}, {Time = 12 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 84 / 30, Callback = snd("reload_end")}}, 33 / 30),
        Sprint_In = clip("sprint_in"),
        Sprint_Loop = clip("sprint_loop"),
        Sprint_Out = clip("sprint_out")
    },
    iw4_tactical = {
        Idle = still("idle_tactical", 1),
        Inspect = still("idle_tactical", 1),
        Equip = clip("pullout_tactical", 0.56, nil),
        Draw = clip("pullout_tactical", 0.56, nil),
        Draw_Quick = clip("pullout_tactical", 0.3, nil),
        Holster = clip("putaway_tactical", 0.4, nil),
        Holster_Quick = clip("putaway_tactical", 0.36, nil),
        Fire = fire("fire_tactical", "Fire_Settle"),
        Fire_Ads = fire("ads_fire_tactical"),
        Fire_Settle = clip("settle_tactical"),
        Fire_Last = fire("fire_tactical"),
        Fire_Last_Ads = fire("ads_fire_tactical"),
        Reload = reload("reload_tactical_partial", 59 / 30, {{Time = 33 / 30, Callback = snd("clipin")}, {Time = 12 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 55 / 30, Callback = snd("reload_end")}}, 33 / 30),
        Reload_Empty = reload("reload_tactical", 2.96, {{Time = 65 / 30, Callback = snd("chamber")}, {Time = 33 / 30, Callback = snd("clipin")}, {Time = 12 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 83 / 30, Callback = snd("reload_end")}}, 33 / 30),
        Sprint_In = clip("sprint_in_tactical"),
        Sprint_Loop = clip("sprint_loop_tactical"),
        Sprint_Out = clip("sprint_out_tactical"),
        Melee_Own = clip("melee_tactical", 0.53, nil),
        Super_Sprint_In = {Base = "Sprint_In"},
        Super_Sprint_Loop = {Base = "Sprint_Loop"},
        Super_Sprint_Out = {Base = "Sprint_Out"},
        Ads_In = hold(0.2),
        Ads_Out = hold(0.2),
        Jog_Out = hold(1),
        Jump = hold(1),
        Land = hold(1)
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
    attachSwitchAnims(SWEP.GhostsAnimationSets and SWEP.GhostsAnimationSets.iw4_tactical, "iw4_tactical_")
end
