AddCSLuaFile()

SWEP.Animations = {
    Idle = {
        Sequences = {"idle"}, Fps = 30, Length = 1.000000,
        NextSequence = "Idle"
    },
    Draw = {
        Sequences = {"pullout"}, Fps = 30, Length = 1.700000,
        NextSequence = "Idle",
        Events = {
            {Time = 1.000000, Callback = function(self) self:DoSound(Sound("mwc_ghosts_ia2.end")) end}
        }
    },
    Equip = {
        Sequences = {"pullout_first"}, Fps = 30, Length = 1.500000,
        NextSequence = "Idle",
        Events = {
            {Time = 0.000000, Callback = function(self) self:DoSound(Sound("mwc_ghosts_ia2.lift")) end},
            {Time = 0.466667, Callback = function(self) self:DoSound(Sound("mwc_ghosts_ia2.finder_up")) end},
            {Time = 0.966667, Callback = function(self) self:DoSound(Sound("mwc_ghosts_ia2.end")) end}
        }
    },
    Draw_Quick = {
        Sequences = {"pullout_quick"}, Fps = 30, Length = 0.500000,
        NextSequence = "Idle"
    },
    Holster = {
        Sequences = {"putaway"}, Fps = 30, Length = 0.900000
    },
    Holster_Quick = {
        Sequences = {"putaway_quick"}, Fps = 30, Length = 0.300000
    },
    Fire = {
        Sequences = {"fire"}, Fps = 30, Length = 1.000000,
        NextSequence = "Idle",
        Events = {
            {Time = 0.000000, Callback = function(self) self:DoParticle("MuzzleFlash", "muzzle") end},
            {Time = 0.000000, Callback = function(self) self:DoEjection("eject") end}
        }
    },
    Fire_Last = {
        Sequences = {"fire"}, Fps = 30, Length = 1.000000,
        NextSequence = "Idle",
        Events = {
            {Time = 0.000000, Callback = function(self) self:DoParticle("MuzzleFlash", "muzzle") end},
            {Time = 0.000000, Callback = function(self) self:DoEjection("eject") end}
        }
    },
    Fire_Ads = {
        Sequences = {"scope_ads_fire"}, Fps = 30, Length = 0.233333,
        NextSequence = "Idle",
        Events = {
            {Time = 0.000000, Callback = function(self) self:DoParticle("MuzzleFlash", "muzzle") end},
            {Time = 0.000000, Callback = function(self) self:DoEjection("eject") end}
        }
    },
    Fire_Ads_Last = {
        Sequences = {"scope_ads_fire_last"}, Fps = 30, Length = 0.233333,
        NextSequence = "Idle",
        Events = {
            {Time = 0.000000, Callback = function(self) self:DoParticle("MuzzleFlash", "muzzle") end},
            {Time = 0.000000, Callback = function(self) self:DoEjection("eject") end}
        }
    },
    Fire_Iron_Ads = {
        Sequences = {"ads_fire"}, Fps = 30, Length = 0.233333,
        NextSequence = "Idle",
        Events = {
            {Time = 0.000000, Callback = function(self) self:DoParticle("MuzzleFlash", "muzzle") end},
            {Time = 0.000000, Callback = function(self) self:DoEjection("eject") end}
        }
    },
    Fire_Iron_Ads_Last = {
        Sequences = {"ads_fire_last"}, Fps = 30, Length = 1.000000,
        NextSequence = "Idle",
        Events = {
            {Time = 0.000000, Callback = function(self) self:DoParticle("MuzzleFlash", "muzzle") end},
            {Time = 0.000000, Callback = function(self) self:DoEjection("eject") end}
        }
    },
    Reload = {
        Sequences = {"reload"}, Fps = 30, Length = 3.100000,
        NextSequence = "Idle",
        MagLength = 1.866667,
        Events = {
            {Time = 0.600000, Callback = function(self) self:DoSound(Sound("mwc_ghosts_ia2.magout")) end},
            {Time = 1.866667, Callback = function(self) self:DoSound(Sound("mwc_ghosts_ia2.magin")) end},
            {Time = 2.466667, Callback = function(self) self:DoSound(Sound("mwc_ghosts_ia2.end")) end}
        }
    },
    Reload_Empty = {
        Sequences = {"reload_empty"}, Fps = 30, Length = 3.733333,
        NextSequence = "Idle",
        MagLength = 1.900000,
        Events = {
            {Time = 0.000000, Callback = function(self) self:DoSound(Sound("mwc_ghosts_ia2.lift")) end},
            {Time = 0.700000, Callback = function(self) self:DoSound(Sound("mwc_ghosts_ia2.magout")) end},
            {Time = 1.900000, Callback = function(self) self:DoSound(Sound("mwc_ghosts_ia2.magin")) end},
            {Time = 2.433333, Callback = function(self) self:DoSound(Sound("mwc_ghosts_ia2.chamber")) end},
            {Time = 3.033333, Callback = function(self) self:DoSound(Sound("mwc_ghosts_ia2.end")) end}
        }
    },
    Sprint_In = {
        Sequences = {"sprint_in"}, Fps = 30, Length = 0.200000
    },
    Sprint_Loop = {
        Sequences = {"sprint_loop"}, Fps = 30, Length = 0.533333,
        NextSequence = "Sprint_Loop"
    },
    Sprint_Out = {
        Sequences = {"sprint_out"}, Fps = 30, Length = 0.300000,
        NextSequence = "Idle"
    },
    Ads_In = {
        Sequences = {"idle"}, Fps = 30, Length = 0.300000,
        NextSequence = "Idle"
    },
    Ads_Out = {
        Sequences = {"idle"}, Fps = 30, Length = 0.300000,
        NextSequence = "Idle"
    },
    Inspect = {
        Sequences = {"idle"}, Fps = 30, Length = 1.000000,
        NextSequence = "Idle"
    },
    Jog_Out = {
        Sequences = {"idle"}, Fps = 30, Length = 1.000000,
        NextSequence = "Idle"
    },
    Jump = {
        Sequences = {"idle"}, Fps = 30, Length = 1.000000,
        NextSequence = "Idle"
    },
    Land = {
        Sequences = {"idle"}, Fps = 30, Length = 1.000000,
        NextSequence = "Idle"
    },
    Firemode_Semi = {
        Sequences = {"idle"}, Fps = 30, Length = 0.300000,
        NextSequence = "Idle"
    },
    Reload_Fast = {Base = "Reload"},
    Reload_Empty_Fast = {Base = "Reload_Empty"},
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
