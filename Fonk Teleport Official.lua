local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local mouse = player:GetMouse()
local userInput = game:GetService("UserInputService")
local runService = game:GetService("RunService")

-- ====== ГЛАВНОЕ МЕНЮ ======
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TeleportMenu"
screenGui.Parent = player:WaitForChild("PlayerGui")
screenGui.ResetOnSpawn = false

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 320, 0, 390)
mainFrame.Position = UDim2.new(0.5, -160, 0.5, -195)
mainFrame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.2)
mainFrame.BorderSizePixel = 2
mainFrame.BorderColor3 = Color3.new(0.5, 0.2, 1)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundColor3 = Color3.new(0.3, 0.1, 0.6)
title.Text = "👻 TELEPORT"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 5)
closeBtn.BackgroundColor3 = Color3.new(0.8, 0.1, 0.1)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = mainFrame

local getBtn = Instance.new("TextButton")
getBtn.Size = UDim2.new(0.4, 0, 0, 35)
getBtn.Position = UDim2.new(0.3, 0, 0.08, 0)
getBtn.BackgroundColor3 = Color3.new(0, 0.5, 0.2)
getBtn.Text = "🔮 ВЗЯТЬ"
getBtn.TextColor3 = Color3.new(1, 1, 1)
getBtn.TextScaled = true
getBtn.Font = Enum.Font.GothamBold
getBtn.Parent = mainFrame

local hideBtn = Instance.new("TextButton")
hideBtn.Size = UDim2.new(0.3, 0, 0, 30)
hideBtn.Position = UDim2.new(0.35, 0, 0.20, 0)
hideBtn.BackgroundColor3 = Color3.new(0.2, 0.2, 0.4)
hideBtn.Text = "СКРЫТЬ"
hideBtn.TextColor3 = Color3.new(1, 1, 1)
hideBtn.TextScaled = true
hideBtn.Font = Enum.Font.Gotham
hideBtn.Parent = mainFrame

local radioBtn = Instance.new("TextButton")
radioBtn.Size = UDim2.new(0.4, 0, 0, 35)
radioBtn.Position = UDim2.new(0.05, 0, 0.32, 0)
radioBtn.BackgroundColor3 = Color3.new(0.2, 0.4, 0.8)
radioBtn.Text = "📻 РАДИО"
radioBtn.TextColor3 = Color3.new(1, 1, 1)
radioBtn.TextScaled = true
radioBtn.Font = Enum.Font.Gotham
radioBtn.Parent = mainFrame

local flyBtn = Instance.new("TextButton")
flyBtn.Size = UDim2.new(0.4, 0, 0, 35)
flyBtn.Position = UDim2.new(0.55, 0, 0.32, 0)
flyBtn.BackgroundColor3 = Color3.new(0.8, 0.4, 0)
flyBtn.Text = "✈️ ФЛАЙ"
flyBtn.TextColor3 = Color3.new(1, 1, 1)
flyBtn.TextScaled = true
flyBtn.Font = Enum.Font.Gotham
flyBtn.Parent = mainFrame

local antiKickBtn = Instance.new("TextButton")
antiKickBtn.Size = UDim2.new(0.4, 0, 0, 35)
antiKickBtn.Position = UDim2.new(0.05, 0, 0.48, 0)
antiKickBtn.BackgroundColor3 = Color3.new(0, 0.6, 0)
antiKickBtn.Text = "✅ Анти-Кик"
antiKickBtn.TextColor3 = Color3.new(1, 1, 1)
antiKickBtn.TextScaled = true
antiKickBtn.Font = Enum.Font.Gotham
antiKickBtn.Parent = mainFrame

local antiBanBtn = Instance.new("TextButton")
antiBanBtn.Size = UDim2.new(0.4, 0, 0, 35)
antiBanBtn.Position = UDim2.new(0.55, 0, 0.48, 0)
antiBanBtn.BackgroundColor3 = Color3.new(0, 0.6, 0)
antiBanBtn.Text = "✅ Анти-Бан"
antiBanBtn.TextColor3 = Color3.new(1, 1, 1)
antiBanBtn.TextScaled = true
antiBanBtn.Font = Enum.Font.Gotham
antiBanBtn.Parent = mainFrame

