AddCSLuaFile()

local FRAMES = {ads_down_acog = 10, ads_down_eotech = 10, ads_down_reflex = 10, ads_fire = 20, ads_fire_gl = 20, ads_fire_shotty = 20, ads_thermal_fire = 10, ads_up_acog = 10, ads_up_eotech = 10, ads_up_reflex = 10, fire = 3, fire_gl = 3, fire_shotty = 3, gl_fire = 13, gl_fromgrenade = 17, gl_grenade_idle = 1, gl_idle = 1, gl_pullout = 56, gl_pullout_first = 70, gl_pullout_quick = 25, gl_putaway = 29, gl_putaway_quick = 10, gl_reload = 74, gl_sprint_in = 6, gl_sprint_loop = 16, gl_sprint_out = 19, gl_togrenade = 14, grip_ads_fire = 20, grip_fire = 3, grip_idle = 1, grip_pullout = 56, grip_pullout_first = 70, grip_pullout_quick = 25, grip_putaway = 29, grip_putaway_quick = 10, grip_reload = 206, grip_reload_empty = 240, grip_settle = 27, grip_sprint_in = 6, grip_sprint_loop = 16, grip_sprint_out = 21, idle = 1, pullout = 56, pullout_first_scope = 70, pullout_quick = 25, pullout_scope = 56, putaway = 29, putaway_quick = 10, putaway_scope = 29, recoil = 300, reload = 206, reload_empty = 240, reload_empty_gl = 240, reload_empty_shotty = 240, reload_gl = 206, reload_shotty = 206, settle = 27, settle_gl = 27, settle_shotty = 27, shotty_ads_fire = 28, shotty_ads_fire_last = 8, shotty_fire = 28, shotty_fire_last = 8, shotty_idle = 1, shotty_pullout = 56, shotty_pullout_fast = 25, shotty_pullout_first = 70, shotty_putaway = 29, shotty_putaway_fast = 10, shotty_reload = 122, shotty_sprint_in = 6, shotty_sprint_loop = 16, shotty_sprint_out = 21, sprint_in = 6, sprint_loop = 16, sprint_out = 21, thermal_gl_ads_fire = 20, thermal_grip_ads_fire = 20, thermal_shotgun_ads_fire = 28}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_ameli." .. name)) end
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
    Equip = clip("pullout", 2.367, nil),
    Draw = clip("pullout", 1.9, nil),
    Draw_Quick = clip("pullout_quick", 0.8, nil),
    Holster = clip("putaway", 0.6, nil),
    Holster_Quick = clip("putaway_quick", 0.3, nil),
    Fire = fire("fire", "Fire_Settle"),
    Fire_Ads = fire("ads_fire"),
    Fire_Settle = clip("settle"),
    Reload = reload("reload", 7, {{Time = 146 / 30, Callback = snd("chamber_close")}, {Time = 15 / 30, Callback = snd("chamber_open")}, {Time = 97 / 30, Callback = snd("clipin")}, {Time = 46 / 30, Callback = snd("clipout")}, {Time = 159 / 30, Callback = snd("hit")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 180 / 30, Callback = snd("reload_end")}}, 97 / 30),
    Reload_Empty = reload("reload_empty", 8.033, {{Time = 146 / 30, Callback = snd("chamber_close")}, {Time = 15 / 30, Callback = snd("chamber_open")}, {Time = 184 / 30, Callback = snd("chamber")}, {Time = 97 / 30, Callback = snd("clipin")}, {Time = 46 / 30, Callback = snd("clipout")}, {Time = 159 / 30, Callback = snd("hit")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 205 / 30, Callback = snd("reload_end")}}, 97 / 30),
    Sprint_In = clip("sprint_in"),
    Sprint_Loop = clip("sprint_loop"),
    Sprint_Out = clip("sprint_out"),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.35),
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
        Equip = clip("grip_pullout_first", 2.367, {{Time = 15 / 30, Callback = snd("chamber")}}),
        Draw = clip("grip_pullout", 1.9, nil),
        Draw_Quick = clip("grip_pullout_quick", 0.8, nil),
        Holster = clip("grip_putaway", 0.6, nil),
        Holster_Quick = clip("grip_putaway_quick", 0.3, nil),
        Fire = fire("grip_fire", "Fire_Settle"),
        Fire_Ads = fire("grip_ads_fire"),
        Fire_Settle = clip("grip_settle"),
        Reload = reload("grip_reload", 7, {{Time = 146 / 30, Callback = snd("chamber_close")}, {Time = 15 / 30, Callback = snd("chamber_open")}, {Time = 97 / 30, Callback = snd("clipin")}, {Time = 46 / 30, Callback = snd("clipout")}, {Time = 159 / 30, Callback = snd("hit")}}, 97 / 30),
        Reload_Empty = reload("grip_reload_empty", 8.033, {{Time = 146 / 30, Callback = snd("chamber_close")}, {Time = 15 / 30, Callback = snd("chamber_open")}, {Time = 184 / 30, Callback = snd("chamber")}, {Time = 97 / 30, Callback = snd("clipin")}, {Time = 46 / 30, Callback = snd("clipout")}, {Time = 159 / 30, Callback = snd("hit")}}, 97 / 30),
        Sprint_In = clip("grip_sprint_in"),
        Sprint_Loop = clip("grip_sprint_loop"),
        Sprint_Out = clip("grip_sprint_out")
    },
    gl = {
        Idle = still("gl_idle", 1),
        Inspect = still("gl_idle", 1),
        Equip = clip("gl_pullout_first", 2.367, {{Time = 15 / 30, Callback = snd("chamber")}}),
        Draw = clip("gl_pullout", 1.9, nil),
        Draw_Quick = clip("gl_pullout_quick", 0.8, nil),
        Holster = clip("gl_putaway", 0.6, nil),
        Holster_Quick = clip("gl_putaway_quick", 0.3, nil),
        Fire = fire("fire_gl", "Fire_Settle"),
        Fire_Ads = fire("ads_fire_gl"),
        Fire_Settle = clip("settle_gl"),
        Reload = reload("reload_gl", 7, {{Time = 146 / 30, Callback = snd("chamber_close")}, {Time = 15 / 30, Callback = snd("chamber_open")}, {Time = 97 / 30, Callback = snd("clipin")}, {Time = 46 / 30, Callback = snd("clipout")}, {Time = 159 / 30, Callback = snd("hit")}}, 97 / 30),
        Reload_Empty = reload("reload_empty_gl", 8.033, {{Time = 146 / 30, Callback = snd("chamber_close")}, {Time = 15 / 30, Callback = snd("chamber_open")}, {Time = 184 / 30, Callback = snd("chamber")}, {Time = 97 / 30, Callback = snd("clipin")}, {Time = 46 / 30, Callback = snd("clipout")}, {Time = 159 / 30, Callback = snd("hit")}}, 97 / 30),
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
        Equip = clip("shotty_pullout_first", 2.367, {{Time = 15 / 30, Callback = snd("chamber")}}),
        Draw = clip("shotty_pullout", 1.9, nil),
        Draw_Quick = clip("shotty_pullout_fast", 0.8, nil),
        Holster = clip("shotty_putaway", 0.6, nil),
        Holster_Quick = clip("shotty_putaway_fast", 0.3, nil),
        Fire = fire("fire_shotty", "Fire_Settle"),
        Fire_Ads = fire("ads_fire_shotty"),
        Fire_Settle = clip("settle_shotty"),
        Fire_Last = fire("shotty_fire_last"),
        Fire_Last_Ads = fire("shotty_ads_fire_last"),
        Reload = reload("reload_shotty", 7, {{Time = 146 / 30, Callback = snd("chamber_close")}, {Time = 15 / 30, Callback = snd("chamber_open")}, {Time = 97 / 30, Callback = snd("clipin")}, {Time = 46 / 30, Callback = snd("clipout")}, {Time = 159 / 30, Callback = snd("hit")}}, 97 / 30),
        Reload_Empty = reload("reload_empty_shotty", 8.033, {{Time = 146 / 30, Callback = snd("chamber_close")}, {Time = 15 / 30, Callback = snd("chamber_open")}, {Time = 184 / 30, Callback = snd("chamber")}, {Time = 97 / 30, Callback = snd("clipin")}, {Time = 46 / 30, Callback = snd("clipout")}, {Time = 159 / 30, Callback = snd("hit")}}, 97 / 30),
        Sprint_In = clip("shotty_sprint_in"),
        Sprint_Loop = clip("shotty_sprint_loop"),
        Sprint_Out = clip("shotty_sprint_out"),
        Underbarrel_Idle = still("shotty_idle", 1),
        Underbarrel_Fire = thenPlay(clip("shotty_fire"), "Underbarrel_Idle"),
        Underbarrel_Fire_Last = thenPlay(clip("shotty_fire_last"), "Underbarrel_Idle"),
        Underbarrel_Reload = thenPlay(reload("shotty_reload", nil, {{Time = 62 / 30, Callback = snd("shotattach_clipin")}, {Time = 29 / 30, Callback = snd("shotattach_clipout")}, {Time = 96 / 30, Callback = snd("shotattach_end")}, {Time = 76 / 30, Callback = snd("shotattach_hit")}, {Time = 0 / 30, Callback = snd("shotattach_lift")}}, 62 / 30), "Underbarrel_Idle")
    },
    thermal = {
        Fire_Ads = fire("ads_thermal_fire")
    },
    ["thermal+grip"] = {
        Fire_Ads = fire("thermal_grip_ads_fire")
    },
    ["thermal+gl"] = {
        Fire_Ads = fire("thermal_gl_ads_fire")
    },
    ["thermal+shotgun"] = {
        Fire_Ads = fire("thermal_shotgun_ads_fire")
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
