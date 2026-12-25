AddCSLuaFile()

local FRAMES = {acog_ads_down_sniper = 12, acog_ads_up_sniper = 11, ads_down_acog = 10, ads_down_ar = 10, ads_down_eotech = 10, ads_down_reflex = 10, ads_down_sniper = 12, ads_fire_ar = 10, ads_fire_ar_grip = 10, ads_fire_gl = 10, ads_fire_shotty = 10, ads_fire_sniper = 20, ads_fire_sniper_acog = 20, ads_up_acog = 10, ads_up_ar = 10, ads_up_eotech = 10, ads_up_reflex = 10, ads_up_sniper = 11, fire_ar = 5, fire_ar_grip = 5, fire_gl = 5, fire_shotty = 5, fire_sniper = 20, gl_fire = 13, gl_fromgrenade = 17, gl_grenade_idle = 1, gl_idle = 1, gl_pullout_fast = 16, gl_pullout_first = 44, gl_putaway_fast = 7, gl_reload = 68, gl_sprint_in = 6, gl_sprint_loop = 16, gl_sprint_out = 9, gl_togrenade = 14, idle = 1, idle_grip = 1, pullout_ar = 43, pullout_ar_grip_new = 37, pullout_ar_new = 37, pullout_fast = 16, pullout_fast_grip = 16, pullout_fast_shotty = 16, pullout_first_ar = 44, pullout_first_ar_grip = 44, pullout_first_shotty = 44, pullout_gl_new = 37, pullout_shotty_new = 37, putaway_ar = 29, putaway_ar_grip_new = 17, putaway_ar_new = 17, putaway_fast = 7, putaway_fast_grip = 7, putaway_fast_shotty = 7, putaway_gl_new = 17, putaway_shotty_new = 17, recoil_ar = 50, reload_ar = 77, reload_ar_grip = 77, reload_empty_ar = 93, reload_empty_ar_grip = 93, reload_empty_fast_ar = 53, reload_empty_fast_ar_grip = 53, reload_empty_fast_gl = 53, reload_empty_fast_shotty = 53, reload_empty_fast_sniper = 53, reload_empty_gl = 93, reload_empty_shotty = 93, reload_empty_sniper = 96, reload_fast_ar = 41, reload_fast_ar_grip = 41, reload_fast_gl = 41, reload_fast_shotty = 41, reload_fast_sniper = 41, reload_gl = 77, reload_shotty = 77, reload_sniper = 79, settle_ar = 22, settle_ar_grip = 22, settle_gl = 22, settle_shotty = 22, shotty_ads_fire = 28, shotty_fire = 28, shotty_idle = 1, shotty_last_fire = 8, shotty_reload = 112, sprint_in = 6, sprint_in_grip = 6, sprint_in_shotty = 6, sprint_loop = 16, sprint_loop_grip = 16, sprint_loop_shotty = 16, sprint_out = 9, sprint_out_grip = 9, sprint_out_shotty = 9, thermal_ads_down_sniper = 12, thermal_ads_fire_ar = 10, thermal_ads_fire_ar_grip = 10, thermal_ads_fire_shotty = 10, thermal_ads_up_sniper = 11, thermal_gl_ads_fire = 10}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_maverick." .. name)) end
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
    Equip = clip("pullout_first_ar", 1.5, {{Time = 16 / 30, Callback = snd("rm22_chamber")}, {Time = 29 / 30, Callback = snd("rm22_end")}}),
    Draw = clip("pullout_ar", 1.267, {{Time = 27 / 30, Callback = snd("rm22_end")}}),
    Draw_Quick = clip("pullout_fast", 0.567, nil),
    Holster = clip("putaway_ar", 0.6, {{Time = 0 / 30, Callback = snd("rm22_lift")}}),
    Holster_Quick = clip("putaway_fast", 0.25, nil),
    Fire = fire("fire_ar", "Fire_Settle"),
    Fire_Ads = fire("ads_fire_ar"),
    Fire_Settle = clip("settle_ar"),
    Reload = reload("reload_ar", 2.6, {{Time = 21 / 30, Callback = snd("rm22_clap")}, {Time = 44 / 30, Callback = snd("rm22_clap")}, {Time = 48 / 30, Callback = snd("rm22_clipin")}, {Time = 26 / 30, Callback = snd("rm22_clipout")}, {Time = 62 / 30, Callback = snd("rm22_end")}, {Time = 0 / 30, Callback = snd("rm22_lift")}}, 48 / 30),
    Reload_Empty = reload("reload_empty_ar", 3.133, {{Time = 64 / 30, Callback = snd("rm22_chamber")}, {Time = 21 / 30, Callback = snd("rm22_clap")}, {Time = 44 / 30, Callback = snd("rm22_clap")}, {Time = 48 / 30, Callback = snd("rm22_clipin")}, {Time = 26 / 30, Callback = snd("rm22_clipout")}, {Time = 77 / 30, Callback = snd("rm22_end")}, {Time = 0 / 30, Callback = snd("rm22_lift")}}, 48 / 30),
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
    grip = {
        Idle = still("idle_grip", 1),
        Inspect = still("idle_grip", 1),
        Equip = clip("pullout_first_ar_grip", 1.5, {{Time = 16 / 30, Callback = snd("rm22_chamber")}, {Time = 29 / 30, Callback = snd("rm22_end")}}),
        Draw = clip("pullout_first_ar_grip", 1.267, {{Time = 16 / 30, Callback = snd("rm22_chamber")}, {Time = 29 / 30, Callback = snd("rm22_end")}}),
        Draw_Quick = clip("pullout_fast", 0.567, nil),
        Holster = clip("putaway_ar_grip_new", 0.6, nil),
        Holster_Quick = clip("putaway_fast", 0.25, nil),
        Fire = fire("fire_ar_grip", "Fire_Settle"),
        Fire_Ads = fire("ads_fire_ar_grip"),
        Fire_Settle = clip("settle_ar_grip"),
        Reload = reload("reload_ar_grip", 2.6, {{Time = 21 / 30, Callback = snd("rm22_clap")}, {Time = 44 / 30, Callback = snd("rm22_clap")}, {Time = 48 / 30, Callback = snd("rm22_clipin")}, {Time = 26 / 30, Callback = snd("rm22_clipout")}, {Time = 62 / 30, Callback = snd("rm22_end")}, {Time = 0 / 30, Callback = snd("rm22_lift")}}, 48 / 30),
        Reload_Empty = reload("reload_empty_ar_grip", 3.133, {{Time = 64 / 30, Callback = snd("rm22_chamber")}, {Time = 21 / 30, Callback = snd("rm22_clap")}, {Time = 44 / 30, Callback = snd("rm22_clap")}, {Time = 48 / 30, Callback = snd("rm22_clipin")}, {Time = 26 / 30, Callback = snd("rm22_clipout")}, {Time = 77 / 30, Callback = snd("rm22_end")}, {Time = 0 / 30, Callback = snd("rm22_lift")}}, 48 / 30),
        Sprint_In = clip("sprint_in"),
        Sprint_Loop = clip("sprint_loop"),
        Sprint_Out = clip("sprint_out")
    },
    gl = {
        Idle = still("gl_idle", 1),
        Inspect = still("gl_idle", 1),
        Equip = clip("gl_pullout_first", 1.5, {{Time = 16 / 30, Callback = snd("rm22_chamber")}, {Time = 29 / 30, Callback = snd("rm22_end")}}),
        Draw = clip("gl_pullout_first", 1.267, {{Time = 16 / 30, Callback = snd("rm22_chamber")}, {Time = 29 / 30, Callback = snd("rm22_end")}}),
        Draw_Quick = clip("gl_pullout_fast", 0.567, nil),
        Holster = clip("gl_putaway_fast", 0.6, nil),
        Holster_Quick = clip("gl_putaway_fast", 0.25, nil),
        Fire = fire("fire_gl", "Fire_Settle"),
        Fire_Ads = fire("ads_fire_gl"),
        Fire_Settle = clip("settle_gl"),
        Reload = reload("reload_gl", 2.6, {{Time = 21 / 30, Callback = snd("rm22_clap")}, {Time = 43 / 30, Callback = snd("rm22_clap")}, {Time = 48 / 30, Callback = snd("rm22_clipin")}, {Time = 26 / 30, Callback = snd("rm22_clipout")}, {Time = 62 / 30, Callback = snd("rm22_end")}, {Time = 0 / 30, Callback = snd("rm22_lift")}}, 48 / 30),
        Reload_Empty = reload("reload_empty_gl", 3.133, {{Time = 64 / 30, Callback = snd("rm22_chamber")}, {Time = 21 / 30, Callback = snd("rm22_clap")}, {Time = 43 / 30, Callback = snd("rm22_clap")}, {Time = 48 / 30, Callback = snd("rm22_clipin")}, {Time = 26 / 30, Callback = snd("rm22_clipout")}, {Time = 77 / 30, Callback = snd("rm22_end")}, {Time = 0 / 30, Callback = snd("rm22_lift")}}, 48 / 30),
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
        Equip = clip("pullout_first_shotty", 1.5, {{Time = 16 / 30, Callback = snd("rm22_chamber")}, {Time = 29 / 30, Callback = snd("rm22_end")}}),
        Draw = clip("pullout_first_shotty", 1.267, {{Time = 16 / 30, Callback = snd("rm22_chamber")}, {Time = 29 / 30, Callback = snd("rm22_end")}}),
        Draw_Quick = clip("pullout_fast_shotty", 0.567, nil),
        Holster = clip("putaway_fast_shotty", 0.6, nil),
        Holster_Quick = clip("putaway_fast_shotty", 0.25, nil),
        Fire = fire("fire_shotty", "Fire_Settle"),
        Fire_Ads = fire("ads_fire_shotty"),
        Fire_Settle = clip("settle_shotty"),
        Fire_Last = fire("shotty_last_fire"),
        Reload = reload("reload_shotty", 2.6, {{Time = 21 / 30, Callback = snd("rm22_clap")}, {Time = 44 / 30, Callback = snd("rm22_clap")}, {Time = 48 / 30, Callback = snd("rm22_clipin")}, {Time = 26 / 30, Callback = snd("rm22_clipout")}, {Time = 62 / 30, Callback = snd("rm22_end")}, {Time = 0 / 30, Callback = snd("rm22_lift")}}, 48 / 30),
        Reload_Empty = reload("reload_empty_shotty", 3.133, {{Time = 64 / 30, Callback = snd("rm22_chamber")}, {Time = 21 / 30, Callback = snd("rm22_clap")}, {Time = 44 / 30, Callback = snd("rm22_clap")}, {Time = 48 / 30, Callback = snd("rm22_clipin")}, {Time = 26 / 30, Callback = snd("rm22_clipout")}, {Time = 77 / 30, Callback = snd("rm22_end")}, {Time = 0 / 30, Callback = snd("rm22_lift")}}, 48 / 30),
        Sprint_In = clip("sprint_in_shotty"),
        Sprint_Loop = clip("sprint_loop_shotty"),
        Sprint_Out = clip("sprint_out_shotty"),
        Underbarrel_Idle = still("shotty_idle", 1),
        Underbarrel_Fire = thenPlay(clip("shotty_fire"), "Underbarrel_Idle"),
        Underbarrel_Fire_Last = thenPlay(clip("shotty_last_fire"), "Underbarrel_Idle"),
        Underbarrel_Reload = thenPlay(reload("shotty_reload", nil, {{Time = 60 / 30, Callback = snd("shotattach_clipin")}, {Time = 26 / 30, Callback = snd("shotattach_clipout")}, {Time = 92 / 30, Callback = snd("shotattach_end")}, {Time = 73 / 30, Callback = snd("shotattach_hit")}, {Time = 0 / 30, Callback = snd("shotattach_lift")}}, 60 / 30), "Underbarrel_Idle")
    },
    thermal = {
        Fire_Ads = fire("thermal_ads_fire_ar")
    },
    ["thermal+grip"] = {
        Fire_Ads = fire("thermal_ads_fire_ar_grip")
    },
    ["thermal+gl"] = {
        Fire_Ads = fire("thermal_gl_ads_fire")
    },
    ["thermal+shotgun"] = {
        Fire_Ads = fire("thermal_ads_fire_shotty")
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
    attachSwitchAnims(SWEP.GhostsAnimationSets and SWEP.GhostsAnimationSets.grip, "grip_")
    attachSwitchAnims(SWEP.GhostsAnimationSets and SWEP.GhostsAnimationSets.gl, "gl_")
    attachSwitchAnims(SWEP.GhostsAnimationSets and SWEP.GhostsAnimationSets.shotgun, "shotgun_")
end