local antiKnockbackBtn = Instance.new("TextButton")
antiKnockbackBtn.Size = UDim2.new(0.4, 0, 0, 35)
antiKnockbackBtn.Position = UDim2.new(0.3, 0, 0.62, 0)
antiKnockbackBtn.BackgroundColor3 = Color3.new(0, 0.5, 0.5)
antiKnockbackBtn.Text = "🛡️ Анти-толчок"
antiKnockbackBtn.TextColor3 = Color3.new(1, 1, 1)
antiKnockbackBtn.TextScaled = true
antiKnockbackBtn.Font = Enum.Font.Gotham
antiKnockbackBtn.Parent = mainFrame

local superGodBtn = Instance.new("TextButton")
superGodBtn.Size = UDim2.new(0.5, 0, 0, 35)
superGodBtn.Position = UDim2.new(0.25, 0, 0.78, 0)
superGodBtn.BackgroundColor3 = Color3.new(0.8, 0.6, 0)
superGodBtn.Text = "⭐ Супер Бессмертие"
superGodBtn.TextColor3 = Color3.new(1, 1, 1)
superGodBtn.TextScaled = true
superGodBtn.Font = Enum.Font.Gotham
superGodBtn.Parent = mainFrame

local showMainBtn = Instance.new("TextButton")
showMainBtn.Size = UDim2.new(0, 50, 0, 50)
showMainBtn.Position = UDim2.new(1, -60, 0.5, -25)
showMainBtn.BackgroundColor3 = Color3.new(0.4, 0.1, 0.8)
showMainBtn.Text = "👻"
showMainBtn.TextColor3 = Color3.new(1, 1, 1)
showMainBtn.TextScaled = true
showMainBtn.Font = Enum.Font.Gotham
showMainBtn.Visible = false
showMainBtn.Parent = screenGui

-- ====== РАДИО (без изменений) ======
local radioFrame = Instance.new("Frame")
radioFrame.Size = UDim2.new(0, 350, 0, 450)
radioFrame.Position = UDim2.new(0.5, -175, 0.5, -225)
radioFrame.BackgroundColor3 = Color3.new(0.05, 0.05, 0.15)
radioFrame.BorderSizePixel = 3
radioFrame.BorderColor3 = Color3.new(0, 0.8, 1)
radioFrame.Active = true
radioFrame.Draggable = true
radioFrame.Visible = false
radioFrame.Parent = screenGui

local radioTitle = Instance.new("TextLabel")
radioTitle.Size = UDim2.new(1, 0, 0, 40)
radioTitle.BackgroundColor3 = Color3.new(0, 0.4, 0.8)
radioTitle.Text = "📻 РАДИО PHONK"
radioTitle.TextColor3 = Color3.new(1, 1, 1)
radioTitle.TextScaled = true
radioTitle.Font = Enum.Font.GothamBold
radioTitle.Parent = radioFrame

local closeRadioBtn = Instance.new("TextButton")
closeRadioBtn.Size = UDim2.new(0, 30, 0, 30)
closeRadioBtn.Position = UDim2.new(1, -35, 0, 5)
closeRadioBtn.BackgroundColor3 = Color3.new(0.8, 0.1, 0.1)
closeRadioBtn.Text = "X"
closeRadioBtn.TextColor3 = Color3.new(1, 1, 1)
closeRadioBtn.TextScaled = true
closeRadioBtn.Font = Enum.Font.GothamBold
closeRadioBtn.Parent = radioFrame

local eqFrame = Instance.new("Frame")
eqFrame.Size = UDim2.new(0.8, 0, 0, 30)
eqFrame.Position = UDim2.new(0.1, 0, 0.10, 0)
eqFrame.BackgroundColor3 = Color3.new(0.2, 0.2, 0.4)
eqFrame.BackgroundTransparency = 0.3
eqFrame.Parent = radioFrame

local eqBars = {}
for i = 1, 8 do
    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1/9, -3, 0.2, 0)
    bar.Position = UDim2.new((i-1)/8 + 0.01, 0, 0.8, 0)
    bar.BackgroundColor3 = Color3.new(0, 0.6, 1)
    bar.BackgroundTransparency = 0.2
    bar.Parent = eqFrame
    table.insert(eqBars, bar)
end

local tracks = {
    {id = "129793988394147", name = "Трек 1"},
    {id = "93184334779935", name = "Трек 2"},
    {id = "88462099891108", name = "Трек 3"},
    {id = "79203556648142", name = "Трек 4"},
    {id = "106711964990826", name = "Трек 5"},
    {id = "116704489332329", name = "Трек 6"},
    {id = "131963527641412", name = "Трек 7"},
    {id = "120108131917486", name = "Трек 8"}
}

