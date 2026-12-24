AddCSLuaFile()

if SERVER then return end

NX1GameFX = NX1GameFX or {}
local FX = NX1GameFX
FX.Parts = FX.Parts or {}
FX.Trails = FX.Trails or {}
FX.Lights = FX.Lights or {}

local GRAVITY = 800

local mats = {}
local function GetMat(name)
    local m = mats[name]
    if not m then
        m = Material("mwc/ghosts_nx1_fx/game/" .. name)
        mats[name] = m
    end
    return m
end
FX.GetMat = GetMat

local function Sample(keys, f, r)
    local n = #keys
    if n == 1 then return keys[1][1] + (keys[1][2] or 0) * r end
    local x = math.Clamp(f, 0, 1) * (n - 1)
    local i = math.floor(x)
    if i >= n - 1 then return keys[n][1] + (keys[n][2] or 0) * r end
    local a, b = keys[i + 1], keys[i + 2]
    return Lerp(x - i, a[1] + (a[2] or 0) * r, b[1] + (b[2] or 0) * r)
end

local function Chan(k, c, r)
    local w = k[c + 4]
    if w then return k[c] + (w - k[c]) * r end
    return k[c]
end

local function SampleColor(keys, f, r)
    local n = #keys
    local x = math.Clamp(f, 0, 1) * (n - 1)
    local i = math.min(math.floor(x), n - 1)
    local t = x - i
    local a, b = keys[i + 1], keys[math.min(i + 2, n)]
    return Lerp(t, Chan(a, 1, r), Chan(b, 1, r)), Lerp(t, Chan(a, 2, r), Chan(b, 2, r)),
        Lerp(t, Chan(a, 3, r), Chan(b, 3, r)), Lerp(t, Chan(a, 4, r), Chan(b, 4, r))
end

local function RandUnit()
    local v = VectorRand()
    if v:LengthSqr() < 0.0001 then v = Vector(1, 0, 0) end
    v:Normalize()
    return v
end

local function Rand2(t)
    if not t then return 0 end
    return t[1] + (t[2] or 0) * math.random()
end

function FX.Axes(forward)
    local f = Vector(forward)
    if f:LengthSqr() < 0.0001 then f = Vector(0, 0, 1) end
    f:Normalize()
    local a = f:Angle()
    return {f = f, r = a:Right(), u = a:Up()}
end

local function CamOK(d, pos)
    local rg = d.range
    if not rg then return true end
    local dist = EyePos():Distance(pos)
    return dist >= rg[1] and (rg[2] <= 0 or dist <= rg[2])
end

