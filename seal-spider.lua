local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")

local LP = Players.LocalPlayer
local PG = LP:WaitForChild("PlayerGui")

local LOGO = "rbxassetid://131261307870420"
local DISCORD_LINK = "https://discord.gg/xhn6WaHzs5"

if _G.SealLoadGui and _G.SealLoadGui.Parent then
    pcall(function() _G.SealLoadGui:Destroy() end)
end
_G.SealLoadGui = nil

local topParent = CoreGui
do
    local ok, h = pcall(function()
        return (gethui and gethui()) or nil
    end)
    if ok and h then topParent = h end
end

local loadGui = Instance.new("ScreenGui")
loadGui.Name = "SealLoadAnim"
loadGui.ResetOnSpawn = false
loadGui.IgnoreGuiInset = true
pcall(function() loadGui.ScreenInsets = Enum.ScreenInsets.None end)
loadGui.DisplayOrder = 99998
loadGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
loadGui.Parent = topParent

_G.SealLoadGui = loadGui

local container = Instance.new("CanvasGroup")
container.Name = "SealOverlay"
container.Size = UDim2.fromScale(1, 1)
container.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
container.BackgroundTransparency = 0
container.BorderSizePixel = 0
container.GroupTransparency = 0
container.ZIndex = 10000
container.Parent = loadGui

local containerCorner = Instance.new("UICorner")
containerCorner.CornerRadius = UDim.new(0, 0)
containerCorner.Parent = container

local sealImage = Instance.new("ImageLabel")
sealImage.Name = "SealLogo"
sealImage.AnchorPoint = Vector2.new(0.5, 0.5)
sealImage.Position = UDim2.fromScale(0.5, 0.40)
sealImage.Size = UDim2.fromOffset(320, 320)
sealImage.BackgroundTransparency = 1
sealImage.BorderSizePixel = 0
sealImage.Image = LOGO
sealImage.ImageTransparency = 0
sealImage.ScaleType = Enum.ScaleType.Fit
sealImage.ZIndex = 10001
sealImage.Parent = container

local textGroup = Instance.new("Frame")
textGroup.Name = "SealTitle"
textGroup.AnchorPoint = Vector2.new(0.5, 0.5)
textGroup.Position = UDim2.new(0.5, 0, 0.40, 250)
textGroup.Size = UDim2.fromOffset(0, 0)
textGroup.AutomaticSize = Enum.AutomaticSize.XY
textGroup.BackgroundTransparency = 1
textGroup.BorderSizePixel = 0
textGroup.ZIndex = 10001
textGroup.Parent = container

local layout = Instance.new("UIListLayout")
layout.FillDirection = Enum.FillDirection.Horizontal
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.VerticalAlignment = Enum.VerticalAlignment.Center
layout.Padding = UDim.new(0, 22)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = textGroup

local sealText = Instance.new("TextLabel")
sealText.Name = "SealText"
sealText.LayoutOrder = 1
sealText.BackgroundTransparency = 1
sealText.Size = UDim2.fromOffset(0, 0)
sealText.AutomaticSize = Enum.AutomaticSize.XY
sealText.Font = Enum.Font.FredokaOne
sealText.TextSize = 96
sealText.Text = "Seal"
sealText.TextColor3 = Color3.fromRGB(255, 255, 255)
sealText.TextTransparency = 0
sealText.TextXAlignment = Enum.TextXAlignment.Center
sealText.TextYAlignment = Enum.TextYAlignment.Center
sealText.Parent = textGroup

local devBadge = Instance.new("Frame")
devBadge.Name = "DevBadge"
devBadge.LayoutOrder = 2
devBadge.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
devBadge.BackgroundTransparency = 0
devBadge.BorderSizePixel = 0
devBadge.Size = UDim2.fromOffset(0, 0)
devBadge.AutomaticSize = Enum.AutomaticSize.XY
devBadge.Parent = textGroup

local devCorner = Instance.new("UICorner")
devCorner.CornerRadius = UDim.new(0, 18)
devCorner.Parent = devBadge

local devPad = Instance.new("UIPadding")
devPad.PaddingLeft = UDim.new(0, 28)
devPad.PaddingRight = UDim.new(0, 28)
devPad.PaddingTop = UDim.new(0, 10)
devPad.PaddingBottom = UDim.new(0, 10)
devPad.Parent = devBadge

local devText = Instance.new("TextLabel")
devText.Name = "DevText"
devText.BackgroundTransparency = 1
devText.Size = UDim2.fromOffset(0, 0)
devText.AutomaticSize = Enum.AutomaticSize.XY
devText.Font = Enum.Font.FredokaOne
devText.TextSize = 96
devText.Text = "Dev"
devText.TextColor3 = Color3.fromRGB(0, 0, 0)
devText.TextTransparency = 0
devText.TextXAlignment = Enum.TextXAlignment.Center
devText.TextYAlignment = Enum.TextYAlignment.Center
devText.Parent = devBadge

local loadingText = Instance.new("TextLabel")
loadingText.Name = "LoadingText"
loadingText.AnchorPoint = Vector2.new(0, 1)
loadingText.Position = UDim2.new(0, 24, 1, -24)
loadingText.Size = UDim2.fromOffset(0, 0)
loadingText.AutomaticSize = Enum.AutomaticSize.XY
loadingText.BackgroundTransparency = 1
loadingText.Font = Enum.Font.RobotoMono
loadingText.TextSize = 20
loadingText.Text = "Loading..."
loadingText.TextColor3 = Color3.fromRGB(130, 130, 130)
loadingText.TextXAlignment = Enum.TextXAlignment.Left
loadingText.TextYAlignment = Enum.TextYAlignment.Bottom
loadingText.TextTransparency = 0
loadingText.ZIndex = 10001
loadingText.Parent = container