local trackButtons = {}
for i, track in ipairs(tracks) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.28, 0, 0, 30)
    btn.Position = UDim2.new(0.05 + (i-1)%3 * 0.33, 0, 0.25 + math.floor((i-1)/3) * 0.10, 0)
    btn.BackgroundColor3 = Color3.new(0.2, 0.2, 0.4)
    btn.Text = track.name
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.TextScaled = true
    btn.Font = Enum.Font.Gotham
    btn.Parent = radioFrame
    table.insert(trackButtons, btn)
end

local radioToggleBtn = Instance.new("TextButton")
radioToggleBtn.Size = UDim2.new(0.4, 0, 0, 40)
radioToggleBtn.Position = UDim2.new(0.3, 0, 0.75, 0)
radioToggleBtn.BackgroundColor3 = Color3.new(0.2, 0.6, 0.2)
radioToggleBtn.Text = "🔊 ВКЛ"
radioToggleBtn.TextColor3 = Color3.new(1, 1, 1)
radioToggleBtn.TextScaled = true
radioToggleBtn.Font = Enum.Font.Gotham
radioToggleBtn.Parent = radioFrame

local currentTrackIndex = 1
local isRadioOn = false
local sound = Instance.new("Sound")
sound.Name = "RadioSound"
sound.Volume = 0.5
sound.Looped = true
sound.Parent = screenGui

local function loadTrack(index)
    local id = tracks[index].id
    sound.SoundId = "rbxassetid://" .. id
    pcall(function() sound:Load() end)
end

local function toggleRadio()
    isRadioOn = not isRadioOn
    if isRadioOn then
        loadTrack(currentTrackIndex)
        pcall(function() sound:Play() end)
        radioToggleBtn.Text = "🔇 ВЫКЛ"
        radioToggleBtn.BackgroundColor3 = Color3.new(0.8, 0.2, 0.2)
    else
        pcall(function() sound:Stop() end)
        radioToggleBtn.Text = "🔊 ВКЛ"
        radioToggleBtn.BackgroundColor3 = Color3.new(0.2, 0.6, 0.2)
    end
end
radioToggleBtn.MouseButton1Click:Connect(toggleRadio)

for i, btn in ipairs(trackButtons) do
    btn.MouseButton1Click:Connect(function()
        currentTrackIndex = i
        for _, b in ipairs(trackButtons) do
            b.BackgroundColor3 = Color3.new(0.2, 0.2, 0.4)
        end
        btn.BackgroundColor3 = Color3.new(0.6, 0.2, 1)
        if isRadioOn then
            loadTrack(i)
            pcall(function() sound:Play() end)
        end
    end)
end
trackButtons[1].BackgroundColor3 = Color3.new(0.6, 0.2, 1)

spawn(function()
    while wait(0.05) do
        if isRadioOn then
            for i, bar in pairs(eqBars) do
                local height = math.random(10, 100) / 100
                bar.Size = UDim2.new(1/9, -3, height, 0)
                bar.Position = UDim2.new((i-1)/8 + 0.01, 0, 1 - height, 0)
                bar.BackgroundColor3 = Color3.new(
                    math.random(0, 100)/100,
                    math.random(50, 100)/100,
                    math.random(80, 100)/100
                )
            end
        else
            for _, bar in pairs(eqBars) do
                bar.Size = UDim2.new(1/9, -3, 0.2, 0)
                bar.Position = UDim2.new(bar.Position.X.Scale, 0, 0.8, 0)
            end
        end
    end
end)

-- ====== ФЛАЙ (Скорость до 1000, шаг 5) ======
local flyFrame = Instance.new("Frame")
flyFrame.Size = UDim2.new(0, 200, 0, 130)
flyFrame.Position = UDim2.new(0.5, -100, 0.5, -65)
flyFrame.BackgroundColor3 = Color3.new(0.05, 0.1, 0.2)
flyFrame.BorderSizePixel = 2
flyFrame.BorderColor3 = Color3.new(1, 0.5, 0)
flyFrame.Active = true
flyFrame.Draggable = true
flyFrame.Visible = false
flyFrame.Parent = screenGui

