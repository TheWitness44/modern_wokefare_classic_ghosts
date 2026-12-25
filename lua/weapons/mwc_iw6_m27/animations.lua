AddCSLuaFile()

local FRAMES = {ads_fire = 5, ads_fire_gl = 5, ads_fire_shotty = 5, fire = 3, fire_gl = 3, fire_shotty = 3, first_time_pullout = 94, gl_fire = 13, gl_fromgrenade = 17, gl_grenade_idle = 1, gl_idle = 1, gl_pullout = 42, gl_pullout_fast = 26, gl_pullout_first = 94, gl_putaway = 27, gl_putaway_fast = 9, gl_reload = 74, gl_sprint_in = 7, gl_sprint_loop = 16, gl_sprint_out = 13, gl_togrenade = 14, idle = 1, pullout = 42, putaway = 27, quick_pullout = 26, quick_putaway = 9, recoil = 340, reload = 142, reload_empty = 168, reload_empty_gl = 168, reload_empty_shotty = 168, reload_gl = 142, reload_shotty = 142, settle = 25, settle_gl = 26, settle_shotty = 25, shotty_ads_fire = 28, shotty_ads_last_fire = 7, shotty_fire = 28, shotty_idle = 1, shotty_last_fire = 7, shotty_pullout = 42, shotty_pullout_fast = 26, shotty_pullout_first = 89, shotty_putaway = 27, shotty_putaway_fast = 9, shotty_reload = 122, shotty_sprint_in = 6, shotty_sprint_loop = 16, shotty_sprint_out = 13, sprint_in = 6, sprint_loop = 16, sprint_out = 13}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_m27." .. name)) end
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
    Equip = clip("first_time_pullout", 3.167, {{Time = 36 / 30, Callback = snd("firstraise_chamber")}, {Time = 0 / 30, Callback = snd("lift")}}),
    Draw = clip("pullout", 1.433, {{Time = 0 / 30, Callback = snd("m60_raise")}}),
    Draw_Quick = clip("quick_pullout", 0.876, {{Time = 1 / 30, Callback = snd("lift")}}),
    Holster = clip("putaway", 0.633, {{Time = 0 / 30, Callback = snd("m60_drop")}}),
    Holster_Quick = clip("quick_putaway", 0.33, {{Time = 0 / 30, Callback = snd("m60_drop")}}),
    Fire = fire("fire", "Fire_Settle"),
    Fire_Ads = fire("ads_fire"),
    Fire_Settle = clip("settle"),
    Reload = reload("reload", 4.767, {{Time = 101 / 30, Callback = snd("clipin")}, {Time = 24 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 123 / 30, Callback = snd("reload_end")}}, 101 / 30),
    Reload_Empty = reload("reload_empty", 5.633, {{Time = 130 / 30, Callback = snd("chamber")}, {Time = 100 / 30, Callback = snd("clipin")}, {Time = 24 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 151 / 30, Callback = snd("reload_end")}}, 100 / 30),
    Sprint_In = clip("sprint_in"),
    Sprint_Loop = clip("sprint_loop"),
    Sprint_Out = clip("sprint_out"),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.35),
    Ads_Out = hold(0.35),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.35),
    Firemode_Semi = hold(0.35)
}

