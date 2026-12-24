AddCSLuaFile()

local BASE = "mwc/ghosts/nx1/"

local function add(name, ch, vol, lvl, pitch, snd)
    sound.Add({
        name = "mwc_ghosts_nx1." .. name,
        channel = ch,
        volume = vol,
        level = lvl,
        pitch = pitch,
        sound = snd
    })
end

add("fire_small", CHAN_WEAPON, 1.0, 140, {98, 102}, BASE .. "weap_cortex_fire_plr_lyr1.wav")
add("fire_small_layer", CHAN_STATIC, 0.9, 130, {98, 102}, BASE .. "weap_cortex_fire_plr_lyr2.wav")
add("fire_small_lfe", CHAN_AUTO, 0.85, 130, 100, BASE .. "weap_cortex_fire_plr_lfe.wav")
add("fire_small_spin", CHAN_AUTO, 0.8, 85, 100, BASE .. "weap_cortex_fire_plr_spin.wav")

add("fire_big", CHAN_WEAPON, 1.0, 145, {97, 103}, BASE .. "weap_cortex_firebig_plr_lyr2.wav")
add("fire_big_lfe", CHAN_AUTO, 1.0, 140, 100, BASE .. "weap_cortex_firebig_plr_lfe.wav")

add("charge_up", CHAN_AUTO, 0.85, 80, 100, BASE .. "weap_cortex_charge_plr.wav")
add("charge_down", CHAN_AUTO, 0.8, 80, 100, BASE .. "weap_cortex_charge_down_plr.wav")

add("proj_small_lp", CHAN_STATIC, 0.75, 82, 100, BASE .. "weap_cortex_proj_lp.wav")
add("proj_big_lp", CHAN_STATIC, 0.9, 95, 100, BASE .. "weap_cortex_proj_big_lp.wav")

add("impact_small", CHAN_STATIC, 0.95, 105, {96, 104}, BASE .. "weap_cortex_imp_sm.wav")
add("impact_big", CHAN_STATIC, 1.0, 125, {96, 104}, BASE .. "weap_cortex_imp_big.wav")

add("first_raise", CHAN_AUTO, 0.9, 75, 100, BASE .. "weap_cortex_first_raise.wav")
add("no_ammo", CHAN_AUTO, 0.85, 75, 100, BASE .. "weap_cortex_no_ammo.wav")

add("npc_fire_small", CHAN_WEAPON, 1.0, 140, {97, 103}, {BASE .. "weap_cortex_npc_fire_close.wav", BASE .. "weap_cortex_npc_fire_med.wav"})
add("npc_fire_big", CHAN_WEAPON, 1.0, 145, {97, 103}, {BASE .. "weap_cortex_big_npc_fire_close.wav", BASE .. "weap_cortex_big_npc_fire_med.wav"})
