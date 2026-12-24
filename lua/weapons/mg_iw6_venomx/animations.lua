AddCSLuaFile()

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_ghosts_venomx." .. name)) end
end

local function clip(seq, length, events, fps)
    return {Sequences = {seq}, Fps = fps or 30, Length = length, Events = events}
end

local function hold(length, events)
    return {Base = "Idle", Fps = 30, Length = length, Events = events}
end

local function reloadAnim(seq, length, events, magTime)
    local anim = clip(seq, length, events)
    anim.MagLength = magTime
    return anim
end

local RELOAD_EVENTS = {
    {Time = 0 / 30, Callback = snd("lift")},
    {Time = 18 / 30, Callback = snd("hit")},
    {Time = 41 / 30, Callback = function(self)
        self:DoSound(Sound("mwc_ghosts_venomx.squish"))
        if CLIENT and IsFirstTimePredicted() then
            local owner = self:GetOwner()
            if IsValid(owner) then
                local ang = owner:EyeAngles()
                local ef = EffectData()
                ef:SetOrigin(owner:EyePos() + ang:Forward() * 18 + ang:Right() * 5 - ang:Up() * 7)
                ef:SetNormal(ang:Up())
                ef:SetScale(0.75)
                ef:SetFlags(3)
                util.Effect("mwc_ghosts_venomx_cloud", ef)
            end
        end
    end},
    {Time = 114 / 30, Callback = snd("plug")},
    {Time = 127 / 30, Callback = snd("reload_end")}
}

SWEP.Animations = {
    Idle = clip("idle", 34 / 30),
    Inspect = clip("idle", 34 / 30),
    Equip = clip("pullout_first", 74 / 30, {
        {Time = 0 / 30, Callback = snd("first_pull_lift")},
        {Time = 33 / 30, Callback = snd("first_pull_grip")},
        {Time = 47 / 30, Callback = snd("first_pull_end")}
    }),
    Draw = clip("pullout", 33 / 30, {
        {Time = 0 / 30, Callback = snd("pullout")}
    }),
    Draw_Quick = clip("pullout_quick", 16 / 30, {
        {Time = 0 / 30, Callback = snd("pullout")}
    }),
    Holster = clip("putaway", 16 / 30),
    Holster_Quick = clip("putaway", 10 / 30),
    Fire = clip("fire", 19 / 30),
    Fire_Last = clip("fire_last", 19 / 30),
    Fire_Ads = clip("ads_fire", 19 / 30),
    Reload = reloadAnim("reload", 142 / 30, RELOAD_EVENTS, 75 / 30),
    Reload_Empty = reloadAnim("reload", 142 / 30, RELOAD_EVENTS, 75 / 30),
    Sprint_In = clip("sprint_in", 5 / 30),
    Sprint_Loop = clip("sprint_loop", 15 / 24, nil, 24),
    Sprint_Out = clip("sprint_out", 6 / 30),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.40),
    Ads_Out = hold(0.40),
    Jog_Out = hold(0.5),
    Jump = hold(0.5),
    Land = hold(0.5),
    Firemode_Auto = hold(0.35),
    Firemode_Semi = hold(0.35)
}