local function failAnim(msg)
    if container and container.Parent then
        pcall(function() container:Destroy() end)
    end
    if loadGui and loadGui.Parent then
        pcall(function() loadGui:Destroy() end)
    end
    _G.SealLoadGui = nil
    warn("[SealLoader] " .. tostring(msg))
end

local Settings = {
    FlySpeed = 50,
    WalkSpeed = 16,
}

local flyEnabled = false
local noclipEnabled = false
local speedEnabled = false
local jumpEnabled = false
local playerEspEnabled = false
local itemEspEnabled = false
local itemTracersEnabled = false

local noclipConn = nil
local speedConn = nil
local jumpConn = nil
local itemEspConn = nil

local bodyVelocity = nil
local bodyGyro = nil

local savedWalkSpeeds = setmetatable({}, { __mode = "k" })
local savedJumpStates = setmetatable({}, { __mode = "k" })
local savedCollide = setmetatable({}, { __mode = "k" })

local playerEspFolder = nil
local playerTagFolder = nil
local itemEspFolder = nil
local itemTagFolder = nil
local tracerGui = nil

local hookedItemParts = setmetatable({}, { __mode = "k" })

local ITEM_NAMES = {
    ["Crowbar"] = true,
    ["Wrench"] = true,
    ["Yellow Key"] = true,
    ["Battery"] = true,
    ["Blue Key"] = true,
    ["Bug Spray"] = true,
    ["C4"] = true,
    ["Green Key"] = true,
    ["Ladder"] = true,
    ["Orange Key"] = true,
    ["Purple Key"] = true,
    ["Red Key"] = true,
}

local ITEM_COLORS = {
    ["Crowbar"] = Color3.fromRGB(235, 65, 65),
    ["Wrench"] = Color3.fromRGB(180, 200, 220),
    ["Yellow Key"] = Color3.fromRGB(255, 225, 60),
    ["Battery"] = Color3.fromRGB(80, 235, 125),
    ["Blue Key"] = Color3.fromRGB(70, 155, 255),
    ["Bug Spray"] = Color3.fromRGB(150, 255, 80),
    ["C4"] = Color3.fromRGB(255, 105, 45),
    ["Green Key"] = Color3.fromRGB(70, 255, 135),
    ["Ladder"] = Color3.fromRGB(215, 165, 95),
    ["Orange Key"] = Color3.fromRGB(255, 150, 50),
    ["Purple Key"] = Color3.fromRGB(195, 95, 255),
    ["Red Key"] = Color3.fromRGB(255, 75, 95),
}

local function getItemColor(name)
    if ITEM_COLORS[name] then
        return ITEM_COLORS[name]
    end
    local hash = 0
    for i = 1, #name do
        hash = (hash * 31 + string.byte(name, i)) % 360
    end
    return Color3.fromHSV(hash / 360, 0.75, 1)
end

local SMALL_ITEM_MAX_SIZE = 6

local function getChar()
    return LP.Character
end

local function getHRP(char)
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function getHumanoid(char)
    return char and char:FindFirstChildOfClass("Humanoid")
end

local cachedItemsFolder = nil
local lastItemsSearch = 0

local function findItemsFolder()
    if cachedItemsFolder and cachedItemsFolder.Parent then
        return cachedItemsFolder
    end
    local direct = Workspace:FindFirstChild("Items")
    if direct and (direct:IsA("Folder") or direct:IsA("Model")) then
        cachedItemsFolder = direct
        return direct
    end
    local now = os.clock()
    if now - lastItemsSearch < 1.5 then
        return nil
    end
    lastItemsSearch = now
    for _, d in ipairs(Workspace:GetChildren()) do
        if d.Name == "Items" and (d:IsA("Folder") or d:IsA("Model")) then
            cachedItemsFolder = d
            return d
        end
    end
    for _, d in ipairs(Workspace:GetDescendants()) do
        if d.Name == "Items" and (d:IsA("Folder") or d:IsA("Model")) then
            cachedItemsFolder = d
            return d
        end
    end
    return nil
end

local function isItemPart(part)
    if not part then return false end

    local itemsFolder = findItemsFolder()
    if itemsFolder and (part == itemsFolder or part:IsDescendantOf(itemsFolder)) then
        return true
    end

    local p = part
    local depth = 0
    while p and p ~= Workspace and depth < 5 do
        if ITEM_NAMES[p.Name] then
            if p:IsA("Tool") then
                return true
            end
            if p:IsA("Model") then
                local ok, size = pcall(function()
                    return p:GetExtentsSize()
                end)
                if ok and size then
                    local maxDim = math.max(size.X, size.Y, size.Z)
                    if p.Name == "Ladder" or p.Name == "Battery" then
                        if maxDim <= SMALL_ITEM_MAX_SIZE then
                            return true
                        end
                    elseif maxDim <= 8 then
                        return true
                    end
                end
            end
            if p:IsA("BasePart") then
                local size = p.Size
                local maxDim = math.max(size.X, size.Y, size.Z)
                if (p.Name == "Ladder" or p.Name == "Battery") and maxDim <= SMALL_ITEM_MAX_SIZE then
                    return true
                elseif p.Name ~= "Ladder" and p.Name ~= "Battery" and maxDim <= 8 then
                    return true
                end
            end
        end
        p = p.Parent
        depth += 1
    end

    return false
end

local function disableItemCollide(part)
    if not part or not part:IsA("BasePart") then return end
    if not isItemPart(part) then return end

    if part.CanCollide then
        part.CanCollide = false
    end
    if not part.CanTouch then
        part.CanTouch = true
    end

    if not hookedItemParts[part] then
        hookedItemParts[part] = true
        part:GetPropertyChangedSignal("CanCollide"):Connect(function()
            if part.CanCollide then
                part.CanCollide = false
            end
        end)
    end
