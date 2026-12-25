AddCSLuaFile()

local FRAMES = {ads_fire = 38, fire = 3, gl_fire = 13, gl_fromgrenade = 17, gl_grenade_idle = 1, gl_grenade_reload = 74, gl_togrenade = 14, idle = 1, pullout = 50, pullout_first = 96, pullout_quick = 40, putaway = 17, recoil = 300, reload = 240, reload_empty = 264, settle = 34, sprint_in = 6, sprint_loop = 16, sprint_out = 33}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_kac." .. name)) end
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
    Equip = clip("pullout_first", 3.23, {{Time = 22 / 30, Callback = snd("chamber")}, {Time = 75 / 30, Callback = snd("reload_end")}}),
    Draw = clip("pullout", 1.7, nil),
    Draw_Quick = clip("pullout_quick", 1.06, {{Time = 24 / 30, Callback = snd("reload_end")}}),
    Holster = clip("putaway", 0.5, nil),
    Holster_Quick = clip("putaway", 0.3, nil),
    Fire = fire("fire", "Fire_Settle"),
    Fire_Ads = fire("ads_fire"),
    Fire_Settle = clip("settle"),
    Reload = reload("reload", 8.029, {{Time = 179 / 30, Callback = snd("chamber_close")}, {Time = 36 / 30, Callback = snd("chamber_open")}, {Time = 130 / 30, Callback = snd("clipin")}, {Time = 59 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 206 / 30, Callback = snd("reload_end")}}, 130 / 30),
    Reload_Empty = reload("reload_empty", 8.83, {{Time = 179 / 30, Callback = snd("chamber_close")}, {Time = 36 / 30, Callback = snd("chamber_open")}, {Time = 195 / 30, Callback = snd("chamber")}, {Time = 130 / 30, Callback = snd("clipin")}, {Time = 59 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 229 / 30, Callback = snd("reload_end")}}, 130 / 30),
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
    grip = {
        Idle = still("idle", 1),
        Inspect = still("idle", 1),
        Equip = clip("pullout_first", 3.23, {{Time = 22 / 30, Callback = snd("chamber")}, {Time = 75 / 30, Callback = snd("reload_end")}}),
        Draw = clip("pullout", 1.7, nil),
        Draw_Quick = clip("pullout_quick", 1.06, {{Time = 24 / 30, Callback = snd("reload_end")}}),
        Holster = clip("putaway", 0.5, nil),
        Holster_Quick = clip("putaway", 0.3, nil),
        Fire = fire("fire"),
        Fire_Ads = fire("ads_fire"),
        Reload = reload("reload", 8.029, {{Time = 179 / 30, Callback = snd("chamber_close")}, {Time = 36 / 30, Callback = snd("chamber_open")}, {Time = 130 / 30, Callback = snd("clipin")}, {Time = 59 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 206 / 30, Callback = snd("reload_end")}}, 130 / 30),
        Reload_Empty = reload("reload_empty", 8.83, {{Time = 179 / 30, Callback = snd("chamber_close")}, {Time = 36 / 30, Callback = snd("chamber_open")}, {Time = 195 / 30, Callback = snd("chamber")}, {Time = 130 / 30, Callback = snd("clipin")}, {Time = 59 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 229 / 30, Callback = snd("reload_end")}}, 130 / 30),
        Sprint_In = clip("sprint_in"),
        Sprint_Loop = clip("sprint_loop"),
        Sprint_Out = clip("sprint_out")
    },
    gl = {
        Underbarrel_On = thenPlay(clip("gl_togrenade", nil, nil), "Underbarrel_Idle"),
        Underbarrel_Off = thenPlay(clip("gl_fromgrenade", nil, nil), "Idle"),
        Underbarrel_Idle = still("gl_grenade_idle", 1),
        Underbarrel_Fire = thenPlay(clip("gl_fire"), "Underbarrel_Idle"),
        Underbarrel_Reload = thenPlay(reload("gl_grenade_reload", nil, {{Time = 0 / 30, Callback = attSnd("gl_lift")}, {Time = 34 / 30, Callback = attSnd("gl_roundin")}, {Time = 44 / 30, Callback = attSnd("gl_end")}}, 34 / 30), "Underbarrel_Idle")
    }
}

SWEP.GhostsUnderbarrelFireTime = {gl = FRAMES["gl_fire"] / 30}
