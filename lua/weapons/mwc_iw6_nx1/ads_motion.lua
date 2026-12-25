AddCSLuaFile()

local function key(x, y, z, pitch, yaw, roll, progress)
    return {Pos = Vector(x, y, z), Angles = Angle(pitch, yaw, roll), Progress = progress}
end

SWEP.AdsMotions = {
    Default = {
        In = {
            key(0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0),
            key(-2.1, -2.75, 0.68, 1.5, 0.8, -3.2, 0.5),
            key(-4.2, -5.5, 1.35, 0.0, 0.0, 0.0, 1.0)
        },
        Out = {
            key(-4.2, -5.5, 1.35, 0.0, 0.0, 0.0, 1.0000),
            key(-2.1, -2.75, 0.68, 1.2, 0.6, -2.6, 0.5000),
            key(0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0000)
        }
    }
}