end

local function hookItemsIn(root)
    if not root then return end
    for _, d in ipairs(root:GetDescendants()) do
        if d:IsA("BasePart") and isItemPart(d) then
            disableItemCollide(d)
        end
    end
end

local function applyNoclipCollide(char)
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            if isItemPart(part) then
                disableItemCollide(part)
                part.CanCollide = false
                part.CanTouch = true
            else
                if savedCollide[part] == nil then
                    savedCollide[part] = part.CanCollide
                end
                part.CanCollide = false
                part.CanTouch = true
            end
        end
    end
end

local function restoreNoclipCollide(char)
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            if isItemPart(part) then
                disableItemCollide(part)
                part.CanCollide = false
                part.CanTouch = true
            else
                local orig = savedCollide[part]
                if orig ~= nil then
                    part.CanCollide = orig
                    savedCollide[part] = nil
                else
                    part.CanCollide = true
                end
            end
        end
    end
end

local function unstuckFromGround(char)
    if not char then return end
    local hrp = getHRP(char)
    local hum = getHumanoid(char)
    if not hrp or not hum then return end

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = { char }
    params.RespectCanCollide = true

    local hit = Workspace:Raycast(hrp.Position, Vector3.new(0, -12, 0), params)
    local targetY = nil

    if hit and hit.Normal.Y > 0.5 then
        targetY = hit.Position.Y + 3.25
    else
        params.RespectCanCollide = false
        local exclude = { char }
        for _ = 1, 4 do
            params.FilterDescendantsInstances = exclude
            local h = Workspace:Raycast(hrp.Position, Vector3.new(0, -12, 0), params)
            if not h then break end
            local inst = h.Instance
            local nm = inst.Name:lower()
            local isTrigger = nm:find("trigger")
                or nm:find("zone")
                or nm:find("water")
                or nm:find("checkpoint")
                or inst:IsA("TrussPart")
                or nm:find("ladder")
            if not isTrigger and h.Normal.Y > 0.5 then
                targetY = h.Position.Y + 3.25
                break
            end
            table.insert(exclude, inst)
        end
    end

    if targetY and hrp.Position.Y < targetY then
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        hrp.CFrame = CFrame.new(hrp.Position.X, targetY, hrp.Position.Z) * (hrp.CFrame - hrp.Position)
    end

    if not flyEnabled then
        pcall(function()
            hum.PlatformStand = false
            hum.AutoRotate = true
        end)
        pcall(function()
            if hum.Health > 0 then
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
        end)
        task.delay(0.08, function()
            if hum and hum.Parent and hum.Health > 0 and not flyEnabled then
                pcall(function()
                    hum:ChangeState(Enum.HumanoidStateType.Running)
                end)
            end
        end)
    end
end

local function startNoclip()
    if noclipEnabled then return end
    noclipEnabled = true

    local char = getChar()
    if char then
        applyNoclipCollide(char)
    end

    noclipConn = RunService.Stepped:Connect(function()
        if not noclipEnabled then return end
        local c = getChar()
        if not c then return end
        for _, v in ipairs(c:GetDescendants()) do
            if v:IsA("BasePart") then
                if isItemPart(v) then
                    disableItemCollide(v)
                    if v.CanCollide then v.CanCollide = false end
                elseif v.CanCollide then
                    if savedCollide[v] == nil then
                        savedCollide[v] = v.CanCollide
                    end
                    v.CanCollide = false
                end
            end
        end
    end)
end

local function stopNoclip()
    if not noclipEnabled then return end
    noclipEnabled = false

    if noclipConn then
        noclipConn:Disconnect()
        noclipConn = nil
    end

    local char = getChar()
    if char then
        restoreNoclipCollide(char)
        if not flyEnabled then
            unstuckFromGround(char)
        end
    end
end

local function startFly()
    if flyEnabled then return end
    local char = getChar()
    local hum = getHumanoid(char)
    local hrp = getHRP(char)
    if not char or not hum or not hrp then return end

    flyEnabled = true
    hum.PlatformStand = true

    bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
    bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bodyVelocity.Parent = hrp

    bodyGyro = Instance.new("BodyGyro")
    bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
    bodyGyro.P = 10000
    bodyGyro.D = 500
    bodyGyro.CFrame = hrp.CFrame
    bodyGyro.Parent = hrp

    task.spawn(function()
        while flyEnabled and bodyVelocity and bodyGyro do
            local camera = Workspace.CurrentCamera
            local c = getChar()
            local r = getHRP(c)

            if camera and r then
                local direction = Vector3.new(0, 0, 0)

                if UIS:IsKeyDown(Enum.KeyCode.W) then
                    direction = direction + camera.CFrame.LookVector
                end
                if UIS:IsKeyDown(Enum.KeyCode.S) then
                    direction = direction - camera.CFrame.LookVector
                end
                if UIS:IsKeyDown(Enum.KeyCode.A) then
                    direction = direction - camera.CFrame.RightVector
                end
                if UIS:IsKeyDown(Enum.KeyCode.D) then
                    direction = direction + camera.CFrame.RightVector
                end
                if UIS:IsKeyDown(Enum.KeyCode.Space) then
                    direction = direction + Vector3.new(0, 1, 0)
                end
                if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
                    direction = direction + Vector3.new(0, -1, 0)
                end

                if direction.Magnitude > 0 then
                    direction = direction.Unit * Settings.FlySpeed
                end

                if bodyVelocity then
                    bodyVelocity.Velocity = direction
                end
                if bodyGyro then
                    bodyGyro.CFrame = CFrame.new(r.Position, r.Position + camera.CFrame.LookVector)
                end
            end

            task.wait()
        end
    end)
end

