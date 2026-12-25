AddCSLuaFile()

local FRAMES = {ads_fire = 17, ads_fire_acog = 17, ads_last_fire = 17, ads_last_fire_acog = 17, fire = 16, fire_l = 19, fire_last = 16, fire_r = 19, idle = 1, idle_empty = 1, idle_l = 200, idle_r = 200, pullout_first = 15, pullout_l = 29, pullout_r = 29, putaway_l = 26, putaway_r = 26, reload = 93, reload_empty = 100, reload_l = 92, reload_r = 92, sprint_in = 5, sprint_in_l = 5, sprint_in_r = 5, sprint_loop = 19, sprint_loop_l = 19, sprint_loop_r = 19, sprint_out = 15, sprint_out_l = 7, sprint_out_r = 7, tac_ads_down = 10, tac_ads_down_acog = 10, tac_ads_fire = 20, tac_ads_fire_acog = 17, tac_ads_last_fire_acog = 17, tac_ads_up = 10, tac_ads_up_acog = 10, tac_fire = 20, tac_idle = 300, tac_melee = 17, tac_pullout = 29, tac_putaway = 33, tac_reload = 92, tac_sprint_in = 10, tac_sprint_loop = 19, tac_sprint_out = 10}

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_magnum." .. name)) end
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
    Equip = clip("pullout_first", 0.5, {{Time = 4 / 30, Callback = snd("cock")}}),
    Draw = clip("pullout_first", 0.5, {{Time = 4 / 30, Callback = snd("cock")}}),
    Draw_Quick = clip("pullout_first", 0.5, {{Time = 4 / 30, Callback = snd("cock")}}),
    Holster = clip("putaway_r", 0.2, nil),
    Holster_Quick = clip("putaway_r", 0.15, nil),
    Idle_Empty = still("idle_empty", 1),
    Fire = fireNoEject("fire", nil, {{Time = 7 / 30, Callback = snd("cock")}}),
    Fire_Ads = fireNoEject("ads_fire", nil, {{Time = 7 / 30, Callback = snd("cock")}}),
    Fire_Last = fireNoEject("fire_last"),
    Fire_Last_Ads = fireNoEject("ads_last_fire"),
    Reload = reload("reload", 3.133, {{Time = 71 / 30, Callback = snd("chamber_close")}, {Time = 10 / 30, Callback = snd("chamber_open")}, {Time = 51 / 30, Callback = snd("clipin")}, {Time = 25 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 80 / 30, Callback = snd("reload_end")}}, 51 / 30),
    Reload_Empty = reload("reload_empty", 3.367, {{Time = 78 / 30, Callback = snd("chamber_close")}, {Time = 10 / 30, Callback = snd("chamber_open")}, {Time = 51 / 30, Callback = snd("clipin")}, {Time = 25 / 30, Callback = snd("clipout")}, {Time = 69 / 30, Callback = snd("cock")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 87 / 30, Callback = snd("reload_end")}}, 51 / 30),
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
    Firemode_Semi = hold(0.35),
    Melee_Own = clip("tac_melee", 0.53, nil)
}

