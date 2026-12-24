AddCSLuaFile()

local FRAMES = {ads_down_acog = 10, ads_down_reflex = 10, ads_fire = 15, ads_fire_gl = 15, ads_fire_shotty = 28, ads_last_fire_shotty = 8, ads_up_acog = 10, ads_up_eotech = 10, ads_up_reflex = 10, fire = 5, fire_gl = 5, fire_last = 5, fire_last_gl = 5, fire_last_shotty = 5, fire_shotty = 5, gl_fire = 6, gl_fromgrenade = 17, gl_grenade_idle = 1, gl_idle = 1, gl_pullout = 39, gl_pullout_fast = 24, gl_pullout_first = 46, gl_putaway = 17, gl_putaway_fast = 6, gl_reload = 68, gl_sprint_in = 6, gl_sprint_loop = 16, gl_sprint_out = 9, gl_togrenade = 14, grip_ads_fire = 15, grip_fire = 5, grip_fire_last = 5, grip_idle = 1, grip_pullout = 39, grip_pullout_fast = 24, grip_pullout_first = 46, grip_putaway = 17, grip_putaway_fast = 6, grip_reload = 85, grip_reload_empty = 96, grip_settle = 22, grip_sprint_in = 6, grip_sprint_loop = 16, grip_sprint_out = 9, idle = 1, pullout = 39, pullout_fast = 24, pullout_first = 46, putaway = 17, putaway_fast = 6, recoil = 49, reload = 85, reload_empty = 96, reload_empty_gl = 96, reload_empty_shotty = 96, reload_gl = 85, reload_shotty = 85, settle = 22, settle_gl = 22, settle_shotty = 22, shotty_ads_fire = 15, shotty_fire = 28, shotty_idle = 1, shotty_last_fire = 8, shotty_pullout = 39, shotty_pullout_fast = 24, shotty_pullout_first = 46, shotty_putaway = 17, shotty_putaway_fast = 6, shotty_reload = 112, shotty_sprint_in = 6, shotty_sprint_loop = 16, shotty_sprint_out = 9, sprint_in = 6, sprint_loop = 16, sprint_out = 9, thermal_ads_fire = 15, thermal_gl_ads_fire = 15, thermal_grip_ads_fire = 15, thermal_shotty_ads_fire = 15}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_arx160." .. name)) end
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
    Equip = clip("pullout_first", 1.567, {{Time = 6 / 30, Callback = snd("stock")}}),
    Draw = clip("pullout", 1.333, {{Time = 14 / 30, Callback = snd("reload_end")}}),
    Draw_Quick = clip("pullout_fast", 0.833, nil),
    Holster = clip("putaway", 0.6, nil),
    Holster_Quick = clip("putaway_fast", 0.23, nil),
    Fire = fire("fire", "Fire_Settle"),
    Fire_Ads = fire("ads_fire"),
    Fire_Settle = clip("settle"),
    Fire_Last = fire("fire_last", "Fire_Settle"),
    Reload = reload("reload", 2.867, {{Time = 50 / 30, Callback = snd("clipin")}, {Time = 12 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 64 / 30, Callback = snd("reload_end")}}, 50 / 30),
    Reload_Empty = reload("reload_empty", 3.23, {{Time = 64 / 30, Callback = snd("chamber")}, {Time = 50 / 30, Callback = snd("clipin")}, {Time = 12 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 75 / 30, Callback = snd("reload_end")}}, 50 / 30),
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
        Idle = still("grip_idle", 1),
        Inspect = still("grip_idle", 1),
        Equip = clip("grip_pullout_first", 1.567, {{Time = 6 / 30, Callback = snd("stock")}}),
        Draw = clip("grip_pullout", 1.333, {{Time = 14 / 30, Callback = snd("reload_end")}}),
        Draw_Quick = clip("grip_pullout_fast", 0.833, nil),
        Holster = clip("grip_putaway", 0.6, nil),
        Holster_Quick = clip("grip_putaway_fast", 0.23, nil),
        Fire = fire("grip_fire", "Fire_Settle"),
        Fire_Ads = fire("grip_ads_fire"),
        Fire_Settle = clip("grip_settle"),
        Fire_Last = fire("grip_fire_last", "Fire_Settle"),
        Reload = reload("grip_reload", 2.867, {{Time = 50 / 30, Callback = snd("clipin")}, {Time = 12 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 65 / 30, Callback = snd("reload_end")}}, 50 / 30),
        Reload_Empty = reload("grip_reload_empty", 3.23, {{Time = 64 / 30, Callback = snd("chamber")}, {Time = 50 / 30, Callback = snd("clipin")}, {Time = 12 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 75 / 30, Callback = snd("reload_end")}}, 50 / 30),
        Sprint_In = clip("grip_sprint_in"),
        Sprint_Loop = clip("grip_sprint_loop"),
        Sprint_Out = clip("grip_sprint_out")
    },
    gl = {
        Idle = still("gl_idle", 1),
        Inspect = still("gl_idle", 1),
        Equip = clip("gl_pullout_first", 1.567, {{Time = 6 / 30, Callback = snd("stock")}}),
        Draw = clip("gl_pullout", 1.333, {{Time = 14 / 30, Callback = snd("reload_end")}}),
        Draw_Quick = clip("gl_pullout_fast", 0.833, nil),
        Holster = clip("gl_putaway", 0.6, nil),
        Holster_Quick = clip("gl_putaway_fast", 0.23, nil),
        Fire = fire("fire_gl", "Fire_Settle"),
        Fire_Ads = fire("ads_fire_gl"),
        Fire_Settle = clip("settle_gl"),
        Fire_Last = fire("fire_last_gl", "Fire_Settle"),
        Reload = reload("reload_gl", 2.867, {{Time = 50 / 30, Callback = snd("clipin")}, {Time = 12 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 64 / 30, Callback = snd("reload_end")}}, 50 / 30),
        Reload_Empty = reload("reload_empty_gl", 3.23, {{Time = 64 / 30, Callback = snd("chamber")}, {Time = 50 / 30, Callback = snd("clipin")}, {Time = 12 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 75 / 30, Callback = snd("reload_end")}}, 50 / 30),
        Sprint_In = clip("gl_sprint_in"),
        Sprint_Loop = clip("gl_sprint_loop"),
        Sprint_Out = clip("gl_sprint_out"),
        Underbarrel_On = thenPlay(clip("gl_togrenade", nil, {{Time = 1 / 30, Callback = snd("under_switch_grenade")}}), "Underbarrel_Idle"),
        Underbarrel_Off = thenPlay(clip("gl_fromgrenade", nil, {{Time = 0 / 30, Callback = snd("under_switch_grenade_back")}}), "Idle"),
        Underbarrel_Idle = still("gl_grenade_idle", 1),
        Underbarrel_Fire = thenPlay(clip("gl_fire"), "Underbarrel_Idle"),
        Underbarrel_Reload = thenPlay(reload("gl_reload", nil, {{Time = 44 / 30, Callback = attSnd("gl_end")}, {Time = 0 / 30, Callback = attSnd("gl_lift")}, {Time = 34 / 30, Callback = attSnd("gl_roundin")}}, 34 / 30), "Underbarrel_Idle")
    },
    shotgun = {
        Idle = still("shotty_idle", 1),
        Inspect = still("shotty_idle", 1),
        Equip = clip("shotty_pullout_first", 1.567, {{Time = 6 / 30, Callback = snd("stock")}}),
        Draw = clip("shotty_pullout", 1.333, {{Time = 14 / 30, Callback = snd("reload_end")}}),
        Draw_Quick = clip("shotty_pullout_fast", 0.833, nil),
        Holster = clip("shotty_putaway", 0.6, nil),
        Holster_Quick = clip("shotty_putaway_fast", 0.23, nil),
        Fire = fire("fire_shotty", "Fire_Settle"),
        Fire_Ads = fire("ads_fire_shotty"),
        Fire_Settle = clip("settle_shotty"),
        Fire_Last = fire("fire_last_shotty", "Fire_Settle"),
        Fire_Last_Ads = fire("ads_last_fire_shotty"),
        Reload = reload("reload_shotty", 2.867, {{Time = 50 / 30, Callback = snd("clipin")}, {Time = 12 / 30, Callback = snd("clipout")}}, 50 / 30),
        Reload_Empty = reload("reload_empty_shotty", 3.23, {{Time = 64 / 30, Callback = snd("chamber")}, {Time = 50 / 30, Callback = snd("clipin")}, {Time = 12 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 75 / 30, Callback = snd("reload_end")}}, 50 / 30),
        Sprint_In = clip("shotty_sprint_in"),
        Sprint_Loop = clip("shotty_sprint_loop"),
        Sprint_Out = clip("shotty_sprint_out"),
        Underbarrel_Idle = still("shotty_idle", 1),
        Underbarrel_Fire = thenPlay(clip("shotty_fire"), "Underbarrel_Idle"),
        Underbarrel_Fire_Last = thenPlay(clip("shotty_last_fire"), "Underbarrel_Idle"),
        Underbarrel_Reload = thenPlay(reload("shotty_reload", nil, {{Time = 59 / 30, Callback = snd("shotattach_clipin")}, {Time = 28 / 30, Callback = snd("shotattach_clipout")}, {Time = 92 / 30, Callback = snd("shotattach_end")}, {Time = 73 / 30, Callback = snd("shotattach_hit")}, {Time = 0 / 30, Callback = snd("shotattach_lift")}}, 59 / 30), "Underbarrel_Idle")
    },
    thermal = {
        Fire_Ads = fire("thermal_ads_fire")
    },
    ["thermal+grip"] = {
        Fire_Ads = fire("thermal_grip_ads_fire")
    },
    ["thermal+gl"] = {
        Fire_Ads = fire("thermal_gl_ads_fire")
    },
    ["thermal+shotgun"] = {
        Fire_Ads = fire("thermal_shotty_ads_fire")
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