local function stopFly()
    if not flyEnabled then return end
    flyEnabled = false

    if bodyVelocity then
        pcall(function() bodyVelocity:Destroy() end)
        bodyVelocity = nil
    end
    if bodyGyro then
        pcall(function() bodyGyro:Destroy() end)
        bodyGyro = nil
    end

    local hum = getHumanoid(getChar())
    if hum then
        hum.PlatformStand = false
    end
end

local function startSpeed()
    if speedConn then return end
    speedEnabled = true

    speedConn = RunService.Heartbeat:Connect(function()
        if not speedEnabled then return end
        local h = getHumanoid(getChar())
        if not h then return end

        if savedWalkSpeeds[h] == nil then
            if h.WalkSpeed > 0 then
                savedWalkSpeeds[h] = h.WalkSpeed
            else
                return
            end
        end

        if h.WalkSpeed ~= Settings.WalkSpeed then
            h.WalkSpeed = Settings.WalkSpeed
        end
    end)
end

local function stopSpeed()
    speedEnabled = false
    if speedConn then
        speedConn:Disconnect()
        speedConn = nil
    end
    local hum = getHumanoid(getChar())
    if hum then
        local orig = savedWalkSpeeds[hum]
        if orig ~= nil then
            hum.WalkSpeed = orig
        end
        savedWalkSpeeds[hum] = nil
    end
end

local function applyJumpState(hum)
    if not hum then return end
    hum.UseJumpPower = true
    hum.JumpPower = 50
    pcall(function()
        hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
    end)
end

local function startJump()
    if jumpConn then return end
    jumpEnabled = true

    jumpConn = RunService.Heartbeat:Connect(function()
        if not jumpEnabled then return end
        local h = getHumanoid(getChar())
        if not h then return end

        if savedJumpStates[h] == nil then
            savedJumpStates[h] = {
                UseJumpPower = h.UseJumpPower,
                JumpPower = h.JumpPower,
                JumpHeight = h.JumpHeight,
                JumpingEnabled = h:GetStateEnabled(Enum.HumanoidStateType.Jumping),
            }
        end

        if not h.UseJumpPower
            or h.JumpPower ~= 50
            or not h:GetStateEnabled(Enum.HumanoidStateType.Jumping)
        then
            applyJumpState(h)
        end
    end)
end

local function stopJump()
    jumpEnabled = false
    if jumpConn then
        jumpConn:Disconnect()
        jumpConn = nil
    end
    local hum = getHumanoid(getChar())
    if hum then
        local orig = savedJumpStates[hum]
        if orig then
            hum.UseJumpPower = orig.UseJumpPower
            hum.JumpPower = orig.JumpPower
            hum.JumpHeight = orig.JumpHeight
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, orig.JumpingEnabled)
            end)
        end
        savedJumpStates[hum] = nil
    end
end

local function ensurePlayerEspFolder()
    if playerEspFolder and playerEspFolder.Parent then
        return playerEspFolder
    end
    local existing = CoreGui:FindFirstChild("SealPlayerESP")
    if existing then
        playerEspFolder = existing
    else
        playerEspFolder = Instance.new("Folder")
        playerEspFolder.Name = "SealPlayerESP"
        playerEspFolder.Parent = CoreGui
    end
    return playerEspFolder
end

local function ensurePlayerTagFolder()
    if playerTagFolder and playerTagFolder.Parent then
        return playerTagFolder
    end
    local existing = CoreGui:FindFirstChild("SealPlayerTags")
    if existing then
        playerTagFolder = existing
    else
        playerTagFolder = Instance.new("Folder")
        playerTagFolder.Name = "SealPlayerTags"
        playerTagFolder.Parent = CoreGui
    end
    return playerTagFolder
end

local function ensureItemEspFolder()
    if itemEspFolder and itemEspFolder.Parent then
        return itemEspFolder
    end
    local existing = CoreGui:FindFirstChild("SealItemESP")
    if existing then
        itemEspFolder = existing
    else
        itemEspFolder = Instance.new("Folder")
        itemEspFolder.Name = "SealItemESP"
        itemEspFolder.Parent = CoreGui
    end
    return itemEspFolder
end

local function ensureItemTagFolder()
    if itemTagFolder and itemTagFolder.Parent then
        return itemTagFolder
    end
    local existing = CoreGui:FindFirstChild("SealItemTags")
    if existing then
        itemTagFolder = existing
    else
        itemTagFolder = Instance.new("Folder")
        itemTagFolder.Name = "SealItemTags"
        itemTagFolder.Parent = CoreGui
    end
    return itemTagFolder
end

local function ensureTracerGui()
    if tracerGui and tracerGui.Parent then
        return tracerGui
    end
    local existing = CoreGui:FindFirstChild("SealItemTracers")
    if existing then
        tracerGui = existing
    else
        tracerGui = Instance.new("ScreenGui")
        tracerGui.Name = "SealItemTracers"
        tracerGui.ResetOnSpawn = false
        tracerGui.IgnoreGuiInset = true
        tracerGui.DisplayOrder = 50
        tracerGui.Parent = CoreGui
    end
    return tracerGui
end

local function cleanUpPlayerEsp(player)
    if not playerEspFolder then return end
    local name = tostring(player.UserId)
    local h = playerEspFolder:FindFirstChild(name)
    if h then h:Destroy() end
    if playerTagFolder then
        local b = playerTagFolder:FindFirstChild(name)
        if b then b:Destroy() end
    end
end

