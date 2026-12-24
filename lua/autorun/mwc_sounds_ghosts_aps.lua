AddCSLuaFile()

local function add(name, channel, volume, level, pitch, files)
    sound.Add({
        name = name,
        channel = channel,
        volume = volume,
        level = level,
        pitch = pitch,
        sound = #files == 1 and files[1] or files
    })
end

add("mwc_ghosts_aps.fire", CHAN_WEAPON, 0.45, 130, {96, 104}, {"mwc/ghosts/aps/weap_aps_slst_53f6.wav"})
add("mwc_ghosts_aps.mechanical", CHAN_STATIC, 0.45, 75, {96, 104}, {"mwc/ghosts/aps/weap_aps_mech_52_537f.wav"})
add("mwc_ghosts_aps.lift", CHAN_STATIC, 0.28, 75, {100, 100}, {"mwc/ghosts/aps/wpfoly_aps_reload_lift_v1.wav"})
add("mwc_ghosts_aps.clipout", CHAN_STATIC, 0.28, 75, {100, 100}, {"mwc/ghosts/aps/wpfoly_aps_reload_clipout_v1.wav"})
add("mwc_ghosts_aps.clipin", CHAN_STATIC, 0.28, 75, {100, 100}, {"mwc/ghosts/aps/wpfoly_aps_reload_clipin_v1.wav"})
add("mwc_ghosts_aps.chamber", CHAN_STATIC, 0.30, 75, {100, 100}, {"mwc/ghosts/aps/wpfoly_aps_reload_chamber_v1.wav"})
add("mwc_ghosts_aps.hit", CHAN_STATIC, 0.28, 75, {100, 100}, {"mwc/ghosts/aps/wpfoly_aps_reload_hit_v1.wav"})
