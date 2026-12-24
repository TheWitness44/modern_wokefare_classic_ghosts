AddCSLuaFile()

local FIRE = CHAN_USER_BASE + 10

local function add(name, channel, volume, level, pitch, path)
    sound.Add({name = name, channel = channel, volume = volume, level = level, pitch = pitch, sound = path})
end

local function variants(path, count, extension)
    local files = {}
    for i = 0, count - 1 do
        files[#files + 1] = path .. "_" .. i .. "." .. (extension or "wav")
    end
    return files
end

local function foley(prefix, folder, volume, level, names)
    for _, name in ipairs(names) do
        add(prefix .. name, CHAN_STATIC, volume, level, 100, folder .. name .. ".wav")
    end
end

for class, s in pairs({
    ar = {"weap_arsilenced_slst_01", 0.155, {90, 100}, "weap_arsilenced_mech_01", 0.275, {90, 100}},
    smg = {"weap_krisssup_slst_01", 0.145, {90, 100}, "weap_krisssup_mech_01", 0.315, {95, 105}},
    lmg = {"wpnfire_lmg_silenced_plyr", 0.2475, {100, 105}, "weap_krisssup_mech_01", 0.445, {95, 105}},
    dmr = {"weap_imbel_sup_rlst_03c5b", 0.295, {95, 105}, "weap_imbel_sup_mech_01", 0.475, {95, 105}},
    sniper = {"weap_snipersilenced_rlst_01b", 0.425, {75, 85}, "weap_snipersilenced_mech_01i", 0.425, {95, 105}},
    shotgun = {"weap_shotgunsilenced_slst_17", 0.274, {90, 100}, "weap_bren_mech_01b", 0.175, {95, 105}},
    pistol = {"weap_p226sup_rlst_01c2", 0.385, {95, 105}, "weap_p226sup_mecht_01b", 0.315, {95, 105}},
    maverick = {"weap_dlcar_sup_slst_01", 0.225, {90, 100}, "weap_imbel_sup_mech_01", 0.475, {95, 105}},
    ripper = {"weap_dlcweap02_silencer_slst_06", 0.375, {90, 100}, "weap_dlcweap02_silencer_mech_05", 0.40, {115, 125}},
    maverick_a2 = {"weap_dlcar_sup_slst_01", 0.275, {90, 100}, "weap_snipersilenced_mech_01i", 0.475, {95, 105}}
}) do
    add("mwc_ghosts_attachment.silenced_" .. class, CHAN_WEAPON, s[2], 95, s[3], "mwc/ghosts/attachments/" .. s[1] .. ".wav")
    add("mwc_ghosts_attachment.mechanical_" .. class, CHAN_STATIC, s[5], 75, s[6], "mwc/ghosts/attachments/" .. s[4] .. ".wav")
end

add("mwc_ghosts_ia2.fire", CHAN_WEAPON, 1, 140, {80, 90}, "mwc/ghosts/ia2/fire.wav")
add("mwc_ghosts_ia2.mechanical", CHAN_STATIC, 0.6, 75, {85, 95}, "mwc/ghosts/ia2/mechanical.wav")
foley("mwc_ghosts_ia2.", "mwc/ghosts/ia2/", 0.75, 75, {"magout", "magin", "chamber", "lift", "end", "finder_up"})

add("mwc_ghosts_l115.fire", CHAN_WEAPON, 0.625, 140, {90, 100}, "mwc/ghosts/l115/fire.wav")
add("mwc_ghosts_l115.mechanical", CHAN_STATIC, 0.325, 75, {110, 120}, "mwc/ghosts/l115/mechanical.wav")
foley("mwc_ghosts_l115.", "mwc/ghosts/l115/", 0.2386, 75, {"boltopen", "boltclose", "stock"})
foley("mwc_ghosts_l115.", "mwc/ghosts/l115/", 0.221, 75, {"clipin", "clipout", "lift", "end"})

add("mwc_ghosts_ripper.fire", CHAN_WEAPON, 1, 140, {100, 115}, "mwc/ghosts/ripper/fire.wav")
add("mwc_ghosts_ripper.mechanical", CHAN_STATIC, 0.6, 75, {90, 100}, "mwc/ghosts/ripper/mechanical.wav")
foley("mwc_ghosts_ripper.", "mwc/ghosts/ripper/", 0.75, 75, {
    "lift", "chamber_start", "magout", "maghit", "magin", "chamber_end", "end", "sight_up", "sight_down"
})

add("mwc_ghosts_honeybadger.fire", CHAN_WEAPON, 0.325, 140, {105, 115}, "mwc/ghosts/honeybadger/fire.wav")
add("mwc_ghosts_honeybadger.mechanical", CHAN_STATIC, 0.3, 75, {105, 115}, "mwc/ghosts/honeybadger/mechanical.wav")
foley("mwc_ghosts_honeybadger.", "mwc/ghosts/honeybadger/", 0.221, 75,
    {"lift", "stock", "grab", "end", "kriss_chamber"})
foley("mwc_ghosts_honeybadger.", "mwc/ghosts/honeybadger/", 0.2562, 75, {"clipout", "chamber"})
foley("mwc_ghosts_honeybadger.", "mwc/ghosts/honeybadger/", 0.2738, 75, {"clipin"})

local ATTACHMENTS = "mwc/ghosts/attachments/"
add("mwc_ghosts_attachment.gl_fire", CHAN_WEAPON, 0.3536, 140, 100, ATTACHMENTS .. "weap_mk32_slst_04.wav")
add("mwc_ghosts_attachment.shotgun_fire", CHAN_WEAPON, 0.325, 140, {105, 115},
    ATTACHMENTS .. "weap_12gauge_slst_04b.wav")
add("mwc_ghosts_attachment.shotgun_mechanical", CHAN_STATIC, 0.545, 75, {95, 105},
    ATTACHMENTS .. "weap_shotgun_mech_04b.wav")
for name, file in pairs({
    gl_lift = "wpfoly_grenattach_reload_lift_v1", gl_roundin = "wpfoly_grenattach_reload_roundin_v1",
    gl_end = "wpfoly_grenattach_reload_end_v1",
    shotgun_lift = "wpfoly_shotattach_reload_lift_v2", shotgun_clipout = "wpfoly_shotattach_reload_clipout_v2",
    shotgun_clipin = "wpfoly_shotattach_reload_clipin_v2", shotgun_hit = "wpfoly_shotattach_reload_hit_v2",
    shotgun_end = "wpfoly_shotattach_reload_end_v2"
}) do
    add("mwc_ghosts_attachment." .. name, CHAN_STATIC, 0.221, 75, 100, ATTACHMENTS .. file .. ".wav")
end
add("mwc_ghosts_attachment.thermal_toggle_on", CHAN_STATIC, 0.2034, 75, 100,
    ATTACHMENTS .. "wpfoly_thermal_toggle_on.wav")
add("mwc_ghosts_attachment.thermal_toggle_off", CHAN_STATIC, 0.2034, 75, 100,
    ATTACHMENTS .. "wpfoly_thermal_toggle_off_v2.wav")
add("mwc_ghosts_attachment.strobe_on", CHAN_STATIC, 0.1254, 75, 100, ATTACHMENTS .. "crnd_weapon_strobe_on.wav")
add("mwc_ghosts_attachment.strobe_off", CHAN_STATIC, 0.1254, 75, 100, ATTACHMENTS .. "crnd_weapon_strobe_off.wav")
add("mwc_ghosts_attachment.hybrid_toggle_on", CHAN_STATIC, 0.2034, 75, 100, ATTACHMENTS .. "wpfoly_hybrid_toggle_on.wav")
add("mwc_ghosts_attachment.hybrid_toggle_off", CHAN_STATIC, 0.2034, 75, 100, ATTACHMENTS .. "wpfoly_hybrid_toggle_off_v2.wav")
add("mwc_ghosts_attachment.tracker_open", CHAN_STATIC, 0.2034, 75, 100, ATTACHMENTS .. "wpfoly_tracker_open_v1.wav")
add("mwc_ghosts_attachment.tracker_close", CHAN_STATIC, 0.2034, 75, 100, ATTACHMENTS .. "wpfoly_tracker_close_v1.wav")
