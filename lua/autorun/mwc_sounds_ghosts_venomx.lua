AddCSLuaFile()

local BASE = "mwc/ghosts/venomx/"

local function add(name, ch, vol, lvl, pitch, snd)
    sound.Add({
        name = "mwc_ghosts_venomx." .. name,
        channel = ch,
        volume = vol,
        level = lvl,
        pitch = pitch,
        sound = snd
    })
end

add("fire", CHAN_WEAPON, 1.0, 140, {98, 102}, BASE .. "weap_aliengl_plr_fire.wav")
add("fire_layer", CHAN_STATIC, 0.85, 130, {98, 102}, BASE .. "weap_aliengl_plr_fire_layer.wav")
add("fire_npc", CHAN_WEAPON, 1.0, 140, {98, 102}, {BASE .. "weap_aliengl_npc_fire.wav", BASE .. "weap_aliengl_npc_fire_lyr.wav"})

add("lift", CHAN_AUTO, 0.85, 70, 100, BASE .. "wpfoly_aliengl_reload_lift.wav")
add("hit", CHAN_AUTO, 0.9, 70, 100, BASE .. "wpfoly_aliengl_reload_hit.wav")
add("squish", CHAN_AUTO, 0.9, 70, 100, BASE .. "wpfoly_aliengl_reload_squish.wav")
add("plug", CHAN_AUTO, 0.9, 70, 100, BASE .. "wpfoly_aliengl_reload_plug.wav")
add("reload_end", CHAN_AUTO, 0.85, 70, 100, BASE .. "wpfoly_aliengl_reload_end.wav")
add("pullout", CHAN_AUTO, 0.85, 70, 100, BASE .. "wpfoly_aliengl_reload_pullout.wav")
add("first_pull_lift", CHAN_AUTO, 0.85, 70, 100, BASE .. "wpfoly_aliengl_reload_first_pull_lift.wav")
add("first_pull_grip", CHAN_AUTO, 0.85, 70, 100, BASE .. "wpfoly_aliengl_reload_first_pull_grip.wav")
add("first_pull_end", CHAN_AUTO, 0.85, 70, 100, BASE .. "wpfoly_aliengl_reload_first_pull_end.wav")

add("egg_land", CHAN_STATIC, 0.9, 85, {95, 105}, {
    BASE .. "alien_egg_land_01.wav",
    BASE .. "alien_egg_land_02.wav",
    BASE .. "alien_egg_land_03.wav"
})

add("egg_destroy", CHAN_STATIC, 1.0, 105, {95, 105}, {
    BASE .. "alien_egg_destroy_01.wav",
    BASE .. "alien_egg_destroy_02.wav",
    BASE .. "alien_egg_destroy_03.wav",
    BASE .. "alien_egg_destroy_04.wav",
    BASE .. "alien_egg_destroy_05.wav"
})

add("explode_goop", CHAN_STATIC, 1.0, 115, {96, 104}, {
    BASE .. "aliengl_explo_goop_01.wav",
    BASE .. "aliengl_explo_goop_02.wav",
    BASE .. "aliengl_explo_goop_03.wav"
})

add("warning_beep", CHAN_STATIC, 0.75, 78, 100, BASE .. "aliendlc11_warning_beep.wav")