function FX.Spawn(d, origin, ax, born, anchor)
    if d.kind == "light" then
        local life = math.max(0.03, Rand2(d.life) / 1000)
        local lpos = origin + ax.f * 4
        local idx = #FX.Lights + 1
        FX.Lights[idx] = {d = d, pos = lpos, born = born, life = life}
        local now = CurTime()
        if born <= now then
            local dl = DynamicLight(d.id + idx)
            if dl then
                local r, g, b = SampleColor(d.col, 0, 0)
                dl.pos = lpos
                dl.r = math.min(255, r * 255)
                dl.g = math.min(255, g * 255)
                dl.b = math.min(255, b * 255)
                dl.brightness = d.scale or 1
                dl.Decay = 1000 / math.max(0.05, life)
                dl.Size = d.radius
                dl.DieTime = now + math.max(0.06, life)
            end
        end
        return
    end

    local rel = d.rel and IsValid(anchor)
    local pos = rel and Vector(0, 0, 0) or Vector(origin)
    local offDir
    local off = d.off
    if off then
        local rad = Rand2(off.radius)
        if off.shape == "cylinder" then
            local ang = math.Rand(0, 2 * math.pi)
            offDir = ax.r * math.cos(ang) + ax.u * math.sin(ang)
        else
            offDir = RandUnit()
        end
        pos = pos + offDir * rad + ax.f * Rand2(off.height)
    end

    local p = {
        d = d,
        born = born,
        life = math.max(0.001, Rand2(d.life) / 1000),
        rs = math.random(),
        rc = math.random(),
        rot = Rand2(d.rot),
        ax = ax,
        anchor = rel and anchor or nil,
        grav = type(d.grav) == "table" and Rand2(d.grav) or d.grav,
    }

    local v0, v1 = Vector(0, 0, 0), Vector(0, 0, 0)
    if d.wvel then
        local b, rg = d.wvel[1], d.wvel[2]
        v0 = Vector(b[1] + rg[1] * math.random(), b[2] + rg[2] * math.random(), b[3] + rg[3] * math.random()) * 1000
        v1 = v0
    end
    if d.lvel then
        local x = (d.runOffset and offDir) or ax.f
        local xr = x:Angle():Right()
        local l0, l1 = d.lvel[1], d.lvel[2] or d.lvel[1]
        local rv = d.lvelRand and math.random() or 0
        local r0 = d.lvelRand and (d.lvelRand[1] * rv) or 0
        local r1 = d.lvelRand and ((d.lvelRand[2] or d.lvelRand[1]) * rv) or 0
        v0 = v0 + (x * (l0[1] + r0) + xr * l0[2] + ax.f * l0[3]) * 1000
        v1 = v1 + (x * (l1[1] + r1) + xr * l1[2] + ax.f * l1[3]) * 1000
    end
    p.pos0, p.v0, p.v1 = pos, v0, v1
    p.dir = (v0:LengthSqr() > 0.01 and v0:GetNormalized()) or offDir or ax.f

    local g = d.grid
    if g and g[3] > 1 and g[5] then
        p.frame0 = math.random(0, g[3] - 1)
    else
        p.frame0 = 0
    end

    FX.Parts[#FX.Parts + 1] = p
end

function FX.Loop(state, defs, origin, ax, now, move, anchor)
    state.t0 = state.t0 or now
    for i, d in ipairs(defs) do
        if d.kind ~= "trail" then
            local nxt = state[i] or (state.t0 + Rand2(d.delay) / 1000)
            if now - nxt > 0.25 then nxt = now - 0.25 end
            local step = d.every / 1000
            while nxt <= now do
                local at = origin
                if move and not d.rel then at = origin - move * (now - nxt) end
                if CamOK(d, at) then FX.Spawn(d, at, ax, nxt, anchor) end
                nxt = nxt + step
            end
            state[i] = nxt
        end
    end
end

function FX.Burst(defs, origin, ax, t0)
    for _, d in ipairs(defs) do
        if d.kind ~= "trail" and CamOK(d, origin) then
            local delay = Rand2(d.delay) / 1000
            local count = d.count or 1
            if d.countRand then count = count + math.random(0, d.countRand) end
            local step = (d.every or 0) / 1000
            for k = 0, count - 1 do
                FX.Spawn(d, origin, ax, t0 + delay + k * step)
            end
        end
    end
end

function FX.NewTrail(d, anchor)
    local t = {d = d, pts = {}, alive = true, r = math.random(), anchor = anchor}
    FX.Trails[#FX.Trails + 1] = t
    return t
end

function FX.TrailUpdate(t, pos, now)
    t.head = pos
    local last = t.pts[#t.pts]
    if not last or now - last.born >= t.d.every / 1000 then
        t.pts[#t.pts + 1] = {pos = Vector(pos), born = now, r = t.r}
    end
end

function FX.TrailStop(t)
    t.alive = false
    t.head = nil
    t.anchor = nil
end

local function PosAt(p, age)
    local acc = (p.v1 - p.v0) / p.life
    local pos = p.pos0 + p.v0 * age + acc * (0.5 * age * age)
    local g = p.grav
    if g then pos.z = pos.z - g * GRAVITY * 0.5 * age * age end
    if p.anchor then pos = p.anchor:GetPos() + pos end
    return pos, p.v0 + acc * age
end

local function FrameUV(p, age)
    local g = p.d.grid
    if not g or g[3] <= 1 then return 0, 0, 1, 1 end
    local frame = p.frame0
    if g[4] > 0 then frame = frame + math.floor(age * g[4]) end
    frame = frame % g[3]
    local cols, rows = g[1], g[2]
    local cx, cy = frame % cols, math.floor(frame / cols)
    return cx / cols, cy / rows, (cx + 1) / cols, (cy + 1) / rows
end

local function Vert(pos, u, v, r, g, b, a)
    mesh.Position(pos)
    mesh.TexCoord(0, u, v)
    mesh.Color(r, g, b, a)
    mesh.AdvanceVertex()
end

local function DrawPart(p, now, eye, camR, camU)
    local d = p.d
    local age = now - p.born
    local f = age / p.life
    local pos, vel = PosAt(p, age)

    local cr, cg, cb, ca = SampleColor(d.col, f, p.rc)
    local h = (d.hdr or 1) * 255
    cr, cg, cb = math.min(255, cr * h), math.min(255, cg * h), math.min(255, cb * h)
    ca = math.Clamp(ca, 0, 1)
    local toEye = eye - pos
    local dist = toEye:Length()
    if d.fade then
        ca = ca * math.Clamp((dist - d.fade[1]) / d.fade[2], 0, 1)
    end
    local es = 1
    if d.eye and dist > 1 then
        local k = math.min(d.eye, dist * 0.5)
        pos = pos + toEye * (k / dist)
        es = (dist - k) / dist
    end
    ca = ca * 255
    local u0, v0, u1, v1 = FrameUV(p, age)

    if d.kind == "tail" then
        local w = Sample(d.size, f, p.rs) * es
        local len = Sample(d.len, f, p.rs) * es
        local dir = vel
        if dir:LengthSqr() < 0.01 then dir = p.dir else dir = dir:GetNormalized() end
        local side = dir:Cross(toEye)
        if side:LengthSqr() < 0.0001 then side = camR else side:Normalize() end
        side = side * w
        local back = pos - dir * len
        Vert(pos + side, u0, v0, cr, cg, cb, ca)
        Vert(pos - side, u1, v0, cr, cg, cb, ca)
        Vert(back - side, u1, v1, cr, cg, cb, ca)
        Vert(back + side, u0, v1, cr, cg, cb, ca)
        return
    end

    local sw = Sample(d.size, f, p.rs) * es
    local sh = d.sizeH and Sample(d.sizeH, f, p.rs) * es or sw
    local rot = p.rot + (d.spin or 0) * age
    local c, s = math.cos(rot), math.sin(rot)
    local R, U
    if d.kind == "oriented" then
        R, U = p.ax.r, p.ax.u
    else
        R, U = camR, camU
    end
    local rx = R * (c * sw) + U * (s * sw)
    local ux = U * (c * sh) - R * (s * sh)
    Vert(pos - rx + ux, u0, v0, cr, cg, cb, ca)
    Vert(pos + rx + ux, u1, v0, cr, cg, cb, ca)
    Vert(pos + rx - ux, u1, v1, cr, cg, cb, ca)
    Vert(pos - rx - ux, u0, v1, cr, cg, cb, ca)
end

local function DrawTrail(t, now, eye, camR)
    local d = t.d
    local life = d.life[1] / 1000
    local pts = t.pts
    while pts[1] and now - pts[1].born >= life do table.remove(pts, 1) end
    local head = (t.alive and IsValid(t.anchor) and not t.anchor:GetNoDraw()) and t.anchor:GetPos() or t.head
    local n = #pts + (head and 1 or 0)
    if n < 2 then return end

    render.SetMaterial(GetMat(d.mat))

    if d.meshTrail then
        local nodes = {}
        local dist = 0
        local prev
        local function push(pos, age)
            local f = math.Clamp(age / life, 0, 1)
            local w = Sample(d.size, f, t.r) * (d.widthScale or 1) * 0.5
            local cr, cg, cb, ca = SampleColor(d.col, f, t.r)
            local hd = (d.hdr or 1) * 255
            if d.hdrKeys then hd = Sample(d.hdrKeys, f, 0) * 255 end
            if d.drift then pos = pos + d.drift * age end
            if prev then dist = dist + pos:Distance(prev) end
            prev = pos
            nodes[#nodes + 1] = {
                pos = pos,
                w = w,
                u = dist / d.tile,
                r = math.min(255, cr * hd),
                g = math.min(255, cg * hd),
                b = math.min(255, cb * hd),
                a = math.Clamp(ca, 0, 1) * 255,
            }
        end
        for i = 1, #pts do
            push(pts[i].pos, now - pts[i].born)
        end
        if head then push(head, 0) end

        local count = #nodes
        if count < 2 then return end
        local sides = {}
        for i = 1, count do
            local pPrev = nodes[math.max(1, i - 1)].pos
            local pNext = nodes[math.min(count, i + 1)].pos
            local dir = pNext - pPrev
            if dir:LengthSqr() < 0.0001 then dir = Vector(1, 0, 0) else dir:Normalize() end
            local side = dir:Cross(eye - nodes[i].pos)
            if side:LengthSqr() < 0.0001 then side = camR else side:Normalize() end
            sides[i] = side * nodes[i].w
        end

        mesh.Begin(MATERIAL_QUADS, count - 1)
        for i = 1, count - 1 do
            local a, b = nodes[i], nodes[i + 1]
            local sa, sb = sides[i], sides[i + 1]
            Vert(a.pos - sa, a.u, 0, a.r, a.g, a.b, a.a)
            Vert(b.pos - sb, b.u, 0, b.r, b.g, b.b, b.a)
            Vert(b.pos + sb, b.u, 1, b.r, b.g, b.b, b.a)
            Vert(a.pos + sa, a.u, 1, a.r, a.g, a.b, a.a)
        end
        mesh.End()
        return
    end

    render.StartBeam(n)
    local dist = 0
    local prev
    local function add(pos, age, r)
        local f = age / life
        local w = Sample(d.size, f, r) * 2
        local cr, cg, cb, ca = SampleColor(d.col, f, r)
        local hd = (d.hdr or 1) * 255
        if d.hdrKeys then hd = Sample(d.hdrKeys, f, 0) * 255 end
        if d.drift then pos = pos + d.drift * age end
        if prev then dist = dist + pos:Distance(prev) end
        prev = pos
        render.AddBeam(pos, w, dist / d.tile, Color(math.min(255, cr * hd), math.min(255, cg * hd),
            math.min(255, cb * hd), math.Clamp(ca, 0, 1) * 255))
    end
    for i = 1, #pts do
        add(pts[i].pos, now - pts[i].born, pts[i].r)
    end
    if head then add(head, 0, t.r) end
    render.EndBeam()
end

hook.Add("PostDrawTranslucentRenderables", "NX1GameFX_Draw", function(depth, sky)
    if depth or sky then return end
    local now = CurTime()
    local eye = EyePos()
    local ea = EyeAngles()
    local camR, camU = ea:Right(), ea:Up()

    local parts = FX.Parts
    local buckets = {}
    for i = #parts, 1, -1 do
        local p = parts[i]
        local age = now - p.born
        if age >= p.life or (p.anchor and (not IsValid(p.anchor) or p.anchor:GetNoDraw())) then
            parts[i] = parts[#parts]
            parts[#parts] = nil
        elseif age >= 0 then
            local m = p.d.mat
            local b = buckets[m]
            if not b then
                b = {}
                buckets[m] = b
            end
            b[#b + 1] = p
        end
    end

    for name, list in pairs(buckets) do
        render.SetMaterial(GetMat(name))
        mesh.Begin(MATERIAL_QUADS, #list)
        for _, p in ipairs(list) do
            DrawPart(p, now, eye, camR, camU)
        end
        mesh.End()
    end

    local trails = FX.Trails
    for i = #trails, 1, -1 do
        local t = trails[i]
        DrawTrail(t, now, eye, camR)
        if not t.alive and #t.pts == 0 then table.remove(trails, i) end
    end
end)

hook.Add("Think", "NX1GameFX_Lights", function()
    local lights = FX.Lights
    if #lights == 0 then return end
    local now = CurTime()
    for i = #lights, 1, -1 do
        local l = lights[i]
        local age = now - l.born
        if age >= l.life then
            table.remove(lights, i)
        elseif age >= 0 then
            local d = l.d
            local dl = DynamicLight(d.id + i)
            if dl then
                local r, g, b = SampleColor(d.col, age / l.life, 0)
                dl.pos = l.pos
                dl.r = math.min(255, r * 255)
                dl.g = math.min(255, g * 255)
                dl.b = math.min(255, b * 255)
                dl.brightness = d.scale or 1
                dl.Decay = 0
                dl.Size = d.radius
                dl.DieTime = now + 0.05
            end
        end
    end
end)

local BOLT_VEL = {{0.25, 0.25, 0.25}, {-0.5, -0.5, -0.5}}
local WARM_FADE = {{1, 0.978, 0.833, 1}, {1, 1, 1, 0}}

FX.TRAIL_BIG = {
    {kind = "billboard", mat = "blobby_soft", every = 55, delay = {50, 0}, life = {160, 25}, rot = {0, 3.142},
        fade = {50, 150}, eye = 10, size = {{82.5, -82.5}, {0, 47.143}},
        col = {{0.195, 0.688, 0.898, 1}, {0.918, 0.965, 1, 0}}},
    {kind = "tail", mat = "bolt_4f_blue", grid = {4, 1, 4, 24}, every = 900, delay = {50, 0}, life = {150, 50},
        wvel = BOLT_VEL, size = {{47.5, -37.321}, {47.5, 0}}, len = {{0, 0}, {250, -95.779}}, col = WARM_FADE},
    {kind = "billboard", mat = "queen_bubble", grid = {2, 1, 2, 0, true}, every = 60, life = {260, 0},
        range = {80, 4920}, fade = {50, 150}, rot = {0, 6.283}, size = {{49.643, 0}, {55, 0}},
        col = {{0.73, 0.859, 1, 0.947}, {0.918, 0.965, 1, 0}}},
    {kind = "billboard", mat = "nx1_center", every = 5, life = {10, 0}, range = {0, 5850}, rot = {0, 6.283},
        eye = 50, size = {{48.377, 0}, {50, 0}},
        col = {{1, 1, 1, 1, 0.441, 0.441, 0.441, 1}, {0.475, 0.475, 0.475, 1, 1, 1, 1, 1}}},
    {kind = "tail", mat = "pcrunch", grid = {2, 2, 4, 24}, every = 20, delay = {50, 0}, life = {150, 50},
        wvel = BOLT_VEL, size = {{30, -23.571}, {0, 30}}, len = {{30, -23.571}, {0, 30}},
        col = {{1, 0.978, 0.833, 0, 1, 0.978, 0.833, 1}, {1, 1, 1, 0}}},
    {kind = "billboard", mat = "lightning_ring", every = 40, delay = {50, 0}, life = {35, 0}, range = {100, 4900},
        fade = {50, 150}, rot = {0, 6.283}, eye = 100, size = {{48.5, 0}, {48.5, -0.945}},
        col = {{0.807, 0.898, 0.969, 1}, {0, 0, 0, 1}}},
    {kind = "trail", mat = "smoke_trail01", every = 400, life = {1800, 0}, tile = 560,
        size = {{53.571}, {61.719}, {68.989}, {71.163}, {73.337}, {74.87}, {74.318}, {73.766}, {73.214}, {72.662},
            {72.11}, {71.558}, {71.006}, {70.455}, {69.903}, {69.351}, {68.799}, {68.247}, {67.695}},
        col = {{0.532, 0.794, 1, 0}, {0.557, 0.805, 1, 0.669}, {0.582, 0.817, 1, 0.747}, {0.607, 0.828, 1, 0.664},
            {0.632, 0.839, 1, 0.581}, {0.657, 0.851, 1, 0.498}, {0.683, 0.862, 1, 0.415}, {0.708, 0.873, 1, 0.333},
            {0.734, 0.885, 1, 0.25}, {0.76, 0.896, 1, 0.167}, {0.786, 0.908, 1, 0.11}, {0.812, 0.919, 1, 0.096},
            {0.839, 0.931, 1, 0.082}, {0.865, 0.942, 1, 0.069}, {0.892, 0.954, 1, 0.055}, {0.919, 0.965, 1, 0.041},
            {0.946, 0.977, 1, 0.027}, {0.973, 0.988, 1, 0.014}, {1, 1, 1, 0}}},
    {kind = "tail", mat = "bolt_4f_blue", grid = {4, 1, 4, 24}, every = 20, delay = {50, 0}, life = {150, 50},
        wvel = BOLT_VEL, size = {{37.5, -29.464}, {37.5, 0}}, len = {{0, 0}, {50, -19.156}}, col = WARM_FADE},
}

FX.TRAIL_SMALL = {
    {kind = "billboard", mat = "lensflare_lowres", rel = true, every = 55, delay = {50, 0}, life = {160, 25},
        rot = {0, 3.142}, fade = {50, 150}, eye = 80, size = {{0, 0}, {0, 128.572}},
        col = {{0.959, 0.947, 1, 1}, {0.918, 0.965, 1, 0}}},
    {kind = "billboard", mat = "blobby_soft", rel = true, every = 70, life = {200, 0}, rot = {0, 3.142},
        size = {{0, 0}, {47.922, 0}, {0, 0}},
        col = {{0.92, 0.978, 0.996, 1}, {0.469, 0.53, 0.998, 1}, {0.087, 0.142, 1, 0}}},
    {kind = "trail", mat = "bolt_trail", meshTrail = true, widthScale = 1, every = 1, life = {200, 0}, tile = 600,
        drift = Vector(2.5, 2.5, 10), size = {{60, -60}, {22.265, 11.255}, {15.195, 30}},
        hdrKeys = {{1.005}, {1.711}, {0.976}},
        col = {{0.991, 0.916, 1, 0}, {0.552, 0.855, 1, 0.647}, {0.169, 0.794, 1, 0}}},
    {kind = "billboard", mat = "blobby_soft", rel = true, every = 50, delay = {50, 0}, life = {500, 0},
        range = {100, 4900}, fade = {50, 150}, rot = {0, 3.142}, size = {{100, 0}},
        col = {{0.202, 0.491, 0.941, 0}, {0.154, 0.361, 0.681, 0.484}, {0.109, 0.238, 0.437, 0.323},
            {0.067, 0.126, 0.214, 0.161}, {0, 0, 0, 0}}},
    {kind = "billboard", mat = "lensflare_lowres", rel = true, every = 70, life = {150, 0}, rot = {0, 6.283},
        eye = 20, size = {{25, 0}, {0, 0}}, col = {{0.301, 0.756, 0.916, 1}, {0.087, 0.142, 1, 0}}},
}

local EXP_SPARK_VEL = {{1.0, 0, 0.1}, {0.157, 0, 0.014}}
local EXP_SPARK_COL = {{0.769, 0.925, 1, 1}, {0.71, 0.901, 0.986, 1}, {0.628, 0.843, 0.932, 1}, {0, 0, 0, 1}}
local function ExpBits(count, delay)
    return {kind = "tail", mat = "pcrunch", grid = {2, 2, 4, 0, true}, count = count, delay = {delay, 0},
        life = {200, 200}, range = {0, 2000}, off = {shape = "sphere", radius = {100, 150}, height = {-20, 0}},
        runOffset = true, lvel = EXP_SPARK_VEL, size = {{0}, {20.059}, {9.108}, {0}},
        len = {{0}, {130.029}, {65.015}, {0}}, col = EXP_SPARK_COL}
end
local RING_FADE = {{1, 1, 1, 1}, {0.988, 0.998, 1, 0.75}, {0.976, 0.996, 1, 0.5}, {0.963, 0.993, 1, 0.25},
    {0.951, 0.991, 1, 0}}

FX.EXP_BIG = {
    {kind = "billboard", mat = "lightning_curve", grid = {4, 1, 4, 0, true}, every = 30, count = 8,
        life = {100, 100}, range = {100, 4900}, fade = {50, 150}, rot = {0, 6.283},
        size = {{46.753, 153.247}, {0, 196.104}}, sizeH = {{0, 0}, {250, 0}},
        col = {{1, 1, 1, 1}, {0.951, 0.991, 1, 0}}},
    {kind = "billboard", mat = "lightning_ring", every = 40, count = 2, life = {500, 0}, range = {100, 4900},
        fade = {50, 150}, rot = {0, 6.283}, size = {{135.714}, {190}, {178.453}, {89.227}, {0}}, col = RING_FADE},
    {kind = "light", id = 6100, delay = {500, 0}, life = {60, 0}, radius = 750, scale = 3,
        col = {{0.389, 0.808, 0.992, 1}, {0, 0, 0, 0}}},
    {kind = "oriented", mat = "cortex_blast_center", count = 5, delay = {490, 0}, life = {450, 200},
        off = {shape = "cylinder", radius = {0, 1}, height = {0, 0.3}}, runOffset = true,
        lvel = {{1.015, 0, 0}, {1.015, 0, 0}}, rot = {0, 6.283},
        size = {{0}, {120}, {240}, {360}, {480}, {600}},
        col = {{0.906, 0.953, 1, 1}, {0.803, 0.881, 1, 1}, {0.519, 0.674, 0.865, 1}, {0.362, 0.526, 0.68, 1},
            {0.084, 0.12, 0.146, 1}, {0, 0, 0, 1}}},
    {kind = "oriented", mat = "cortex_blast_center_noise", count = 5, delay = {500, 0}, life = {400, 200},
        off = {shape = "cylinder", radius = {0, 1}, height = {0, 0.3}}, runOffset = true,
        lvel = {{1.015, 0, 0}, {1.015, 0, 0}}, rot = {0, 6.283},
        size = {{0, 0}, {145, -48.02}, {290, -96.039}, {435, -144.059}, {580, -192.078}, {725, -240.098}},
        col = {{0.906, 0.953, 1, 1}, {0.859, 0.931, 1, 1}, {0.704, 0.787, 0.865, 1}, {0.524, 0.605, 0.68, 1},
            {0.102, 0.128, 0.146, 1}, {0, 0, 0, 1}}},
    {kind = "billboard", mat = "lensflare_stripe", delay = {500, 0}, life = {110, 0}, hdr = 2,
        size = {{0, 472.402}, {750, -277.598}}, col = {{0.512, 0.911, 1, 1}, {1, 1, 1, 1}}},
    {kind = "tail", mat = "spark_white_atlas", grid = {4, 2, 8, 0, true}, count = 20, delay = {500, 0},
        life = {250, 200}, range = {0, 2000}, off = {shape = "sphere", radius = {300, 200}, height = {-20, 0}},
        runOffset = true, lvel = EXP_SPARK_VEL, size = {{0}, {5}, {5}, {5}},
        len = {{0}, {271.297}, {44.342}, {0}}, col = EXP_SPARK_COL},
    ExpBits(10, 520),
    {kind = "billboard", mat = "queen_bubble", grid = {2, 1, 2, 0, true}, count = 3, delay = {500, 0},
        life = {260, 0}, range = {80, 4920}, fade = {50, 150}, rot = {0, 6.283}, size = {{0}, {379.1}, {450}},
        col = {{0.73, 0.859, 1, 0.947}, {0.823, 0.912, 1, 0.773}, {0.918, 0.965, 1, 0}}},
    ExpBits(3, 500),
    {kind = "billboard", mat = "nx1_center", count = 2, life = {500, 0}, range = {0, 5850}, rot = {0, 6.283},
        eye = 50, size = {{46.753}, {169.64}, {200}, {102.41}, {0}}, col = {{1, 1, 1, 1}}},
    {kind = "billboard", mat = "mist_a_lp", grid = {8, 4, 32, 32, true}, count = 16, countRand = 1,
        delay = {500, 0}, life = {1500, 0}, off = {shape = "sphere", radius = {70, 80}}, runOffset = true,
        lvel = {{0.042, 0, 0}, {0.013, 0, 0}},
        size = {{48.214, 13.149}, {143.739, -39.453}, {191.048, -43.84}, {208.152, -19.988}, {219.427, -15.599},
            {223.891, -13.006}, {224.446, -6.503}, {225, 0}},
        col = {{0.47, 0.592, 1, 1}, {0.508, 0.632, 1, 0.94}, {0.546, 0.672, 1, 0.644}, {0.584, 0.712, 1, 0.352},
            {0.623, 0.753, 1, 0.192}, {0.662, 0.794, 1, 0.099}, {0.701, 0.836, 1, 0.049}, {0.741, 0.878, 1, 0}}},
    {kind = "billboard", mat = "mist_a_lp", grid = {8, 4, 32, 32, true}, count = 8, countRand = 1,
        delay = {500, 0}, life = {250, 200}, off = {shape = "cylinder", radius = {0, 1}}, runOffset = true,
        lvel = {{1.062, 0, 0}, {0.046, 0, 0}}, rot = {0, 5.812}, grav = -0.03,
        size = {{0, 274.552}, {276.347, 322.944}, {552.693, 215.672}, {829.04, 0}},
        col = {{0.571, 0.752, 1, 1}, {0.334, 0.61, 0.9, 1}, {0.069, 0.168, 0.26, 1}, {0, 0, 0, 1}}},
    {kind = "billboard", mat = "lightning_ring", life = {500, 0}, range = {100, 4900}, fade = {50, 150},
        rot = {0, 6.283}, size = {{46.753}, {169.64}, {200}, {102.41}, {0}}, col = RING_FADE},
    {kind = "tail", mat = "bolt_4f_blue", grid = {4, 1, 4, 24}, count = 8, delay = {50, 0}, life = {150, 50},
        off = {shape = "sphere", radius = {50, 0}}, wvel = BOLT_VEL, size = {{60, -47.143}, {60, 0}},
        len = {{0, 0}, {300, -114.935}}, col = WARM_FADE},
}

FX.IMP_SMALL = {
    {kind = "billboard", mat = "impact_sparks", grid = {2, 2, 4, 0, true}, every = 20, count = 4,
        delay = {30, 30}, life = {60, 30}, rot = {0, 6.283}, hdr = 1.5,
        size = {{30.844, 1.623}, {125, -57.63}}, col = {{0.285, 0.73, 1, 1}, {0.248, 0.747, 1, 0}}},
    {kind = "tail", mat = "sparks_bokeh_atlas", grid = {4, 1, 4, 0, true}, every = 1, count = 32,
        delay = {0, 30}, life = {160, 100}, off = {shape = "sphere", radius = {0, 1}, height = {-0.5, 0}},
        runOffset = true, lvel = {{0.287, 0, 0}, {0.110, 0, 0}}, lvelRand = {0.274, 0.043},
        grav = {0.01, 0.01}, hdr = 3.0, size = {{1.5, 0}, {1.14, 0}, {0.78, 0}}, len = {{5, 0}, {5, 0}, {5, 0}},
        col = {{0, 0.095, 0.994, 1}, {0, 0.231, 0.997, 1}, {0, 0, 0, 1}}},
    {kind = "billboard", mat = "plasma_splash2", grid = {2, 2, 4, 0, true}, count = 2, life = {300, 40},
        rot = {-3.142, 6.283}, hdr = 1.5, lvel = {{0, 0, 0}, {0.019, 0, 0}}, grav = -0.01,
        size = {{0, 0}, {26.667, -9.004}, {53.333, -18.009}, {80, -27.013}},
        col = {{1, 1, 0.994, 0, 1, 1, 1, 0}, {0.936, 0.899, 0.947, 0.924, 1, 1, 1, 0.624},
            {0.872, 0.799, 0.901, 0.33, 1, 1, 1, 0.183}, {0.809, 0.702, 0.855, 0, 1, 1, 1, 0}}},
    {kind = "light", id = 6200, life = {30, 0}, radius = 150, scale = 5,
        col = {{0.389, 0.808, 0.992, 1}, {0, 0, 0, 0}}},
    {kind = "billboard", mat = "glow_streaks", life = {200, 0}, rot = {0, 6.283}, hdr = 2,
        size = {{0, 0}, {137.5, -50.893}, {275, -101.786}},
        col = {{0.702, 0.911, 1, 1}, {0.617, 0.843, 1, 1}, {0, 0, 0, 1}}},
    {kind = "billboard", mat = "smk_veiny", grid = {4, 4, 16, 30, true}, life = {1300, 0}, rot = {0, 6.283},
        hdr = 1.3, grav = -0.01,
        size = {{11.688}, {19.048}, {26.407}, {33.766}, {41.126}, {48.485}, {55.844}, {63.203}, {70.563}, {77.922},
            {85.281}, {92.641}, {100}},
        col = {{0.73, 0.911, 1, 1}, {0.752, 0.919, 1, 0.988}, {0.774, 0.926, 1, 0.773}, {0.796, 0.933, 1, 0.583},
            {0.818, 0.941, 1, 0.486}, {0.841, 0.948, 1, 0.389}, {0.863, 0.956, 1, 0.292}, {0.886, 0.963, 1, 0.239},
            {0.908, 0.97, 1, 0.192}, {0.931, 0.978, 1, 0.144}, {0.954, 0.985, 1, 0.096}, {0.977, 0.993, 1, 0.048},
            {1, 1, 1, 0}}},
    {kind = "billboard", mat = "lensflare_noring", life = {200, 0}, rot = {0, 6.283}, hdr = 2,
        size = {{0, 0}, {137.5, -50.893}, {275, -101.786}},
        col = {{0.724, 0.911, 1, 1}, {0.557, 0.812, 0.981, 1}, {0, 0, 0, 1}}},
}

FX.MUZZLE_VIEW = {
    {kind = "billboard", mat = "plasma_splash", grid = {2, 2, 4, 0, true}, count = 5, life = {120, 0},
        rot = {-3.142, 6.283}, size = {{0, 0}, {21.282, -13.88}},
        col = {{0.916, 0.925, 1, 1, 0.449, 0.863, 0.855, 1}, {1, 1, 1, 0, 0.718, 0.987, 0.982, 0}}},
}

FX.MUZZLE_WORLD = {
    {kind = "billboard", mat = "glow_hard_cloudy", life = {150, 0}, rot = {0, 6.283}, hdr = 1.6,
        size = {{23}, {25}}, col = {{0, 1, 1, 0.35}, {0, 1, 1, 0}}},
    {kind = "tail", mat = "bolt_4f_blue", grid = {4, 1, 4, 24}, count = 3, life = {100, 100},
        lvel = {{0.125, 0, 0}, {0.125, 0, 0}}, size = {{3}}, len = {{0, 25}}, col = {{1, 1, 1, 1}, {1, 1, 1, 0}}},
    {kind = "light", id = 6300, life = {150, 0}, radius = 128, scale = 2, col = {{0, 1, 1, 1}}},
}
