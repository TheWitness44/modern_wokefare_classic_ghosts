AddCSLuaFile()

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_ripper." .. name)) end
end

local function fire()
    return {
        {Time = 0, Callback = function(self) self:DoParticle("MuzzleFlash", "muzzle") end},
        {Time = 0, Callback = function(self) self:DoEjection("eject") end}
    }
end

SWEP.Animations = {
    Idle = {
        Sequences = {"idle"}, Fps = 30, Length = 1,
        NextSequence = "Idle"
    },
    Draw = {
        Sequences = {"pullout"}, Fps = 30, Length = 29 / 30,
        NextSequence = "Idle",
        Events = {
            {Time = 13 / 30, Callback = snd("chamber_end")},
            {Time = 16 / 30, Callback = snd("end")}
        }
    },
    Equip = {
        Sequences = {"pullout_first"}, Fps = 30, Length = 54 / 30,
        NextSequence = "Idle",
        Events = {
            {Time = 17 / 30, Callback = snd("chamber_end")},
            {Time = 42 / 30, Callback = snd("end")}
        }
    },
    Draw_Quick = {
        Sequences = {"pullout_quick"}, Fps = 30, Length = 22 / 30,
        NextSequence = "Idle"
    },
    Holster = {
        Sequences = {"putaway"}, Fps = 30, Length = 12 / 30
    },
    Holster_Quick = {
        Sequences = {"putaway_quick"}, Fps = 30, Length = 11 / 30
    },
    Fire = {
        Sequences = {"fire"}, Fps = 30, Length = 6 / 30,
        NextSequence = "Recoil_Settle",
        Events = fire()
    },
    Fire_Last = {
        Sequences = {"fire"}, Fps = 30, Length = 6 / 30,
        NextSequence = "Recoil_Settle",
        Events = fire()
    },
    Fire_Ads = {
        Sequences = {"ads_fire"}, Fps = 30, Length = 13 / 30,
        NextSequence = "Idle",
        Events = fire()
    },
    Recoil_Settle = {
        Sequences = {"settle"}, Fps = 30, Length = 23 / 30,
        NextSequence = "Idle"
    },
    Reload = {
        Sequences = {"reload"}, Fps = 30, Length = 93 / 30,
        NextSequence = "Idle",
        MagLength = 53 / 30,
        Events = {
            {Time = 0, Callback = snd("lift")},
            {Time = 2 / 30, Callback = snd("chamber_start")},
            {Time = 17 / 30, Callback = snd("magout")},
            {Time = 52 / 30, Callback = snd("maghit")},
            {Time = 60 / 30, Callback = snd("magin")},
            {Time = 83 / 30, Callback = snd("chamber_end")}
        }
    },
    Reload_Empty = {
        Sequences = {"reload_empty"}, Fps = 30, Length = 101 / 30,
        NextSequence = "Idle",
        MagLength = 53 / 30,
        Events = {
            {Time = 0, Callback = snd("lift")},
            {Time = 2 / 30, Callback = snd("chamber_start")},
            {Time = 16 / 30, Callback = snd("magout")},
            {Time = 53 / 30, Callback = snd("maghit")},
            {Time = 61 / 30, Callback = snd("magin")},
            {Time = 72 / 30, Callback = snd("chamber_start")},
            {Time = 83 / 30, Callback = snd("chamber_end")}
        }
    },
    Reload_Fast = {
        Sequences = {"reload_fast"}, Fps = 30, Length = 59 / 30,
        NextSequence = "Idle",
        MagLength = 37 / 30,
        Events = {
            {Time = 0, Callback = snd("lift")},
            {Time = 6 / 30, Callback = snd("chamber_start")},
            {Time = 10 / 30, Callback = snd("magout")},
            {Time = 37 / 30, Callback = snd("magin")},
            {Time = 50 / 30, Callback = snd("chamber_end")}
        }
    },
    Reload_Empty_Fast = {
        Sequences = {"reload_empty_fast"}, Fps = 30, Length = 74 / 30,
        NextSequence = "Idle",
        MagLength = 37 / 30,
        Events = {
            {Time = 0, Callback = snd("lift")},
            {Time = 2 / 30, Callback = snd("chamber_start")},
            {Time = 14 / 30, Callback = snd("magout")},
            {Time = 37 / 30, Callback = snd("maghit")},
            {Time = 41 / 30, Callback = snd("magin")},
            {Time = 52 / 30, Callback = snd("chamber_start")},
            {Time = 59 / 30, Callback = snd("chamber_end")}
        }
    },
    Hybrid_Aslt = {
        Sequences = {"scope_on"}, Fps = 30, Length = 12 / 30,
        NextSequence = "Idle",
        Events = {{Time = 0, Callback = snd("sight_up")}}
    },
    Hybrid_Smg = {
        Sequences = {"scope_off"}, Fps = 30, Length = 13 / 30,
        NextSequence = "Idle",
        Events = {{Time = 0, Callback = snd("sight_down")}}
    },
    Sprint_In = {
        Sequences = {"sprint_in"}, Fps = 30, Length = 7 / 30
    },
    Sprint_Loop = {
        Sequences = {"sprint_loop"}, Fps = 30, Length = 16 / 30,
        NextSequence = "Sprint_Loop"
    },
    Sprint_Out = {
        Sequences = {"sprint_out"}, Fps = 30, Length = 9 / 30,
        NextSequence = "Idle"
    },
    Ads_In = {
        Sequences = {"idle"}, Fps = 30, Length = 0.25,
        NextSequence = "Idle"
    },
    Ads_Out = {
        Sequences = {"idle"}, Fps = 30, Length = 0.25,
        NextSequence = "Idle"
    },
    Inspect = {
        Sequences = {"idle"}, Fps = 30, Length = 1,
        NextSequence = "Idle"
    },
    Jog_Out = {
        Sequences = {"idle"}, Fps = 30, Length = 1,
        NextSequence = "Idle"
    },
    Jump = {
        Sequences = {"idle"}, Fps = 30, Length = 1,
        NextSequence = "Idle"
    },
    Land = {
        Sequences = {"idle"}, Fps = 30, Length = 1,
        NextSequence = "Idle"
    },
    Firemode_Auto = {
        Sequences = {"idle"}, Fps = 30, Length = 0.3,
        NextSequence = "Idle"
    },
    Firemode_Semi = {Base = "Firemode_Auto"},
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"}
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
end
