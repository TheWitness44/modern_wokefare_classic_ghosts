AddCSLuaFile()
SWEP.Animations = {
    Idle = {Sequences = {"idle"}, Fps = 30, Length = 0.033333333,
        NextSequence = "Idle"
    },
    Draw = {Sequences = {"pullout"}, Fps = 30, Length = 1.500000000,
        NextSequence = "Idle",
        Events = {
            {Time = 0.500000000, Callback = function(self) self:DoSound(Sound("mwc_ghosts_l115.end")) end}
        }
    },
    Equip = {Sequences = {"first_pullout"}, Fps = 30, Length = 2.333333333,
        NextSequence = "Idle",
        Events = {
            {Time = 0.600000000, Callback = function(self) self:DoSound(Sound("mwc_ghosts_l115.stock")) end},
            {Time = 1.333333333, Callback = function(self) self:DoSound(Sound("mwc_ghosts_l115.end")) end}
        }
    },
    Draw_Quick = {Sequences = {"pullout_quick"}, Fps = 20 / 0.7, Length = 0.700000000,
        NextSequence = "Idle"
    },
    Holster = {Sequences = {"putaway"}, Fps = 30, Length = 0.900000000
    },
    Holster_Quick = {Sequences = {"putaway_quick"}, Fps = 7 / 0.33, Length = 0.330000000
    },
    Fire = {Sequences = {"fire"}, Fps = 30, Length = 0.233333333,
        NextSequence = "Idle",
        Events = {
            {Time = 0.000000000, Callback = function(self) self:DoParticle("MuzzleFlash", "muzzle") end}
        }
    },
    Fire_Last = {Sequences = {"fire"}, Fps = 30, Length = 0.233333333,
        NextSequence = "Idle",
        Events = {
            {Time = 0.000000000, Callback = function(self) self:DoParticle("MuzzleFlash", "muzzle") end}
        }
    },
    Rechamber = {Sequences = {"rechamber"}, Fps = 30, Length = 1.100000000,
        NextSequence = "Idle",
        Events = {
            {Time = 0.133333333, Callback = function(self) self:DoSound(Sound("mwc_ghosts_l115.boltopen")) end},
            {Time = 0.366666667, Callback = function(self) self:DoEjection("eject") end},
            {Time = 0.533333333, Callback = function(self) self:DoSound(Sound("mwc_ghosts_l115.boltclose")) end}
        }
    },
    Reload = {Sequences = {"reload"}, Fps = 30, Length = 3.360000000,
        NextSequence = "Idle",
        MagLength = 2.13,
        Events = {
            {Time = 0.000000000, Callback = function(self) self:DoSound(Sound("mwc_ghosts_l115.lift")) end},
            {Time = 0.933333333, Callback = function(self) self:DoSound(Sound("mwc_ghosts_l115.clipout")) end},
            {Time = 2.066666667, Callback = function(self) self:DoSound(Sound("mwc_ghosts_l115.clipin")) end},
            {Time = 2.566666667, Callback = function(self) self:DoSound(Sound("mwc_ghosts_l115.end")) end}
        }
    },
    Reload_Empty = {Sequences = {"reload_empty"}, Fps = 30, Length = 4.030000000,
        NextSequence = "Idle",
        MagLength = 2.6, Rechamber = true,
        Events = {
            {Time = 0.000000000, Callback = function(self) self:DoSound(Sound("mwc_ghosts_l115.lift")) end},
            {Time = 0.200000000, Callback = function(self) self:DoSound(Sound("mwc_ghosts_l115.boltopen")) end},
            {Time = 0.433333333, Callback = function(self) self:DoEjection("eject") end},
            {Time = 1.466666667, Callback = function(self) self:DoSound(Sound("mwc_ghosts_l115.clipout")) end},
            {Time = 2.533333333, Callback = function(self) self:DoSound(Sound("mwc_ghosts_l115.clipin")) end},
            {Time = 3.000000000, Callback = function(self) self:DoSound(Sound("mwc_ghosts_l115.end")) end},
            {Time = 3.300000000, Callback = function(self) self:DoSound(Sound("mwc_ghosts_l115.boltclose")) end}
        }
    },
    Sprint_In = {Sequences = {"sprint_in"}, Fps = 30, Length = 0.200000000
    },
    Sprint_Loop = {Sequences = {"sprint_loop"}, Fps = 30, Length = 0.533333333,
        NextSequence = "Sprint_Loop"
    },
    Sprint_Out = {Sequences = {"sprint_out"}, Fps = 30, Length = 0.360000000,
        NextSequence = "Idle"
    },
    Ads_In = {Sequences = {"ads_up"}, Fps = 30, Length = 0.480000000,
        NextSequence = "Idle"
    },
    Ads_Out = {Sequences = {"ads_down"}, Fps = 30, Length = 0.400000000,
        NextSequence = "Idle"
    },
    Inspect = {Sequences = {"idle"}, Fps = 30, Length = 0.033333333,
        NextSequence = "Idle"
    },
    Jog_Out = {Sequences = {"idle"}, Fps = 30, Length = 0.033333333,
        NextSequence = "Idle"
    },
    Firemode_Semi = {Sequences = {"idle"}, Fps = 30, Length = 0.033333333,
        NextSequence = "Idle"
    }
}
SWEP.Animations.Reload_Fast = SWEP.Animations.Reload
SWEP.Animations.Reload_Empty_Fast = SWEP.Animations.Reload_Empty
SWEP.Animations.Super_Sprint_In = SWEP.Animations.Sprint_In
SWEP.Animations.Super_Sprint_Loop = SWEP.Animations.Sprint_Loop
SWEP.Animations.Super_Sprint_Out = SWEP.Animations.Sprint_Out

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
