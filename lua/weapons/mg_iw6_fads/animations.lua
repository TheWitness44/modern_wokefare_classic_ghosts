AddCSLuaFile()

local FRAMES = {ads_acog_down = 12, ads_acog_up = 11, ads_eotech_down = 12, ads_eotech_up = 11, ads_fire_shotty = 10, ads_reflex_down = 12, ads_reflex_up = 11, fire = 5, fire_ads = 10, fire_gl = 5, fire_shotty = 5, gl_fire = 6, gl_fire_ads = 10, gl_fromgrenade = 17, gl_grenade_idle = 1, gl_idle = 1, gl_pullout = 30, gl_pullout_first = 49, gl_putaway = 20, gl_putaway_quick = 9, gl_reload = 74, gl_sprint_in = 6, gl_sprint_loop = 16, gl_sprint_out = 9, gl_togrenade = 14, idle = 1, pullout = 30, pullout_first = 49, putaway = 20, putaway_quick = 9, recoil = 63, reload = 96, reload_empty = 116, reload_empty_gl = 116, reload_empty_shotty = 116, reload_gl = 96, reload_shotty = 96, settle = 23, settle_gl = 22, settle_shotty = 23, shotty_ads_fire = 28, shotty_ads_fire_last = 8, shotty_fire = 28, shotty_fire_last = 8, shotty_idle = 1, shotty_pullout = 30, shotty_pullout_first = 53, shotty_putaway = 20, shotty_putaway_quick = 9, shotty_reload = 112, shotty_sprint_in = 6, shotty_sprint_loop = 16, shotty_sprint_out = 9, sprint_in = 6, sprint_loop = 16, sprint_out = 9}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_fads." .. name)) end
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
    Equip = clip("pullout_first", 1.66, {{Time = 25 / 30, Callback = snd("reload_end")}, {Time = 13 / 30, Callback = snd("target_finder_up")}}),
    Draw = clip("pullout", 1.03, {{Time = 14 / 30, Callback = snd("reload_end")}}),
    Draw_Quick = clip("pullout", 0.75, {{Time = 14 / 30, Callback = snd("reload_end")}}),
    Holster = clip("putaway", 0.7, nil),
    Holster_Quick = clip("putaway_quick", 0.3, nil),
    Fire = fire("fire", "Fire_Settle"),
    Fire_Ads = fire("fire_ads"),
    Fire_Settle = clip("settle"),
    Reload = reload("reload", 3.23, {{Time = 69 / 30, Callback = snd("clipin")}, {Time = 22 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 83 / 30, Callback = snd("reload_end")}}, 69 / 30),
    Reload_Empty = reload("reload_empty", 3.9, {{Time = 82 / 30, Callback = snd("chamber")}, {Time = 68 / 30, Callback = snd("clipin")}, {Time = 21 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 98 / 30, Callback = snd("reload_end")}}, 68 / 30),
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
    gl = {
        Idle = still("gl_idle", 1),
        Inspect = still("gl_idle", 1),
        Equip = clip("gl_pullout_first", 1.66, {{Time = 25 / 30, Callback = snd("reload_end")}, {Time = 13 / 30, Callback = snd("target_finder_up")}}),
        Draw = clip("gl_pullout", 1.03, {{Time = 15 / 30, Callback = snd("reload_end")}}),
        Draw_Quick = clip("gl_pullout", 0.75, {{Time = 15 / 30, Callback = snd("reload_end")}}),
        Holster = clip("gl_putaway", 0.7, nil),
        Holster_Quick = clip("gl_putaway_quick", 0.3, nil),
        Fire = fire("fire_gl", "Fire_Settle"),
        Fire_Ads = fire("gl_fire_ads"),
        Fire_Settle = clip("settle_gl"),
        Reload = reload("reload_gl", 3.23, {{Time = 69 / 30, Callback = snd("clipin")}, {Time = 22 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 82 / 30, Callback = snd("reload_end")}}, 69 / 30),
        Reload_Empty = reload("reload_empty_gl", 3.9, {{Time = 82 / 30, Callback = snd("chamber")}, {Time = 69 / 30, Callback = snd("clipin")}, {Time = 21 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 96 / 30, Callback = snd("reload_end")}}, 69 / 30),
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
        Equip = clip("shotty_pullout_first", 1.66, {{Time = 25 / 30, Callback = snd("reload_end")}, {Time = 13 / 30, Callback = snd("target_finder_up")}}),
        Draw = clip("shotty_pullout", 1.03, {{Time = 16 / 30, Callback = snd("reload_end")}}),
        Draw_Quick = clip("shotty_pullout", 0.75, {{Time = 16 / 30, Callback = snd("reload_end")}}),
        Holster = clip("shotty_putaway", 0.7, nil),
        Holster_Quick = clip("shotty_putaway_quick", 0.3, nil),
        Fire = fire("fire_shotty", "Fire_Settle"),
        Fire_Ads = fire("ads_fire_shotty"),
        Fire_Settle = clip("settle_shotty"),
        Fire_Last = fire("shotty_fire_last"),
        Fire_Last_Ads = fire("shotty_ads_fire_last"),
        Reload = reload("reload_shotty", 3.23, {{Time = 69 / 30, Callback = snd("clipin")}, {Time = 22 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 81 / 30, Callback = snd("reload_end")}}, 69 / 30),
        Reload_Empty = reload("reload_empty_shotty", 3.9, {{Time = 82 / 30, Callback = snd("chamber")}, {Time = 68 / 30, Callback = snd("clipin")}, {Time = 21 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 97 / 30, Callback = snd("reload_end")}}, 68 / 30),
        Sprint_In = clip("shotty_sprint_in"),
        Sprint_Loop = clip("shotty_sprint_loop"),
        Sprint_Out = clip("shotty_sprint_out"),
        Underbarrel_Idle = still("shotty_idle", 1),
        Underbarrel_Fire = thenPlay(clip("shotty_fire"), "Underbarrel_Idle"),
        Underbarrel_Fire_Last = thenPlay(clip("shotty_fire_last"), "Underbarrel_Idle"),
        Underbarrel_Reload = thenPlay(reload("shotty_reload", nil, {{Time = 60 / 30, Callback = snd("shotattach_clipin")}, {Time = 26 / 30, Callback = snd("shotattach_clipout")}, {Time = 92 / 30, Callback = snd("shotattach_end")}, {Time = 73 / 30, Callback = snd("shotattach_hit")}, {Time = 0 / 30, Callback = snd("shotattach_lift")}}, 60 / 30), "Underbarrel_Idle")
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
