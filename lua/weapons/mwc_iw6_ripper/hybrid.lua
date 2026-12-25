AddCSLuaFile()

local function BaseClass()
    return weapons.GetStored("mwc_base")
end

local function hasAnim(weapon, anim)
    return anim ~= nil and weapon:GetAnimation(weapon:GetTranslatedAnimIndex(anim)) ~= nil
end

function SWEP:SyncHybridAimMode()
    if not self:GetHybrid() then return end
    local target = self:GetAslt() and 0 or 1
    if self:GetAimMode() ~= target then
        self:SetAimMode(target)
        self:SetAimModeDelta(target)
    end
end

function SWEP:GetHybridSwitchAnimation()
    return self:GetAslt() and "Hybrid_Aslt" or "Hybrid_Smg"
end

function SWEP:GetHybridSwitchEndTime()
    return self:GetAsltToggleTime() + self:GetAnimLength(self:GetHybridSwitchAnimation())
end

function SWEP:GetHybridSwitchFraction()
    if self:GetAsltToggleTime() <= 0 then return 1 end
    local elapsed = CurTime() - self:GetAsltToggleTime()
    local duration = self:GetAnimLength(self:GetHybridSwitchAnimation())
    return math.Clamp(elapsed / math.max(duration, 0.001), 0, 1)
end

function SWEP:GetHybridFlipFraction()
    local fraction = self:GetHybridSwitchFraction()
    return self:GetAslt() and fraction or 1 - fraction
end

function SWEP:GetHybridSightFrame()
    local fraction = self:GetHybridSwitchFraction()
    return self:GetAslt() and fraction * 12 or 13 + fraction * 13
end

function SWEP:CanToggleHybrid()
    return self:HasFlag("Aiming")
        and self:GetCurrentTask() == 0
        and not self:HasFlag("Holstering")
        and not self:HasFlag("Reloading")
        and not self:HasFlag("UsingUnderbarrel")
        and CurTime() >= self:GetHybridSwitchEndTime()
        and CurTime() >= self:GetNextPrimaryFire()
end

function SWEP:ToggleHybrid()
    if not self:CanToggleHybrid() then return false end
    local previous = self:GetAslt()
    self:TrySetTask("AimMode")
    return self:GetAslt() ~= previous
end

function SWEP:MWCCanPressBind(bind)
    if bind == "switchsights" then return self:CanToggleHybrid() end
    return BaseClass().MWCCanPressBind(self, bind)
end

function SWEP:MWCHandleBind(bind)
    if bind == "switchsights" then return self:ToggleHybrid() end
    return BaseClass().MWCHandleBind(self, bind)
end

local task = {
    Name = "AimMode", Priority = 2, bCanAim = true, bCanBipod = true
}

function task:CanBeSet(weapon)
    return weapon:CanToggleHybrid()
end

function task:OnSet(weapon)
    local nextAslt = not weapon:GetAslt()
    weapon:SetAslt(nextAslt)
    weapon:SetAsltToggleTime(CurTime())
    local hybrid = weapon:GetHybrid()
    if hybrid then
        local aimMode = nextAslt and 0 or 1
        weapon:SetAimMode(aimMode)
        weapon:SetNextSecondaryFire(CurTime())
        local anim = aimMode == 0 and hybrid.OnAnimation or hybrid.OffAnimation
        if hasAnim(weapon, anim) then
            weapon:PlayViewModelAnimation(anim)
            weapon:SetNextPrimaryFire(CurTime() + weapon:GetAnimLength(anim))
        else
            weapon:PlayViewModelAnimation(weapon:GetHybridSwitchAnimation())
            weapon:SetNextPrimaryFire(math.max(weapon:GetNextPrimaryFire(), weapon:GetHybridSwitchEndTime()))
        end
    else
        weapon:PlayViewModelAnimation(weapon:GetHybridSwitchAnimation())
        weapon:SetNextPrimaryFire(math.max(weapon:GetNextPrimaryFire(), weapon:GetHybridSwitchEndTime()))
    end
end

function task:Think(weapon)
    local hybrid = weapon:GetHybrid()
    if hybrid then
        local elapsed = CurTime() - weapon:GetNextSecondaryFire()
        local total = weapon:GetNextPrimaryFire() - weapon:GetNextSecondaryFire()
        local anim = weapon:GetAimMode() == 0 and hybrid.OnAnimation or hybrid.OffAnimation
        local delay = hasAnim(weapon, anim) and (weapon:GetAimMode() == 0 and hybrid.OnSwitchDelay or hybrid.OffSwitchDelay) or 0
        local duration = hybrid.SwitchDuration or math.min(math.max(total - delay, 0), 0.25)
        local delta = duration > 0 and math.Clamp((elapsed - delay) / duration, 0, 1) or (elapsed >= delay and 1 or 0)
        if weapon:GetAimMode() > 0 then
            weapon:SetAimModeDelta(delta)
        else
            weapon:SetAimModeDelta(1 - delta)
        end
        return CurTime() >= weapon:GetNextPrimaryFire()
    end
    return CurTime() >= weapon:GetHybridSwitchEndTime()
end

function task:OnInterrupted(weapon)
    if weapon:GetHybrid() then
        local target = weapon:GetAslt() and 0 or 1
        weapon:SetAimMode(target)
        weapon:SetAimModeDelta(target)
    end
end

local function installHybridTask(tbl)
    local base = BaseClass()
    if not tbl or not base or not base.Tasks then return end
    local tasks = table.Copy(base.Tasks)
    local found = false
    for index, existing in ipairs(tasks) do
        if existing.Name == task.Name then
            tasks[index] = task
            found = true
            break
        end
    end
    assert(found, "Ripper requires mwc_base's AimMode task slot")
    tbl.Tasks = tasks
end

installHybridTask(SWEP)
hook.Add("PostGamemodeLoaded", "MWC_RipperHybridTask", function()
    installHybridTask(weapons.GetStored("mwc_iw6_ripper"))
end)
