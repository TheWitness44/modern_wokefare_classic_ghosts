AddCSLuaFile()

local FRAMES = {
    pullout = 28, pullout_fast = 33, pullout_first = 52, putaway = 20, putaway_fast = 8,
    fire = 5, ads_fire = 10, reload = 78, reload_empty = 94, reload_fast = 46, reload_empty_fast = 53,
    sprint_in = 6, sprint_loop = 16, sprint_out = 5,
    grip_pullout = 28, grip_pullout_fast = 33, grip_pullout_first = 52, grip_putaway = 20, grip_putaway_fast = 8,
    grip_fire = 5, grip_ads_fire = 10, grip_reload = 76, grip_reload_empty = 92, grip_reload_fast = 46,
    grip_reload_empty_fast = 53, grip_sprint_in = 6, grip_sprint_loop = 16, grip_sprint_out = 5,
    gl_pullout = 28, gl_pullout_fast = 33, gl_pullout_first = 52, gl_putaway = 20, gl_putaway_fast = 8,
    fire_gl = 5, ads_fire_gl = 10, reload_gl = 76, reload_empty_gl = 92, reload_fast_gl = 46,
    reload_empty_fast_gl = 53, gl_sprint_in = 6, gl_sprint_loop = 16, gl_sprint_out = 5,
    gl_togrenade = 14, gl_fromgrenade = 17, gl_fire = 13, gl_reload = 74,
    shotty_pullout = 28, shotty_pullout_fast = 33, shotty_pullout_first = 52, shotty_putaway = 20,
    shotty_putaway_fast = 8, fire_shotty = 5, ads_fire_shotty = 10, reload_shotty = 78, reload_empty_shotty = 94,
    shotty_reload_fast = 46, shotty_reload_empty_fast = 53, shotty_sprint_in = 6, shotty_sprint_loop = 16,
    shotty_sprint_out = 5, shotty_fire = 28, shotty_last_fire = 8, shotty_reload = 113,
    thermal_ads_fire = 10, thermal_grip_ads_fire = 10, thermal_gl_ads_fire = 10, thermal_shotty_ads_fire = 10
}
local TIMERS = {
    pullout = 0.9, pullout_fast = 0.66, putaway = 0.45, putaway_fast = 0.25, reload = 2.63, reload_empty = 3.16
}
local GL_TIMERS = {reload = 2.567, reload_empty = 3.1}
local ADS_TIME = 0.3
local THERMAL_FLIP, THERMAL_UNFLIP = 0.867, 0.8
local GL_ON, GL_OFF, GL_FIRE, GL_RELOAD = 0.5, 0.6, 0.467, 2.5
local SHOTGUN_LAST_FIRE, SHOTGUN_RELOAD = 0.2, 3.833

local function secs(seq)
    return FRAMES[seq] / 30
end

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_honeybadger." .. name)) end
end

local function attachmentSnd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_attachment." .. name)) end
end

local function clip(seq, length, events)
    return {Sequences = {seq}, Fps = 30, Length = length or secs(seq), Events = events}
end

local function fire(seq)
    return clip(seq, nil, {{Time = 0, Callback = function(self)
        self:DoParticle("MuzzleFlash", "muzzle")
        self:DoEjection("eject")
    end}})
end

local function reload(seq, length, marks, sound)
    sound = sound or snd
    local events = {}
    local magFrame
    for _, mark in ipairs(marks) do
        local frame, name = mark[1], mark[2]
        table.insert(events, {Time = frame / 30, Callback = sound(name)})
        if name == "clipin" or name == "roundin" then magFrame = frame end
    end
    local anim = clip(seq, length, events)
    anim.MagLength = magFrame / 30
    return anim
end

local function still(seq, length)
    return {Sequences = {seq}, Fps = 30, Length = length}
end

local function thenPlay(anim, name)
    anim.NextSequence = name
    return anim
end

local function rifle(seqs, timers, emptyMarks)
    local function timed(role) return clip(seqs[role], timers[role]) end
    return {
        Idle = still(seqs.idle, 1),
        Inspect = still(seqs.idle, 1),
        Equip = clip(seqs.pullout_first, nil, {
            {Time = 0, Callback = snd("lift")}, {Time = 9 / 30, Callback = snd("stock")},
            {Time = 25 / 30, Callback = snd("grab")}
        }),
        Draw = timed("pullout"),
        Draw_Quick = timed("pullout_fast"),
        Holster = timed("putaway"),
        Holster_Quick = timed("putaway_fast"),
        Fire = fire(seqs.fire),
        Fire_Ads = fire(seqs.ads_fire),
        Reload = reload(seqs.reload, timers.reload, {{9, "clipout"}, {45, "clipin"}, {61, "end"}}),
        Reload_Empty = reload(seqs.reload_empty, timers.reload_empty, {
            {9, "clipout"}, {45, "clipin"}, {emptyMarks[1], "chamber"}, {emptyMarks[2], "end"}
        }),
        Reload_Fast = reload(seqs.reload_fast, nil, {{9, "clipout"}, {27, "clipin"}, {37, "end"}}),
        Reload_Empty_Fast = reload(seqs.reload_empty_fast, nil, {
            {9, "clipout"}, {27, "clipin"}, {35, "kriss_chamber"}, {44, "end"}
        }),
        Sprint_In = clip(seqs.sprint_in),
        Sprint_Loop = clip(seqs.sprint_loop),
        Sprint_Out = clip(seqs.sprint_out)
    }
