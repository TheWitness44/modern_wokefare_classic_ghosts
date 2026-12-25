AddCSLuaFile()

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_nx1." .. name)) end
end

local function clip(seq, length, events)
    return {Sequences = {seq}, Fps = 30, Length = length, Events = events}
end

local function hold(length, events)
    return {Base = "Idle", Fps = 30, Length = length, Events = events}
end

SWEP.Animations = {
    Idle = clip("idle", 1 / 30),
    Inspect = clip("idle", 1 / 30),
    Equip = clip("pullout_first", 70 / 30, {
        {Time = 0 / 30, Callback = snd("first_raise")}
    }),
    Draw = clip("pullout", 34 / 30),
    Draw_Quick = clip("pullout_fast", 20 / 30),
    Holster = clip("putaway", 20 / 30),
    Holster_Quick = clip("putaway_fast", 10 / 30),
    Fire = clip("fire", 77 / 30),
    Fire_Last = clip("fire", 77 / 30),
    Fire_Ads = clip("ads_fire", 24 / 30),
    Fire_Charged = clip("ads_fire", 77 / 30),
    Charge = clip("charge", 61 / 30),
    Charge_Down = clip("charge_down", 21 / 30),
    Sprint_In = clip("sprint_in", 10 / 30),
    Sprint_Loop = clip("sprint_loop", 30 / 30),
    Sprint_Out = clip("sprint_out", 20 / 30),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.30),
    Ads_Out = hold(0.28),
    Jog_Out = hold(0.5),
    Jump = hold(0.5),
    Land = hold(0.5),
    Firemode_Auto = hold(0.35),
    Firemode_Semi = hold(0.35)
}
