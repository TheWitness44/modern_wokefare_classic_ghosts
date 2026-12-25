AddCSLuaFile()

local function key(x, y, z, pitch, yaw, roll, progress)
    return {Pos = Vector(x, y, z), Angles = Angle(pitch, yaw, roll), Progress = progress}
end

SWEP.AdsMotions = {
    Default = {
        In = {
            key(0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0.0000)
        },
        Out = {
            key(0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0.0000)
        }
    }
}