end

local ROLES = {"pullout", "pullout_fast", "pullout_first", "putaway", "putaway_fast", "sprint_in", "sprint_loop",
    "sprint_out"}

local function clipNames(prefix, extra)
    local seqs = {idle = prefix .. "idle"}
    for _, role in ipairs(ROLES) do seqs[role] = prefix .. role end
    for role, seq in pairs(extra) do seqs[role] = seq end
    return seqs
end

local BASE = clipNames("", {fire = "fire", ads_fire = "ads_fire", reload = "reload", reload_empty = "reload_empty",
    reload_fast = "reload_fast", reload_empty_fast = "reload_empty_fast"})
local GRIP = clipNames("grip_", {fire = "grip_fire", ads_fire = "grip_ads_fire", reload = "grip_reload",
    reload_empty = "grip_reload_empty", reload_fast = "grip_reload_fast", reload_empty_fast = "grip_reload_empty_fast"})
local GL = clipNames("gl_", {fire = "fire_gl", ads_fire = "ads_fire_gl", reload = "reload_gl",
    reload_empty = "reload_empty_gl", reload_fast = "reload_fast_gl", reload_empty_fast = "reload_empty_fast_gl"})
local SHOTGUN = clipNames("shotty_", {fire = "fire_shotty", ads_fire = "ads_fire_shotty", reload = "reload_shotty",
    reload_empty = "reload_empty_shotty", reload_fast = "shotty_reload_fast",
    reload_empty_fast = "shotty_reload_empty_fast"})

local function hold(length, events)
    return {Base = "Idle", Fps = 30, Length = length, Events = events}
end

SWEP.Animations = rifle(BASE, TIMERS, {63, 77})
for name, anim in pairs({
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(ADS_TIME),
    Ads_Out = hold(ADS_TIME),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Thermal_Toggle_On = hold(THERMAL_FLIP, {{Time = 0, Callback = attachmentSnd("thermal_toggle_off")}}),
    Thermal_Toggle_Off = hold(THERMAL_UNFLIP, {{Time = 0, Callback = attachmentSnd("thermal_toggle_on")}})
}) do
    SWEP.Animations[name] = anim
end

local glSet = rifle(GL, table.Merge(table.Copy(TIMERS), GL_TIMERS), {64, 77})
glSet.Underbarrel_On = thenPlay(clip("gl_togrenade", GL_ON), "Underbarrel_Idle")
glSet.Underbarrel_Off = thenPlay(clip("gl_fromgrenade", GL_OFF), "Idle")
glSet.Underbarrel_Idle = still("gl_grenade_idle", 1)
glSet.Underbarrel_Fire = thenPlay(clip("gl_fire", GL_FIRE), "Underbarrel_Idle")
glSet.Underbarrel_Reload = thenPlay(reload("gl_reload", GL_RELOAD, {{7, "lift"}, {35, "roundin"}, {44, "end"}},
    function(name) return attachmentSnd("gl_" .. name) end), "Underbarrel_Idle")

local shotgunSet = rifle(SHOTGUN, TIMERS, {63, 76})
shotgunSet.Underbarrel_Idle = still("shotty_idle", 1)
shotgunSet.Underbarrel_Fire = thenPlay(clip("shotty_fire", nil, {
    {Time = 0, Callback = attachmentSnd("shotgun_mechanical")}
}), "Underbarrel_Idle")
shotgunSet.Underbarrel_Fire_Last = thenPlay(clip("shotty_last_fire", SHOTGUN_LAST_FIRE, {
    {Time = 0, Callback = attachmentSnd("shotgun_mechanical")}
}), "Underbarrel_Idle")
shotgunSet.Underbarrel_Reload = thenPlay(reload("shotty_reload", SHOTGUN_RELOAD, {
    {0, "lift"}, {26, "clipout"}, {60, "clipin"}, {73, "hit"}, {92, "end"}
}, function(name) return attachmentSnd("shotgun_" .. name) end), "Underbarrel_Idle")

SWEP.GhostsAnimationSets = {
    grip = rifle(GRIP, TIMERS, {64, 77}),
    gl = glSet,
    shotgun = shotgunSet,
    thermal = {Fire_Ads = fire("thermal_ads_fire")},
    ["thermal+grip"] = {Fire_Ads = fire("thermal_grip_ads_fire")},
    ["thermal+gl"] = {Fire_Ads = fire("thermal_gl_ads_fire")},
    ["thermal+shotgun"] = {Fire_Ads = fire("thermal_shotty_ads_fire")}
}

SWEP.GhostsUnderbarrelFireTime = {gl = GL_FIRE}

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
