AddCSLuaFile()

SWEP.Animations = {
    Idle = {
        Sequences = {"idle"}, Fps = 30, Length = 170 / 30,
        NextSequence = "Idle"
    },
    Draw = {
        Sequences = {"raise"}, Fps = 30, Length = 20 / 30,
        NextSequence = "Idle"
    },
    Draw_Quick = {
        Sequences = {"quick_raise"}, Fps = 30, Length = 13 / 30,
        NextSequence = "Idle"
    },
    Equip = {
        Sequences = {"raise"}, Fps = 30, Length = 20 / 30,
        NextSequence = "Idle"
    },
    Holster = {
        Sequences = {"drop"}, Fps = 30, Length = 10 / 30
    },
    Sprint_In = {
        Sequences = {"sprint_in"}, Fps = 30, Length = 6 / 30
    },
    Sprint_Loop = {
        Sequences = {"sprint_loop"}, Fps = 30, Length = 21 / 30,
        NextSequence = "Sprint_Loop"
    },
    Sprint_Out = {
        Sequences = {"sprint_out"}, Fps = 30, Length = 14 / 30,
        NextSequence = "Idle"
    },
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = {Sequences = {"idle"}, Fps = 30, Length = 0.15, NextSequence = "Idle"},
    Ads_Out = {Sequences = {"idle"}, Fps = 30, Length = 0.15, NextSequence = "Idle"},
    Inspect = {Sequences = {"idle"}, Fps = 30, Length = 1.0, NextSequence = "Idle"},
    Jog_Out = {Sequences = {"idle"}, Fps = 30, Length = 0.2, NextSequence = "Idle"},
    Jump = {Sequences = {"idle"}, Fps = 30, Length = 0.2, NextSequence = "Idle"},
    Land = {Sequences = {"idle"}, Fps = 30, Length = 0.2, NextSequence = "Idle"}
}