local flyTitle = Instance.new("TextLabel")
flyTitle.Size = UDim2.new(1, 0, 0, 30)
flyTitle.BackgroundColor3 = Color3.new(0.6, 0.3, 0)
flyTitle.Text = "✈️ ФЛАЙ"
flyTitle.TextColor3 = Color3.new(1, 1, 1)
flyTitle.TextScaled = true
flyTitle.Font = Enum.Font.GothamBold
flyTitle.Parent = flyFrame

local closeFlyBtn = Instance.new("TextButton")
closeFlyBtn.Size = UDim2.new(0, 25, 0, 25)
closeFlyBtn.Position = UDim2.new(1, -30, 0, 3)
closeFlyBtn.BackgroundColor3 = Color3.new(0.8, 0.1, 0.1)
closeFlyBtn.Text = "X"
closeFlyBtn.TextColor3 = Color3.new(1, 1, 1)
closeFlyBtn.TextScaled = true
closeFlyBtn.Font = Enum.Font.GothamBold
closeFlyBtn.Parent = flyFrame

local flyToggleBtn = Instance.new("TextButton")
flyToggleBtn.Size = UDim2.new(0.3, 0, 0, 30)
flyToggleBtn.Position = UDim2.new(0.35, 0, 0.20, 0)
flyToggleBtn.BackgroundColor3 = Color3.new(0.2, 0.6, 0.2)
flyToggleBtn.Text = "ВКЛ"
flyToggleBtn.TextColor3 = Color3.new(1, 1, 1)
flyToggleBtn.TextScaled = true
flyToggleBtn.Font = Enum.Font.Gotham
flyToggleBtn.Parent = flyFrame

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.6, 0, 0, 25)
speedLabel.Position = UDim2.new(0.2, 0, 0.45, 0)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Скорость: 50"
speedLabel.TextColor3 = Color3.new(1, 1, 1)
speedLabel.TextScaled = true
speedLabel.Font = Enum.Font.Gotham
speedLabel.Parent = flyFrame

local speedMinus = Instance.new("TextButton")
speedMinus.Size = UDim2.new(0.15, 0, 0, 25)
speedMinus.Position = UDim2.new(0.15, 0, 0.60, 0)
speedMinus.BackgroundColor3 = Color3.new(0.8, 0.2, 0.2)
speedMinus.Text = "-"
speedMinus.TextColor3 = Color3.new(1, 1, 1)
speedMinus.TextScaled = true
speedMinus.Font = Enum.Font.GothamBold
speedMinus.Parent = flyFrame

local speedPlus = Instance.new("TextButton")
speedPlus.Size = UDim2.new(0.15, 0, 0, 25)
speedPlus.Position = UDim2.new(0.70, 0, 0.60, 0)
speedPlus.BackgroundColor3 = Color3.new(0.2, 0.8, 0.2)
speedPlus.Text = "+"
speedPlus.TextColor3 = Color3.new(1, 1, 1)
speedPlus.TextScaled = true
speedPlus.Font = Enum.Font.GothamBold
speedPlus.Parent = flyFrame

local flyEnabled = false
local flySpeedValue = 50  -- начальная скорость 50
local flyBodyVelocity = nil
local flyBodyGyro = nil
local flyConnection = nil
local animator = nil
local animTrack = nil
local planeAnimation = nil
local toggleCooldown = false