local function createPlayerEsp(player)
    if player == LP then return end
    local espFolder = ensurePlayerEspFolder()
    local tagFolder = ensurePlayerTagFolder()
    local char = player.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local uid = tostring(player.UserId)
    if espFolder:FindFirstChild(uid) then return end

    local head = char:FindFirstChild("Head") or root
    local color = Color3.fromHex("#8a63ff")

    local highlight = Instance.new("Highlight")
    highlight.Name = uid
    highlight.FillColor = color
    highlight.OutlineColor = color
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Adornee = char
    highlight.Parent = espFolder

    local billboard = Instance.new("BillboardGui")
    billboard.Name = uid
    billboard.Adornee = head
    billboard.Size = UDim2.new(0, 200, 0, 40)
    billboard.StudsOffset = Vector3.new(0, 2.2, 0)
    billboard.AlwaysOnTop = true
    billboard.ResetOnSpawn = false
    billboard.Parent = tagFolder

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = player.DisplayName
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextStrokeTransparency = 0
    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 14
    label.Parent = billboard
end

local function refreshPlayerEsp()
    if not playerEspEnabled then return end
    local espFolder = ensurePlayerEspFolder()
    local tagFolder = ensurePlayerTagFolder()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP then
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if char and hum and hum.Health > 0 and root then
                local uid = tostring(player.UserId)
                local existing = espFolder:FindFirstChild(uid)
                if existing and existing.Parent then
                    existing.Adornee = char
                    local b = tagFolder:FindFirstChild(uid)
                    if b and b.Parent then
                        b.Adornee = char:FindFirstChild("Head") or root
                    else
                        createPlayerEsp(player)
                    end
                else
                    createPlayerEsp(player)
                end
            else
                cleanUpPlayerEsp(player)
            end
        end
    end
    for _, obj in ipairs(espFolder:GetChildren()) do
        local userId = tonumber(obj.Name)
        local p = userId and Players:GetPlayerByUserId(userId)
        if not p or not p.Character or not p.Character:FindFirstChild("HumanoidRootPart") then
            obj:Destroy()
            local b = tagFolder:FindFirstChild(obj.Name)
            if b then b:Destroy() end
        end
    end
end

local function startPlayerEsp()
    playerEspEnabled = true
    ensurePlayerEspFolder()
    ensurePlayerTagFolder()
    refreshPlayerEsp()
end

local function stopPlayerEsp()
    playerEspEnabled = false
    if playerEspFolder then
        playerEspFolder:Destroy()
        playerEspFolder = nil
    end
    if playerTagFolder then
        playerTagFolder:Destroy()
        playerTagFolder = nil
    end
end

local function getBoundingBoxSize(inst)
    if inst:IsA("BasePart") then
        return inst.Size
    elseif inst:IsA("Model") then
        local ok, size = pcall(function()
            return inst:GetExtentsSize()
        end)
        if ok and size then return size end
    end
    return Vector3.zero
end

local function hasRequiredText(str)
    if not str or str == "" then return false end
    local s = str:lower()
    return s:find("required", 1, true) ~= nil
        or s:find("missing", 1, true) ~= nil
        or s:find("need", 1, true) ~= nil
end

local function hasRequiredGui(inst)
    for _, d in ipairs(inst:GetDescendants()) do
        if d:IsA("BillboardGui") or d:IsA("SurfaceGui") or d:IsA("ScreenGui") then
            for _, t in ipairs(d:GetDescendants()) do
                if t:IsA("TextLabel") or t:IsA("TextButton") or t:IsA("TextBox") then
                    if hasRequiredText(t.Text) then
                        return true
                    end
                end
            end
        elseif d:IsA("TextLabel") then
            if hasRequiredText(d.Text) then
                return true
            end
        elseif d:IsA("ProximityPrompt") then
            local txt = (d.ActionText or "") .. " " .. (d.ObjectText or "")
            if hasRequiredText(txt) then
                return true
            end
        end
    end
    return false
end

local function isInsideAnyCharacter(inst)
    for _, p in ipairs(Players:GetPlayers()) do
        local char = p.Character
        if char and (inst == char or inst:IsDescendantOf(char)) then
            return true
        end
    end
    return false
end

local function isPickableItem(inst)
    if not inst or not inst.Parent then return false end
    if not (inst:IsA("BasePart") or inst:IsA("Model") or inst:IsA("Tool")) then return false end
    if not ITEM_NAMES[inst.Name] then return false end
    if isInsideAnyCharacter(inst) then return false end

    if inst:IsA("BasePart") then
        local p = inst.Parent
        local depth = 0
        while p and p ~= Workspace and depth < 4 do
            if ITEM_NAMES[p.Name] and (p:IsA("Model") or p:IsA("Tool")) then
                return false
            end
            p = p.Parent
            depth += 1
        end
    end

    local itemsFolder = findItemsFolder()
    if itemsFolder then
        if not (inst == itemsFolder or inst:IsDescendantOf(itemsFolder)) then
            return false
        end
    else
        if hasRequiredGui(inst) then
            return false
        end
    end

    local name = inst.Name
    if name == "Ladder" or name == "Battery" then
        if inst:IsA("TrussPart") then return false end
        local size = getBoundingBoxSize(inst)
        local maxDim = math.max(size.X, size.Y, size.Z)
        if maxDim > SMALL_ITEM_MAX_SIZE then
            return false
        end
        if hasRequiredGui(inst) then
            return false
        end
    end

    return true
end

local function getItemAdorneeForHighlight(inst)
    if inst:IsA("BasePart") or inst:IsA("Model") then
        return inst
    end
    if inst:IsA("Tool") then
        return inst:FindFirstChild("Handle") or inst:FindFirstChildWhichIsA("BasePart", true)
    end
    return inst:FindFirstChildWhichIsA("BasePart", true)
end

local function getItemPart(inst)
    if inst:IsA("BasePart") then
        return inst
    end
    if inst:IsA("Model") then
        return inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart", true)
    end
    if inst:IsA("Tool") then
        return inst:FindFirstChild("Handle") or inst:FindFirstChildWhichIsA("BasePart", true)
    end
    return inst:FindFirstChildWhichIsA("BasePart", true)
end

local itemEspData = setmetatable({}, { __mode = "k" })