SWEP.GhostsAnimationSets = {
    gl = {
        Idle = still("gl_idle", 1),
        Inspect = still("gl_idle", 1),
        Equip = clip("gl_pullout_first", 3.167, {{Time = 36 / 30, Callback = snd("firstraise_chamber")}, {Time = 0 / 30, Callback = snd("lift")}}),
        Draw = clip("gl_pullout", 1.433, {{Time = 0 / 30, Callback = snd("m60_raise")}}),
        Draw_Quick = clip("gl_pullout_fast", 0.876, {{Time = 1 / 30, Callback = snd("lift")}}),
        Holster = clip("gl_putaway", 0.633, {{Time = 0 / 30, Callback = snd("m60_drop")}}),
        Holster_Quick = clip("gl_putaway_fast", 0.33, {{Time = 0 / 30, Callback = snd("m60_drop")}}),
        Fire = fire("fire_gl", "Fire_Settle"),
        Fire_Ads = fire("ads_fire_gl"),
        Fire_Settle = clip("settle_gl"),
        Reload = reload("reload_gl", 4.767, {{Time = 101 / 30, Callback = snd("clipin")}, {Time = 24 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 123 / 30, Callback = snd("reload_end")}}, 101 / 30),
        Reload_Empty = reload("reload_empty_gl", 5.633, {{Time = 130 / 30, Callback = snd("chamber")}, {Time = 100 / 30, Callback = snd("clipin")}, {Time = 24 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 151 / 30, Callback = snd("reload_end")}}, 100 / 30),
        Sprint_In = clip("gl_sprint_in"),
        Sprint_Loop = clip("gl_sprint_loop"),
        Sprint_Out = clip("gl_sprint_out"),
        Underbarrel_On = thenPlay(clip("gl_togrenade", nil, nil), "Underbarrel_Idle"),
        Underbarrel_Off = thenPlay(clip("gl_fromgrenade", nil, nil), "Idle"),
        Underbarrel_Idle = still("gl_grenade_idle", 1),
        Underbarrel_Fire = thenPlay(clip("gl_fire"), "Underbarrel_Idle"),
        Underbarrel_Reload = thenPlay(reload("gl_reload", nil, {{Time = 44 / 30, Callback = attSnd("gl_end")}, {Time = 0 / 30, Callback = attSnd("gl_lift")}, {Time = 34 / 30, Callback = attSnd("gl_roundin")}}, 34 / 30), "Underbarrel_Idle")
    },
    shotgun = {
        Idle = still("shotty_idle", 1),
        Inspect = still("shotty_idle", 1),
        Equip = clip("shotty_pullout_first", 3.167, {{Time = 36 / 30, Callback = snd("firstraise_chamber")}, {Time = 0 / 30, Callback = snd("lift")}}),
        Draw = clip("shotty_pullout", 1.433, {{Time = 0 / 30, Callback = snd("m60_raise")}}),
        Draw_Quick = clip("shotty_pullout_fast", 0.876, {{Time = 1 / 30, Callback = snd("lift")}}),
        Holster = clip("shotty_putaway", 0.633, {{Time = 0 / 30, Callback = snd("m60_drop")}}),
        Holster_Quick = clip("shotty_putaway_fast", 0.33, {{Time = 0 / 30, Callback = snd("m60_drop")}}),
        Fire = fire("fire_shotty"),
        Fire_Ads = fire("ads_fire_shotty"),
        Fire_Last = fire("shotty_last_fire"),
        Fire_Last_Ads = fire("shotty_ads_last_fire"),
        Reload = reload("reload_shotty", 4.767, {{Time = 101 / 30, Callback = snd("clipin")}, {Time = 24 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 123 / 30, Callback = snd("reload_end")}}, 101 / 30),
        Reload_Empty = reload("reload_empty_shotty", 5.633, {{Time = 130 / 30, Callback = snd("chamber")}, {Time = 100 / 30, Callback = snd("clipin")}, {Time = 24 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 151 / 30, Callback = snd("reload_end")}}, 100 / 30),
        Sprint_In = clip("shotty_sprint_in"),
        Sprint_Loop = clip("shotty_sprint_loop"),
        Sprint_Out = clip("shotty_sprint_out"),
        Underbarrel_Idle = still("shotty_idle", 1),
        Underbarrel_Fire = thenPlay(clip("shotty_fire"), "Underbarrel_Idle"),
        Underbarrel_Fire_Last = thenPlay(clip("shotty_last_fire"), "Underbarrel_Idle"),
        Underbarrel_Reload = thenPlay(reload("shotty_reload", nil, {{Time = 62 / 30, Callback = snd("shotattach_clipin")}, {Time = 29 / 30, Callback = snd("shotattach_clipout")}, {Time = 95 / 30, Callback = snd("shotattach_end")}, {Time = 76 / 30, Callback = snd("shotattach_hit")}, {Time = 0 / 30, Callback = snd("shotattach_lift")}}, 62 / 30), "Underbarrel_Idle")
    }
}

SWEP.GhostsUnderbarrelFireTime = {gl = FRAMES["gl_fire"] / 30}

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
    attachSwitchAnims(SWEP.GhostsAnimationSets and SWEP.GhostsAnimationSets.gl, "gl_")
    attachSwitchAnims(SWEP.GhostsAnimationSets and SWEP.GhostsAnimationSets.shotgun, "shotgun_")
end
