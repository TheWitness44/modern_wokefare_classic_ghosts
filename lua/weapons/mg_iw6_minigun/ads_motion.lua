AddCSLuaFile()

-- Ghosts viewmodel_minigun_ads_up / viewmodel_minigun_ads_down (iw6_minigun_mp).
-- Retail keys tag_ads at tx = +9.060688 cm (0, +3.3978, 0 at 0.375 viewmodel scale), bracing the gun forward.
local function key(x, y, z, pitch, yaw, roll, progress)
    return {Pos = Vector(x, y, z), Angles = Angle(pitch, yaw, roll), Progress = progress}
end

SWEP.AdsMotions = {
    Default = {
        In = {
            key(0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0.0000),
            key(0.0000, 3.3978, 0.0000, 0.0000, 0.0000, 0.0000, 1.0000)
        },
        Out = {
            key(0.0000, 3.3978, 0.0000, 0.0000, 0.0000, 0.0000, 1.0000),
            key(0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0.0000)
        }
    }
}