local function removeItemEsp(inst)
    local data = itemEspData[inst]
    if data then
        if data.highlight then pcall(function() data.highlight:Destroy() end) end
        if data.billboard then pcall(function() data.billboard:Destroy() end) end
        if data.tracer then pcall(function() data.tracer:Destroy() end) end
        if data.dot then pcall(function() data.dot:Destroy() end) end
        itemEspData[inst] = nil
    end
end

local function createItemEsp(inst)
    if not itemEspEnabled then return end
    if itemEspData[inst] then return end
    if not isPickableItem(inst) then return end

    local espFolder = ensureItemEspFolder()
    local tagFolder = ensureItemTagFolder()
    local tracerContainer = ensureTracerGui()

    local color = getItemColor(inst.Name)
    local highlightAdornee = getItemAdorneeForHighlight(inst)
    local part = getItemPart(inst)

    local highlight = Instance.new("Highlight")
    highlight.Name = "SealItemHighlight"
    highlight.FillColor = color
    highlight.OutlineColor = color
    highlight.FillTransparency = 0.65
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Adornee = highlightAdornee
    highlight.Parent = espFolder

    local billboard = nil
    if part then
        billboard = Instance.new("BillboardGui")
        billboard.Name = "ItemTag"
        billboard.Adornee = part
        billboard.Size = UDim2.new(0, 160, 0, 32)
        billboard.StudsOffset = Vector3.new(0, 1.8, 0)
        billboard.AlwaysOnTop = true
        billboard.ResetOnSpawn = false
        billboard.Parent = tagFolder

        local label = Instance.new("TextLabel")
        label.Name = "ItemLabel"
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.Text = inst.Name
        label.TextColor3 = color
        label.TextStrokeTransparency = 0
        label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        label.Font = Enum.Font.GothamBold
        label.TextSize = 13
        label.Parent = billboard
    end

    local tracer = nil
    local dot = nil
    if tracerContainer then
        tracer = Instance.new("Frame")
        tracer.Name = "ItemTracer"
        tracer.AnchorPoint = Vector2.new(0.5, 0.5)
        tracer.BackgroundColor3 = color
        tracer.BackgroundTransparency = 0.15
        tracer.BorderSizePixel = 0
        tracer.Size = UDim2.new(0, 0, 0, 2)
        tracer.Visible = false
        tracer.ZIndex = 2
        tracer.Parent = tracerContainer

        dot = Instance.new("Frame")
        dot.Name = "ItemDot"
        dot.AnchorPoint = Vector2.new(0.5, 0.5)
        dot.BackgroundColor3 = color
        dot.BorderSizePixel = 0
        dot.Size = UDim2.new(0, 6, 0, 6)
        dot.Visible = false
        dot.ZIndex = 3
        dot.Parent = tracerContainer

        local dotCorner = Instance.new("UICorner")
        dotCorner.CornerRadius = UDim.new(1, 0)
        dotCorner.Parent = dot
    end

    itemEspData[inst] = {
        highlight = highlight,
        billboard = billboard,
        tracer = tracer,
        dot = dot,
        part = part,
        color = color,
    }
end

local function scanItemsContainer()
    if not itemEspEnabled then return end
    local itemsFolder = findItemsFolder()
    if not itemsFolder then return end
    for _, obj in ipairs(itemsFolder:GetDescendants()) do
        if (obj:IsA("BasePart") or obj:IsA("Model") or obj:IsA("Tool")) and ITEM_NAMES[obj.Name] then
            createItemEsp(obj)
        end
    end
end

local function updateTracers()
    local camera = Workspace.CurrentCamera
    if not camera then return end
    local vp = camera.ViewportSize
    local origin = Vector2.new(vp.X * 0.5, vp.Y)

    for inst, data in pairs(itemEspData) do
        local tracer = data.tracer
        local dot = data.dot
        if tracer and dot and tracer.Parent and dot.Parent then
            local part = data.part
            if not part or not part.Parent then
                part = getItemPart(inst)
                data.part = part
            end

            if not itemTracersEnabled or not part or not part.Parent then
                tracer.Visible = false
                dot.Visible = false
                continue
            end

            local worldPos = part.Position
            local vec3 = camera:WorldToViewportPoint(worldPos)
            local onScreen = vec3.Z > 0
                and vec3.X >= 0 and vec3.X <= vp.X
                and vec3.Y >= 0 and vec3.Y <= vp.Y

            if not onScreen then
                tracer.Visible = false
                dot.Visible = false
                continue
            end

            local target = Vector2.new(vec3.X, vec3.Y)
            local delta = target - origin
            local length = delta.Magnitude
            local angle = math.deg(math.atan2(delta.Y, delta.X))
            local mid = (origin + target) * 0.5

            tracer.Visible = true
            tracer.Position = UDim2.fromOffset(mid.X, mid.Y)
            tracer.Size = UDim2.new(0, math.max(length, 1), 0, 2)
            tracer.Rotation = angle
            tracer.BackgroundColor3 = data.color

            dot.Visible = true
            dot.Position = UDim2.fromOffset(target.X, target.Y)
            dot.BackgroundColor3 = data.color
        end
    end
end