local function setupPlaneAnimation()
    local humanoid = character:FindFirstChild("Humanoid")
    if not humanoid then return end
    animator = humanoid:FindFirstChild("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = humanoid
    end
    if planeAnimation then planeAnimation:Destroy() end
    planeAnimation = Instance.new("Animation")
    planeAnimation.AnimationId = "rbxassetid://2519441845"
    planeAnimation.Parent = animator
    animTrack = animator:LoadAnimation(planeAnimation)
    animTrack.Looped = true
end

local function playPlaneAnimation()
    if animTrack then
        animTrack:Play()
        animTrack:AdjustSpeed(1)
    end
end

local function stopPlaneAnimation()
    if animTrack then
        animTrack:Stop()
    end
end

local function createFly()
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local humanoid = character:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.PlatformStand = true
    end
    setupPlaneAnimation()
    playPlaneAnimation()
    flyBodyVelocity = Instance.new("BodyVelocity")
    flyBodyVelocity.MaxForce = Vector3.new(999999, 999999, 999999)  -- огромная сила для высокой скорости
    flyBodyVelocity.Parent = hrp
    flyBodyGyro = Instance.new("BodyGyro")
    flyBodyGyro.MaxTorque = Vector3.new(999999, 999999, 999999)
    flyBodyGyro.Parent = hrp
    flyConnection = runService.Heartbeat:Connect(function()
        if not flyEnabled or not flyBodyVelocity or not flyBodyGyro then return end
        local humanoid = character:FindFirstChild("Humanoid")
        local cam = workspace.CurrentCamera
        if not humanoid or not cam then return end
        local moveDir = humanoid.MoveDirection
        local worldDir = Vector3.new(0, 0, 0)
        if moveDir.Magnitude > 0.1 then
            local localMove = cam.CFrame:VectorToObjectSpace(moveDir.Unit)
            worldDir = cam.CFrame.LookVector * (-localMove.Z) + cam.CFrame.RightVector * localMove.X
        end
        if userInput:IsKeyDown(Enum.KeyCode.Space) then
            worldDir = worldDir + Vector3.new(0, 1, 0)
        end
        if userInput:IsKeyDown(Enum.KeyCode.LeftControl) then
            worldDir = worldDir + Vector3.new(0, -1, 0)
        end
        if worldDir.Magnitude > 0 then
            worldDir = worldDir.Unit * flySpeedValue
        end
        flyBodyVelocity.Velocity = worldDir
        flyBodyGyro.CFrame = cam.CFrame
    end)
end

local function destroyFly()
    if flyBodyVelocity then flyBodyVelocity:Destroy() flyBodyVelocity = nil end
    if flyBodyGyro then flyBodyGyro:Destroy() flyBodyGyro = nil end
    if flyConnection then flyConnection:Disconnect() flyConnection = nil end
    stopPlaneAnimation()
    local humanoid = character:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.PlatformStand = false
    end
end

local function toggleFly()
    if toggleCooldown then return end
    toggleCooldown = true
    flyEnabled = not flyEnabled
    if flyEnabled then
        if not flyBodyVelocity then
            createFly()
        else
            playPlaneAnimation()
        end
        flyToggleBtn.Text = "ВЫКЛ"
        flyToggleBtn.BackgroundColor3 = Color3.new(0.8, 0.2, 0.2)
    else
        destroyFly()
        flyToggleBtn.Text = "ВКЛ"
        flyToggleBtn.BackgroundColor3 = Color3.new(0.2, 0.6, 0.2)
    end
    spawn(function()
        wait(0.5)
        toggleCooldown = false
    end)
end

flyToggleBtn.MouseButton1Click:Connect(toggleFly)
flyToggleBtn.TouchTap:Connect(toggleFly)

-- Изменение скорости (шаг 5, диапазон 1-1000)
local function changeSpeed(delta)
    flySpeedValue = math.clamp(flySpeedValue + delta, 1, 1000)
    speedLabel.Text = "Скорость: " .. flySpeedValue
end

speedMinus.MouseButton1Click:Connect(function() changeSpeed(-5) end)
speedMinus.TouchTap:Connect(function() changeSpeed(-5) end)
speedPlus.MouseButton1Click:Connect(function() changeSpeed(5) end)
speedPlus.TouchTap:Connect(function() changeSpeed(5) end)

closeFlyBtn.MouseButton1Click:Connect(function()
    flyFrame.Visible = false
    mainFrame.Visible = true
end)
closeFlyBtn.TouchTap:Connect(function()
    flyFrame.Visible = false
    mainFrame.Visible = true
end)

-- ====== ПАРЕНИЕ С ПАЛОЧКОЙ ======
local isFloating = false
local floatBodyVelocity = nil
local floatBodyGyro = nil
local floatConnection = nil

local function enableFloat()
    if flyEnabled then return end
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local humanoid = character:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.PlatformStand = true
    end
    floatBodyVelocity = Instance.new("BodyVelocity")
    floatBodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
    floatBodyVelocity.Parent = hrp
    floatBodyGyro = Instance.new("BodyGyro")
    floatBodyGyro.MaxTorque = Vector3.new(4000, 4000, 4000)
    floatBodyGyro.Parent = hrp
    floatConnection = runService.Heartbeat:Connect(function()
        if not isFloating or flyEnabled then return end
        local humanoid = character:FindFirstChild("Humanoid")
        local cam = workspace.CurrentCamera
        if not humanoid or not cam then return end
        local moveDir = humanoid.MoveDirection
        local worldDir = Vector3.new(0, 0, 0)
        if moveDir.Magnitude > 0.1 then
            local localMove = cam.CFrame:VectorToObjectSpace(moveDir.Unit)
            worldDir = cam.CFrame.LookVector * (-localMove.Z) + cam.CFrame.RightVector * localMove.X
        end
        worldDir = Vector3.new(worldDir.X, 0, worldDir.Z)
        if worldDir.Magnitude > 0 then
            worldDir = worldDir.Unit * 20
        end
        floatBodyVelocity.Velocity = worldDir
        floatBodyGyro.CFrame = cam.CFrame
    end)
    isFloating = true
end

local function disableFloat()
    if floatBodyVelocity then floatBodyVelocity:Destroy() floatBodyVelocity = nil end
    if floatBodyGyro then floatBodyGyro:Destroy() floatBodyGyro = nil end
    if floatConnection then floatConnection:Disconnect() floatConnection = nil end
    local humanoid = character:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.PlatformStand = false
    end
    isFloating = false
end

local function checkWand()
    local hasWand = character:FindFirstChild("Teleport Wand") ~= nil
    if hasWand and not flyEnabled then
        if not isFloating then enableFloat() end
    else
        if isFloating then disableFloat() end
    end
end

runService.Heartbeat:Connect(checkWand)

-- ====== СУПЕР БЕССМЕРТИЕ ======
local superGodActive = false
local godConnections = {}

local function disconnectAll()
    for _, conn in ipairs(godConnections) do
        pcall(function() conn:Disconnect() end)
    end
    godConnections = {}
end

local function enableGodMode()
    local humanoid = character:FindFirstChild("Humanoid")
    if not humanoid then return end

    pcall(function()
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
    end)

    local conn1 = humanoid.TakingDamage:Connect(function(damage)
        if superGodActive then
            damage.Amount = 0
        end
    end)
    table.insert(godConnections, conn1)

    local conn2 = humanoid.HealthChanged:Connect(function(health)
        if superGodActive and health < humanoid.MaxHealth then
            humanoid.Health = humanoid.MaxHealth
        end
    end)
    table.insert(godConnections, conn2)

    local conn3 = humanoid.Died:Connect(function()
        if superGodActive then
            wait(0.01)
            humanoid.Health = humanoid.MaxHealth
            pcall(function()
                humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
                humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
            end)
        end
    end)
    table.insert(godConnections, conn3)

    if character.BreakJoints then
        local conn4 = character.BreakJoints:Connect(function()
            if superGodActive then
                return
            end
        end)
        table.insert(godConnections, conn4)
    end

    if character.Destroy then
        local conn5 = character.Destroy:Connect(function()
            if superGodActive then
                return
            end
        end)
        table.insert(godConnections, conn5)
    end

    local conn6 = runService.Heartbeat:Connect(function()
        if not superGodActive then return end
        local h = character:FindFirstChild("Humanoid")
        if h then
            if h.Health <= 0 or h.Health < h.MaxHealth then
                h.Health = h.MaxHealth
                pcall(function()
                    h:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
                    if h:GetState() == Enum.HumanoidStateType.Dead then
                        h:ChangeState(Enum.HumanoidStateType.GettingUp)
                    end
                end)
            end
        end
    end)
    table.insert(godConnections, conn6)

    if humanoid.Kill then
        local oldKill = humanoid.Kill
        humanoid.Kill = function(self)
            if superGodActive then
                return
            else
                return oldKill(self)
            end
        end
        table.insert(godConnections, {Disconnect = function() humanoid.Kill = oldKill end})
    end

    superGodBtn.Text = "⭐ Супер Бессм. ВКЛ"
    superGodBtn.BackgroundColor3 = Color3.new(0, 0.8, 0)
end

local function disableGodMode()
    disconnectAll()
    local humanoid = character:FindFirstChild("Humanoid")
    if humanoid then
        pcall(function()
            humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
        end)
        humanoid.Health = humanoid.MaxHealth
    end
    superGodBtn.Text = "⭐ Супер Бессмертие"
    superGodBtn.BackgroundColor3 = Color3.new(0.8, 0.6, 0)
end

local function toggleSuperGod()
    superGodActive = not superGodActive
    if superGodActive then
        enableGodMode()
    else
        disableGodMode()
    end
end

superGodBtn.MouseButton1Click:Connect(toggleSuperGod)
superGodBtn.TouchTap:Connect(toggleSuperGod)

-- ====== АНТИ-ОТБРАСЫВАНИЕ ======
local antiKnockbackActive = false
local savedPartProps = {}

local function applyAntiKnockback(state)
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    if state then
        hrp.CustomPhysicalProperties = PhysicalProperties.new(1e9, 0, 0, 0, 0)
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                savedPartProps[part] = {
                    CanCollide = part.CanCollide,
                    Transparency = part.Transparency
                }
                part.CanCollide = false
                part.Transparency = 0.5
            end
        end
        antiKnockbackBtn.Text = "🛡️ Анти-толчок ВКЛ"
        antiKnockbackBtn.BackgroundColor3 = Color3.new(0.8, 0.2, 0.2)
    else
        for part, props in pairs(savedPartProps) do
            if part and part.Parent then
                part.CanCollide = props.CanCollide
                part.Transparency = props.Transparency
            end
        end
        savedPartProps = {}
        hrp.CustomPhysicalProperties = PhysicalProperties.new(1, 0.3, 0.3, 0.3, 0.3)
        antiKnockbackBtn.Text = "🛡️ Анти-толчок"
        antiKnockbackBtn.BackgroundColor3 = Color3.new(0, 0.5, 0.5)
    end
end

local function toggleAntiKnockback()
    antiKnockbackActive = not antiKnockbackActive
    applyAntiKnockback(antiKnockbackActive)
end

antiKnockbackBtn.MouseButton1Click:Connect(toggleAntiKnockback)
antiKnockbackBtn.TouchTap:Connect(toggleAntiKnockback)

character.DescendantAdded:Connect(function(part)
    if antiKnockbackActive and part:IsA("BasePart") and not savedPartProps[part] then
        savedPartProps[part] = {
            CanCollide = part.CanCollide,
            Transparency = part.Transparency
        }
        part.CanCollide = false
        part.Transparency = 0.5
    end
end)

-- ====== АНТИ-КИК/БАН ======
local antiKickActive = true
local antiBanActive = true

local function applyAntiKickBan()
    pcall(function()
        local plr = game.Players.LocalPlayer
        if plr.Kick then
            local oldKick = plr.Kick
            plr.Kick = function(self, msg)
                if antiKickActive then return end
                return oldKick(self, msg)
            end
        end
        if plr.BreakJoints then
            local oldBreak = plr.BreakJoints
            plr.BreakJoints = function(self)
                if antiBanActive then return end
                return oldBreak(self)
            end
        end
        if plr.Destroy then
            local oldDestroy = plr.Destroy
            plr.Destroy = function(self)
                if antiBanActive then return end
                return oldDestroy(self)
            end
        end
        local ts = game:GetService("TeleportService")
        if ts and ts.Teleport then
            local oldTeleport = ts.Teleport
            ts.Teleport = function(...)
                if antiKickActive then return end
                return oldTeleport(...)
            end
        end
        for _, obj in pairs(getgc(true)) do
            if type(obj) == "function" then
                local info = debug.getinfo(obj)
                if info and info.name then
                    local name = string.lower(info.name)
                    if name:find("kick") or name:find("ban") or name:find("remove") then
                        pcall(function()
                            hookfunction(obj, function(...)
                                if (antiKickActive and name:find("kick")) or (antiBanActive and name:find("ban")) then
                                    return
                                end
                                return obj(...)
                            end)
                        end)
                    end
                end
            end
        end
    end)
end

applyAntiKickBan()
runService.Heartbeat:Connect(applyAntiKickBan)

antiKickBtn.MouseButton1Click:Connect(function()
    antiKickActive = not antiKickActive
    if antiKickActive then
        antiKickBtn.Text = "✅ Анти-Кик"
        antiKickBtn.BackgroundColor3 = Color3.new(0, 0.6, 0)
    else
        antiKickBtn.Text = "❌ Анти-Кик"
        antiKickBtn.BackgroundColor3 = Color3.new(0.6, 0, 0)
    end
    applyAntiKickBan()
end)

antiBanBtn.MouseButton1Click:Connect(function()
    antiBanActive = not antiBanActive
    if antiBanActive then
        antiBanBtn.Text = "✅ Анти-Бан"
        antiBanBtn.BackgroundColor3 = Color3.new(0, 0.6, 0)
    else
        antiBanBtn.Text = "❌ Анти-Бан"
        antiBanBtn.BackgroundColor3 = Color3.new(0.6, 0, 0)
    end
    applyAntiKickBan()
end)

-- ====== УПРАВЛЕНИЕ МЕНЮ ======
closeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    showMainBtn.Visible = true
end)

hideBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    showMainBtn.Visible = true
end)

showMainBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = true
    showMainBtn.Visible = false
end)

radioBtn.MouseButton1Click:Connect(function()
    radioFrame.Visible = true
    mainFrame.Visible = false
end)

closeRadioBtn.MouseButton1Click:Connect(function()
    radioFrame.Visible = false
    mainFrame.Visible = true
end)

flyBtn.MouseButton1Click:Connect(function()
    if flyFrame.Visible then
        flyFrame.Visible = false
        mainFrame.Visible = true
    else
        flyFrame.Visible = true
        mainFrame.Visible = false
    end
end)

-- ====== ТЕЛЕПОРТ ======
local tool = Instance.new("Tool")
tool.Name = "Teleport Wand"
tool.RequiresHandle = true
tool.CanBeDropped = false

local handle = Instance.new("Part")
handle.Size = Vector3.new(1, 1, 1)
handle.Transparency = 1
handle.Anchored = true
handle.CanCollide = false
handle.Parent = tool

local function giveWand()
    if not player.Backpack:FindFirstChild("Teleport Wand") and not character:FindFirstChild("Teleport Wand") then
        local newTool = tool:Clone()
        newTool.Parent = player.Backpack
        getBtn.Text = "✅ ГОТОВО"
        getBtn.BackgroundColor3 = Color3.new(0, 0.8, 0)
        wait(1)
        getBtn.Text = "🔮 ВЗЯТЬ"
        getBtn.BackgroundColor3 = Color3.new(0, 0.5, 0.2)
    else
        getBtn.Text = "⚠️ УЖЕ ЕСТЬ"
        getBtn.BackgroundColor3 = Color3.new(0.8, 0.5, 0)
        wait(1)
        getBtn.Text = "🔮 ВЗЯТЬ"
        getBtn.BackgroundColor3 = Color3.new(0, 0.5, 0.2)
    end