SWEP.GhostsAnimationSets = {
    grip = {
        Idle = still("idle", 1),
        Inspect = still("idle", 1),
        Equip = clip("pullout_first", 0.5, {{Time = 4 / 30, Callback = snd("cock")}}),
        Draw = clip("pullout_first", 0.5, {{Time = 4 / 30, Callback = snd("cock")}}),
        Draw_Quick = clip("pullout_first", 0.5, {{Time = 4 / 30, Callback = snd("cock")}}),
        Holster = clip("putaway_r", 0.2, nil),
        Holster_Quick = clip("putaway_r", 0.15, nil),
        Idle_Empty = still("idle_empty", 1),
        Fire = fireNoEject("fire"),
        Fire_Ads = fireNoEject("ads_fire"),
        Fire_Last = fireNoEject("fire_last"),
        Fire_Last_Ads = fireNoEject("ads_last_fire"),
        Reload = reload("reload", 3.133, {{Time = 71 / 30, Callback = snd("chamber_close")}, {Time = 10 / 30, Callback = snd("chamber_open")}, {Time = 51 / 30, Callback = snd("clipin")}, {Time = 25 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 80 / 30, Callback = snd("reload_end")}}, 51 / 30),
        Reload_Empty = reload("reload_empty", 3.367, {{Time = 78 / 30, Callback = snd("chamber_close")}, {Time = 10 / 30, Callback = snd("chamber_open")}, {Time = 51 / 30, Callback = snd("clipin")}, {Time = 25 / 30, Callback = snd("clipout")}, {Time = 69 / 30, Callback = snd("cock")}, {Time = 0 / 30, Callback = snd("lift")}, {Time = 87 / 30, Callback = snd("reload_end")}}, 51 / 30),
        Sprint_In = clip("sprint_in"),
        Sprint_Loop = clip("sprint_loop"),
        Sprint_Out = clip("sprint_out")
    },
    acog = {
        Fire_Ads = fireNoEject("ads_fire_acog", nil, {{Time = 7 / 30, Callback = snd("cock")}}),
        Fire_Last_Ads = fireNoEject("ads_last_fire_acog")
    },
    iw4_tactical = {
        Idle = still("tac_idle", 1),
        Inspect = still("tac_idle", 1),
        Equip = clip("tac_pullout", 0.5, nil),
        Draw = clip("tac_pullout", 0.5, nil),
        Draw_Quick = clip("tac_pullout", 0.4, nil),
        Holster = clip("tac_putaway", 0.2, nil),
        Holster_Quick = clip("tac_putaway", 0.15, nil),
        Idle_Empty = still("tac_idle", 1),
        Fire = fireNoEject("tac_fire", nil, {{Time = 8 / 30, Callback = snd("cock")}}),
        Fire_Ads = fireNoEject("tac_ads_fire", nil, {{Time = 8 / 30, Callback = snd("cock")}}),
        Fire_Last = fireNoEject("tac_fire"),
        Fire_Last_Ads = fireNoEject("tac_ads_fire"),
        Reload = reload("tac_reload", 3.133, {{Time = 66 / 30, Callback = snd("chamber_close")}, {Time = 20 / 30, Callback = snd("chamber_open")}, {Time = 50 / 30, Callback = snd("clipin")}, {Time = 25 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}}, 50 / 30),
        Reload_Empty = reload("tac_reload", 3.367, {{Time = 66 / 30, Callback = snd("chamber_close")}, {Time = 20 / 30, Callback = snd("chamber_open")}, {Time = 50 / 30, Callback = snd("clipin")}, {Time = 25 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}}, 50 / 30),
        Sprint_In = clip("tac_sprint_in"),
        Sprint_Loop = clip("tac_sprint_loop"),
        Sprint_Out = clip("tac_sprint_out"),
        Melee_Own = clip("tac_melee", 0.53, nil),
        Super_Sprint_In = {Base = "Sprint_In"},
        Super_Sprint_Loop = {Base = "Sprint_Loop"},
        Super_Sprint_Out = {Base = "Sprint_Out"},
        Ads_In = hold(0.3),
        Ads_Out = hold(0.3),
        Jog_Out = hold(1),
        Jump = hold(1),
        Land = hold(1)
    },
    iw4_akimbo = {
        Idle = still("idle_r", 1),
        Inspect = still("idle_r", 1),
        Equip = clip("pullout_r", 0.5, nil),
        Draw = clip("pullout_r", 0.5, nil),
        Draw_Quick = clip("pullout_r", 0.5, nil),
        Holster = clip("putaway_r", 0.2, nil),
        Holster_Quick = clip("putaway_r", 0.15, nil),
        Idle_Empty = still("idle_r", 1),
        Fire = fireNoEject("fire_r", nil, {{Time = 8 / 30, Callback = snd("cock")}}),
        Fire_Ads = fireNoEject("ads_fire"),
        Fire_Last = fireNoEject("fire_r"),
        Fire_Last_Ads = fireNoEject("ads_last_fire"),
        Reload = reload("reload_r", nil, {{Time = 75 / 30, Callback = snd("chamber_close")}, {Time = 20 / 30, Callback = snd("chamber_open")}, {Time = 50 / 30, Callback = snd("clipin")}, {Time = 25 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}}, 50 / 30),
        Reload_Empty = reload("reload_r", nil, {{Time = 75 / 30, Callback = snd("chamber_close")}, {Time = 20 / 30, Callback = snd("chamber_open")}, {Time = 50 / 30, Callback = snd("clipin")}, {Time = 25 / 30, Callback = snd("clipout")}, {Time = 0 / 30, Callback = snd("lift")}}, 50 / 30),
        Sprint_In = clip("sprint_in_r"),
        Sprint_Loop = clip("sprint_loop_r"),
        Sprint_Out = clip("sprint_out_r"),
        Super_Sprint_In = {Base = "Sprint_In"},
        Super_Sprint_Loop = {Base = "Sprint_Loop"},
        Super_Sprint_Out = {Base = "Sprint_Out"},
        Ads_In = hold(0.1),
        Ads_Out = hold(0.1),
        Jog_Out = hold(1),
        Jump = hold(1),
        Land = hold(1)
    }
}

SWEP.AkimboLeft = {
    Fire = "fire_l",
    Idle = "idle_l",
    FireMarks = {{8, "mwc_ghosts_magnum.cock"}},
    Reloads = {
        {Clip = "reload_l", Frames = 92, Add = 1.6667, Time = 3.0667, Anim = "Reload", Marks = {{74, "mwc_ghosts_magnum.chamber_close"}, {20, "mwc_ghosts_magnum.chamber_open"}, {50, "mwc_ghosts_magnum.clipin"}, {25, "mwc_ghosts_magnum.clipout"}, {0, "mwc_ghosts_magnum.lift"}}},
        {Clip = "reload_l", Frames = 92, Add = 1.6667, Time = 3.0667, Anim = "Reload_Empty", Marks = {{74, "mwc_ghosts_magnum.chamber_close"}, {20, "mwc_ghosts_magnum.chamber_open"}, {50, "mwc_ghosts_magnum.clipin"}, {25, "mwc_ghosts_magnum.clipout"}, {0, "mwc_ghosts_magnum.lift"}}}
    },
    Shared = {
        pullout_r = "pullout_l",
        putaway_r = "putaway_l",
        sprint_in_r = "sprint_in_l",
        sprint_loop_r = "sprint_loop_l",
        sprint_out_r = "sprint_out_l"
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
        tbl.Hamr_Switch_On = mw3Switch(pfx .. "hamr_reflex_switch_on", 39, {{0, "mwc_iw5.nt.weap_hybrid_scope_lift_plr"}, {12, "mwc_iw5.nt.weap_hybrid_scope_on_plr"}})
        tbl.Hamr_Switch_Off = mw3Switch(pfx .. "hamr_reflex_switch_off", 39, {{0, "mwc_iw5.nt.weap_hybrid_scope_lift_plr"}, {12, "mwc_iw5.nt.weap_hybrid_scope_off_plr"}})
    end
    attachSwitchAnims(SWEP.Animations, "")
    attachSwitchAnims(SWEP.GhostsAnimationSets and SWEP.GhostsAnimationSets.grip, "")
    attachSwitchAnims(SWEP.GhostsAnimationSets and SWEP.GhostsAnimationSets.iw4_tactical, "iw4_tactical_")
end