local function startItemEsp()
    itemEspEnabled = true

    ensureItemEspFolder()
    ensureItemTagFolder()
    ensureTracerGui()

    itemEspData = setmetatable({}, { __mode = "k" })

    scanItemsContainer()

    Workspace.DescendantAdded:Connect(function(inst)
        if not itemEspEnabled then return end
        if (inst:IsA("BasePart") or inst:IsA("Model") or inst:IsA("Tool")) and ITEM_NAMES[inst.Name] then
            createItemEsp(inst)
        end
    end)

    Workspace.DescendantRemoving:Connect(function(inst)
        if not itemEspEnabled then return end
        removeItemEsp(inst)
        for obj in pairs(itemEspData) do
            if obj == inst or obj:IsDescendantOf(inst) then
                removeItemEsp(obj)
            end
        end
    end)

    RunService.RenderStepped:Connect(function()
        if not itemEspEnabled then return end
        pcall(updateTracers)
    end)

    itemEspConn = task.spawn(function()
        while task.wait(0.75) and itemEspEnabled do
            pcall(function()
                for obj, data in pairs(itemEspData) do
                    if not obj or not obj.Parent
                        or not data.highlight or not data.highlight.Parent
                        or not data.billboard or not data.billboard.Parent
                    then
                        removeItemEsp(obj)
                    elseif not isPickableItem(obj) then
                        removeItemEsp(obj)
                    else
                        local part = getItemPart(obj)
                        if part and data.part ~= part then
                            data.part = part
                            if data.billboard and data.billboard.Parent then
                                data.billboard.Adornee = part
                            end
                        end
                    end
                end
                scanItemsContainer()
            end)
        end
    end)
end

local function stopItemEsp()
    itemEspEnabled = false
    if itemEspConn then
        task.cancel(itemEspConn)
        itemEspConn = nil
    end
    for inst in pairs(itemEspData) do
        removeItemEsp(inst)
    end
    itemEspData = setmetatable({}, { __mode = "k" })
    if itemEspFolder then
        itemEspFolder:Destroy()
        itemEspFolder = nil
    end
    if itemTagFolder then
        itemTagFolder:Destroy()
        itemTagFolder = nil
    end
    if tracerGui then
        tracerGui:Destroy()
        tracerGui = nil
    end
end

Workspace.ChildAdded:Connect(function(inst)
    if inst.Name == "Items" and (inst:IsA("Folder") or inst:IsA("Model")) then
        cachedItemsFolder = inst
        hookItemsIn(inst)
        if itemEspEnabled then
            task.defer(scanItemsContainer)
        end
    end
end)

Workspace.DescendantAdded:Connect(function(inst)
    if inst:IsA("BasePart") and isItemPart(inst) then
        disableItemCollide(inst)
    end
end)

task.defer(function()
    cachedItemsFolder = findItemsFolder()
    hookItemsIn(Workspace)
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character then
            hookItemsIn(p.Character)
        end
        p.CharacterAdded:Connect(function(char)
            task.defer(function()
                task.wait(0.1)
                hookItemsIn(char)
                if noclipEnabled then
                    applyNoclipCollide(char)
                end
            end)
        end)
    end
end)

local ok, UI = pcall(function()
    return loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
end)

if not ok or not UI then
    failAnim("Failed to load WindUI: " .. tostring(UI))
    return
end

local ok2, Hub = pcall(function()
    return UI:CreateWindow({
        Title = "Spider Script",
        Icon = LOGO,
        Author = "SealDev",
        Folder = "SealSpiderConfigs",
        Size = UDim2.fromOffset(500, 420),
        ToggleKey = nil,
        Theme = "Dark",
        Transparent = false,
        Resizable = true,
        SideBarWidth = 160,
        User = { Enabled = true, Anonymous = true },
    })
end)
if not ok2 or not Hub then
    failAnim("Failed to create window: " .. tostring(Hub))
    return
end

pcall(function()
    UI:AddTheme({
        Name = "seal_dark",
        Accent = Color3.fromHex("#8a63ff"),
        Background = Color3.fromHex("#000000"),
        Text = Color3.fromHex("#ffffff"),
        Button = Color3.fromHex("#1a1a1a"),
        Icon = Color3.fromHex("#ffffff"),
        Hover = Color3.fromHex("#2a2a2a"),
        Toggle = Color3.fromHex("#1a1a1a"),
        ToggleBar = Color3.fromHex("#8a63ff"),
        Slider = Color3.fromHex("#1a1a1a"),
        SliderThumb = Color3.fromHex("#8a63ff"),
    })
    Hub:SetTheme("seal_dark")
end)

pcall(function() Hub:EditOpenButton({ Enabled = false }) end)
pcall(function()
    Hub:Tag({ Title = "seal :)", Icon = "bug", Color = Color3.fromHex("#8a63ff"), Radius = 4 })
end)

local uiVisible = true
UIS.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed or UIS:GetFocusedTextBox() then return end
    if input.KeyCode == Enum.KeyCode.F then
        uiVisible = not uiVisible
        if uiVisible then
            Hub:Open()
        else
            Hub:Close()
        end
    end
end)

local root = Hub.UIElements and Hub.UIElements.Main

local MovementTab = Hub:Tab({ Title = "Movement", Icon = "footprints" })

MovementTab:Divider({ Title = "Flight" })
MovementTab:Toggle({
    Title = "Fly",
    Default = false,
    Callback = function(v)
        if v then startFly() else stopFly() end
    end,
})
MovementTab:Slider({
    Title = "Fly Speed",
    Value = { Min = 16, Max = 50, Default = 50 },
    Rounding = 1,
    Callback = function(v)
        Settings.FlySpeed = v
    end,
})

MovementTab:Divider({ Title = "Character" })
MovementTab:Toggle({
    Title = "Noclip",
    Default = false,
    Callback = function(v)
        if v then startNoclip() else stopNoclip() end
    end,
})
MovementTab:Toggle({
    Title = "Speed Changer",
    Default = false,
    Callback = function(v)
        if v then startSpeed() else stopSpeed() end
    end,
})
MovementTab:Slider({
    Title = "WalkSpeed",
    Value = { Min = 16, Max = 50, Default = 16 },
    Rounding = 1,
    Callback = function(v)
        Settings.WalkSpeed = v
        if speedEnabled then
            local hum = getHumanoid(getChar())
            if hum then hum.WalkSpeed = v end
        end
    end,
})
MovementTab:Toggle({
    Title = "Jump Unlock",
    Default = false,
    Callback = function(v)
        if v then startJump() else stopJump() end
    end,
})

