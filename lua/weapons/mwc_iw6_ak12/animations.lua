AddCSLuaFile()

local FRAMES = {fire_ads = 10, fire_recoil = 5, gl_fire = 5, gl_fire_ads = 5, gl_fire_recoil = 5, gl_fire_settle = 22, gl_fromgrenade = 17, gl_grenade_fire = 13, gl_grenade_idle = 1, gl_grenade_reload = 68, gl_idle = 1, gl_pullout = 30, gl_putaway = 25, gl_reload = 97, gl_reload_empty = 107, gl_sprint_in = 9, gl_sprint_loop = 14, gl_sprint_out = 9, gl_togrenade = 14, grip_fire_ads = 10, grip_fire_recoil = 6, grip_fire_settle = 22, grip_idle = 1, grip_pullout = 30, grip_putaway = 25, grip_reload = 97, grip_reload_empty = 107, grip_sprint_in = 9, grip_sprint_loop = 14, grip_sprint_out = 9, idle = 1, pullout = 30, putaway = 25, recoil = 63, reload = 97, reload_empty = 107, settle = 22, shotgun_fire_ads_shotgun = 28, shotgun_fire_last_ads_shotgun = 8, shotgun_fire_last_shotgun = 8, shotgun_fire_recoil = 5, shotgun_fire_recoil_ads = 10, shotgun_fire_settle = 20, shotgun_fire_shotgun = 28, shotgun_idle = 1, shotgun_pullout = 30, shotgun_putaway = 25, shotgun_reload = 97, shotgun_reload_empty = 107, shotgun_reload_shotgun = 112, shotgun_sprint_in = 9, shotgun_sprint_loop = 14, shotgun_sprint_out = 9, sprint_in = 9, sprint_loop = 14, sprint_out = 9, thermal_fire_ads = 10, thermal_gl_fire_ads = 10, thermal_grip_fire_ads = 10, thermal_shotty_fire_ads = 10}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_ak12." .. name)) end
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
    Equip = clip("pullout", 1, nil),
    Draw = clip("pullout", 1, nil),
    Draw_Quick = clip("pullout", 0.75, nil),
    Holster = clip("putaway", 0.6, nil),
    Holster_Quick = clip("putaway", 0.25, nil),
    Fire = fire("fire_recoil", "Fire_Settle"),
    Fire_Ads = fire("fire_ads"),
    Fire_Settle = clip("settle"),
    Reload = reload("reload", 3.267, {{Time = 55 / 30, Callback = snd("clipin")}, {Time = 34 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 89 / 30, Callback = snd("reload_end")}}, 55 / 30),
    Reload_Empty = reload("reload_empty", 3.6, {{Time = 90 / 30, Callback = snd("chamber")}, {Time = 56 / 30, Callback = snd("clipin")}, {Time = 33 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 102 / 30, Callback = snd("reload_end")}}, 56 / 30),
    Sprint_In = clip("sprint_in"),
    Sprint_Loop = clip("sprint_loop", 0.58, nil, 24.1379),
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
        Equip = clip("grip_pullout", 1, nil),
        Draw = clip("grip_pullout", 1, nil),
        Draw_Quick = clip("grip_pullout", 0.75, nil),
        Holster = clip("grip_putaway", 0.6, nil),
        Holster_Quick = clip("grip_putaway", 0.25, nil),
        Fire = fire("grip_fire_recoil", "Fire_Settle"),
        Fire_Ads = fire("grip_fire_ads"),
        Fire_Settle = clip("grip_fire_settle"),
        Reload = reload("grip_reload", 3.267, {{Time = 55 / 30, Callback = snd("clipin")}, {Time = 34 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 89 / 30, Callback = snd("reload_end")}}, 55 / 30),
        Reload_Empty = reload("grip_reload_empty", 3.6, {{Time = 90 / 30, Callback = snd("chamber")}, {Time = 56 / 30, Callback = snd("clipin")}, {Time = 33 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 103 / 30, Callback = snd("reload_end")}}, 56 / 30),
        Sprint_In = clip("grip_sprint_in"),
        Sprint_Loop = clip("grip_sprint_loop", 0.58, nil, 24.1379),
        Sprint_Out = clip("grip_sprint_out")
    },
    gl = {
        Idle = still("gl_idle", 1),
        Inspect = still("gl_idle", 1),
        Equip = clip("gl_pullout", 1, nil),
        Draw = clip("gl_pullout", 1, nil),
        Draw_Quick = clip("gl_pullout", 0.75, nil),
        Holster = clip("gl_putaway", 0.6, nil),
        Holster_Quick = clip("gl_putaway", 0.25, nil),
        Fire = fire("gl_fire", "Fire_Settle"),
        Fire_Ads = fire("gl_fire_ads"),
        Fire_Settle = clip("gl_fire_settle"),
        Reload = reload("gl_reload", 3.267, {{Time = 55 / 30, Callback = snd("clipin")}, {Time = 34 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 89 / 30, Callback = snd("reload_end")}}, 55 / 30),
        Reload_Empty = reload("gl_reload_empty", 3.6, {{Time = 90 / 30, Callback = snd("chamber")}, {Time = 56 / 30, Callback = snd("clipin")}, {Time = 33 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 103 / 30, Callback = snd("reload_end")}}, 56 / 30),
        Sprint_In = clip("gl_sprint_in"),
        Sprint_Loop = clip("gl_sprint_loop", 0.58, nil, 24.1379),
        Sprint_Out = clip("gl_sprint_out"),
        Underbarrel_On = thenPlay(clip("gl_togrenade", nil, nil), "Underbarrel_Idle"),
        Underbarrel_Off = thenPlay(clip("gl_fromgrenade", nil, nil), "Idle"),
        Underbarrel_Idle = still("gl_grenade_idle", 1),
        Underbarrel_Fire = thenPlay(clip("gl_grenade_fire"), "Underbarrel_Idle"),
        Underbarrel_Reload = thenPlay(reload("gl_grenade_reload", nil, {{Time = 44 / 30, Callback = attSnd("gl_end")}, {Time = 0 / 30, Callback = attSnd("gl_lift")}, {Time = 34 / 30, Callback = attSnd("gl_roundin")}}, 34 / 30), "Underbarrel_Idle")
    },
    shotgun = {
        Idle = still("shotgun_idle", 1),
        Inspect = still("shotgun_idle", 1),
        Equip = clip("shotgun_pullout", 1, nil),
        Draw = clip("shotgun_pullout", 1, nil),
        Draw_Quick = clip("shotgun_pullout", 0.75, nil),
        Holster = clip("shotgun_putaway", 0.6, nil),
        Holster_Quick = clip("shotgun_putaway", 0.25, nil),
        Fire = fire("shotgun_fire_recoil"),
        Fire_Ads = fire("fire_ads"),
        Reload = reload("shotgun_reload", 3.267, {{Time = 55 / 30, Callback = snd("clipin")}, {Time = 34 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 89 / 30, Callback = snd("reload_end")}}, 55 / 30),
        Reload_Empty = reload("shotgun_reload_empty", 3.6, {{Time = 90 / 30, Callback = snd("chamber")}, {Time = 56 / 30, Callback = snd("clipin")}, {Time = 33 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 103 / 30, Callback = snd("reload_end")}}, 56 / 30),
        Sprint_In = clip("shotgun_sprint_in"),
        Sprint_Loop = clip("shotgun_sprint_loop", 0.58, nil, 24.1379),
        Sprint_Out = clip("shotgun_sprint_out"),
        Underbarrel_Idle = still("shotgun_idle", 1),
        Underbarrel_Fire = thenPlay(clip("shotgun_fire_shotgun"), "Underbarrel_Idle"),
        Underbarrel_Fire_Last = thenPlay(clip("shotgun_fire_last_shotgun"), "Underbarrel_Idle"),
        Underbarrel_Reload = thenPlay(reload("shotgun_reload_shotgun", nil, {{Time = 60 / 30, Callback = snd("shotattach_clipin")}, {Time = 26 / 30, Callback = snd("shotattach_clipout")}, {Time = 92 / 30, Callback = snd("shotattach_end")}, {Time = 73 / 30, Callback = snd("shotattach_hit")}, {Time = 0 / 30, Callback = snd("shotattach_lift")}}, 60 / 30), "Underbarrel_Idle")
    },
    thermal = {
        Fire_Ads = fire("thermal_fire_ads")
    },
    ["thermal+grip"] = {
        Fire_Ads = fire("thermal_grip_fire_ads")
    },
    ["thermal+gl"] = {
        Fire_Ads = fire("thermal_gl_fire_ads")
    },
    ["thermal+shotgun"] = {
        Fire_Ads = fire("thermal_shotty_fire_ads")
    }
}

SWEP.GhostsUnderbarrelFireTime = {gl = FRAMES["gl_grenade_fire"] / 30}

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