end
getBtn.MouseButton1Click:Connect(giveWand)

local function teleportTo()
    if character and character:FindFirstChild("Teleport Wand") then
        local ray = Ray.new(mouse.UnitRay.Origin, mouse.UnitRay.Direction * 1000)
        local hit, pos = workspace:FindPartOnRay(ray, character, false, true)
        if pos then
            local hrp = character:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
                local ring = Instance.new("Part")
                ring.Size = Vector3.new(2, 0.2, 2)
                ring.CFrame = CFrame.new(pos + Vector3.new(0, 0.5, 0))
                ring.Anchored = true
                ring.CanCollide = false
                ring.BrickColor = BrickColor.new("Bright violet")
                ring.Material = Enum.Material.Neon
                ring.Transparency = 0.3
                ring.Parent = workspace
                game:GetService("Debris"):AddItem(ring, 1.5)
                spawn(function()
                    for i = 1, 20 do
                        ring.Size = ring.Size + Vector3.new(0.2, 0, 0.2)
                        ring.Transparency = ring.Transparency + 0.04
                        wait(0.05)
                    end
                    ring:Destroy()
                end)
            end
        end
    else
        getBtn.Text = "⚠️ ВОЗЬМИ СНАЧАЛА"
        getBtn.BackgroundColor3 = Color3.new(0.8, 0.1, 0.1)
        wait(1.5)
        getBtn.Text = "🔮 ВЗЯТЬ"
        getBtn.BackgroundColor3 = Color3.new(0, 0.5, 0.2)
    end
end

mouse.Button1Down:Connect(teleportTo)
userInput.TouchTap:Connect(teleportTo)

-- Переприменение после респавна
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    wait(0.5)
    if player.Backpack:FindFirstChild("Teleport Wand") then
        player.Backpack:FindFirstChild("Teleport Wand").Parent = character
    end
    if antiKnockbackActive then applyAntiKnockback(true) end
    if superGodActive then
        disconnectAll()
        wait(0.3)
        enableGodMode()
    end
end)

print("✅ Обновлено: скорость флая до 1000, шаг 5, MaxForce увеличен!")