local EspTab = Hub:Tab({ Title = "ESP", Icon = "eye" })

EspTab:Divider({ Title = "Players" })
EspTab:Toggle({
    Title = "Player ESP",
    Default = false,
    Callback = function(v)
        if v then startPlayerEsp() else stopPlayerEsp() end
    end,
})

EspTab:Divider({ Title = "Items" })
EspTab:Toggle({
    Title = "Items ESP",
    Default = false,
    Callback = function(v)
        if v then startItemEsp() else stopItemEsp() end
    end,
})
EspTab:Toggle({
    Title = "Item Tracers",
    Default = false,
    Callback = function(v)
        itemTracersEnabled = v
    end,
})

local MiscTab = Hub:Tab({ Title = "Misc", Icon = "wrench" })
MiscTab:Divider({ Title = "Links" })
MiscTab:Button({
    Title = "Join Discord! Press F to open/close UI",
    Callback = function()
        pcall(setclipboard, DISCORD_LINK)
    end,
})

task.spawn(function()
    while task.wait(0.4) do
        if playerEspEnabled then
            pcall(refreshPlayerEsp)
        end
    end
end)

LP.CharacterAdded:Connect(function(char)
    task.defer(function()
        task.wait(0.15)

        if flyEnabled then
            stopFly()
        elseif noclipEnabled then
            applyNoclipCollide(char)
        end

        hookItemsIn(char)

        if playerEspEnabled then
            task.wait(0.2)
            if playerEspEnabled then
                pcall(refreshPlayerEsp)
            end
        end
    end)
end)

Players.PlayerRemoving:Connect(function(player)
    cleanUpPlayerEsp(player)
end)

Players.PlayerAdded:Connect(function(player)
    if playerEspEnabled then
        task.defer(function()
            pcall(refreshPlayerEsp)
        end)
    end
end)

local function finishLoadingAnimation()
    if not container or not container.Parent then return end
    if not root then
        failAnim("Hub.UIElements.Main not found")
        return
    end

    local main = root:WaitForChild("Main", 5)
    if not main then
        failAnim("WindUI structure changed: root.Main not found")
        return
    end

    do
        local deadline = os.clock() + 5
        while not main.Visible and os.clock() < deadline do
            task.wait()
        end
    end

    do
        local timeout = 4
        local stableFramesNeeded = 3
        local t0 = os.clock()
        local lastSize = nil
        local stable = 0
        while os.clock() - t0 < timeout do
            task.wait()
            local sz = root.AbsoluteSize
            if lastSize and sz == lastSize then
                stable += 1
                if stable >= stableFramesNeeded then
                    break
                end
            else
                stable = 0
                lastSize = sz
            end
        end
    end

    do
        local fadeOutInfo = TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        local tSealText  = TweenService:Create(sealText,    fadeOutInfo, { TextTransparency    = 1 })
        local tDevText   = TweenService:Create(devText,     fadeOutInfo, { TextTransparency    = 1 })
        local tDevBadge  = TweenService:Create(devBadge,    fadeOutInfo, { BackgroundTransparency = 1 })
        local tLoading   = TweenService:Create(loadingText, fadeOutInfo, { TextTransparency    = 1 })
        tSealText:Play()
        tDevText:Play()
        tDevBadge:Play()
        tLoading:Play()
        tSealText.Completed:Wait()
        if textGroup and textGroup.Parent then textGroup:Destroy() end
        if loadingText and loadingText.Parent then loadingText:Destroy() end
    end

    local radius = 16
    do
        local r = Hub.UICorner
        if typeof(r) == "number" then
            radius = r
        elseif typeof(r) == "Instance" and r.CornerRadius then
            radius = r.CornerRadius.Offset
        else
            local c = root:FindFirstChildWhichIsA("UICorner", true)
            if c then
                radius = c.CornerRadius.Offset
            end
        end
    end

    local scale = 1
    do
        if type(Hub.GetUIScale) == "function" then
            local okS, s = pcall(function() return Hub:GetUIScale() end)
            if okS and type(s) == "number" then
                scale = s
            end
        end
        if scale == 1 then
            local sc = root:FindFirstChildWhichIsA("UIScale", true)
            if sc then scale = sc.Scale end
        end
    end

    local targetPos  = root.AbsolutePosition - loadGui.AbsolutePosition
    local targetSize = root.AbsoluteSize

    local shrinkInfo = TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
    local shrinkTween = TweenService:Create(container, shrinkInfo, {
        Position = UDim2.fromOffset(targetPos.X, targetPos.Y),
        Size = UDim2.fromOffset(targetSize.X, targetSize.Y),
    })
    local cornerTween = TweenService:Create(containerCorner, shrinkInfo, {
        CornerRadius = UDim.new(0, radius * scale),
    })
    local sealShrinkTween = TweenService:Create(sealImage, shrinkInfo, {
        Size = UDim2.fromOffset(180, 180),
    })
    shrinkTween:Play()
    cornerTween:Play()
    sealShrinkTween:Play()
    shrinkTween.Completed:Wait()

    local fadeInfo = TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
    local groupFade = TweenService:Create(container, fadeInfo, {
        GroupTransparency = 1,
    })
    groupFade:Play()
    groupFade.Completed:Wait()

    if container and container.Parent then
        pcall(function() container:Destroy() end)
    end
    if loadGui and loadGui.Parent then
        pcall(function() loadGui:Destroy() end)
    end
    _G.SealLoadGui = nil
end

if root then
    task.spawn(function()
        pcall(finishLoadingAnimation)
    end)
else
    failAnim("Hub.UIElements.Main not found")
end