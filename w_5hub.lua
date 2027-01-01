if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "Aimbot Script",
    LoadingTitle = "Loading Script...",
    LoadingSubtitle = "By w_5",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "w_5_AimbotFolder",
        FileName = "w_5_Config"
    },
    KeySystem = false,
})

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local AimbotEnabled = false
local SilentAimEnabled = false
local QuickAimGuiEnabled = false
local ShowFOVCircle = true
local WallCheckEnabled = false
local SmoothAimEnabled = false
local SmoothnessValue = 12
local AimTargetMode = "Head"
local FOVRadius = 100
local MaxDistance = 500
local LastRandomPart = "HumanoidRootPart"
local RandomSwitchTimer = 0
local LockedTarget = nil
local SilentAimWasRotating = false

local ManualTeammates = {}
local TeamCheckEnabled = false
local LockTeam = false

local LoopPlayerESPEnabled = false
local ShopESPEnabled = false
local GiftESPEnabled = false
local TrashESPEnabled = false
local ChestESPEnabled = false
local ESPHPEnabled = false
local ESPDistEnabled = false
local ESPNameEnabled = false

local PlayerHighlights = {}
local PlayerBillboards = {}
local ShopESPObjects = {}
local GiftESPObjects = {}
local TrashESPObjects = {}
local ChestESPObjects = {}

local MobileShiftLockGuiEnabled = false
local MobileShiftLockActive = false
local ShiftLockPosLocked = false
local ShiftLockButtonSize = 64

local FOVDrawing = Drawing.new("Circle")
FOVDrawing.Visible = false
FOVDrawing.Transparency = 0.7
FOVDrawing.Thickness = 2
FOVDrawing.Color = Color3.fromRGB(255, 0, 0)
FOVDrawing.Filled = false
FOVDrawing.NumSides = 64

local AimbotTab = Window:CreateTab("Aimbot", 4483362458)
local TeamTab = Window:CreateTab("Teams", 4483362458)
local ESPTab = Window:CreateTab("ESP", 4483362458)
local VisualsTab = Window:CreateTab("Visuals", 4483362458)
local ShiftScriptTab = Window:CreateTab("Shift Lock & Another Script", 4483362458)
local ConfigTab = Window:CreateTab("Configs", 4483362458)
local CreditsTab = Window:CreateTab("Credits", 4483362458)

local QuickAimGui = Instance.new("ScreenGui")
QuickAimGui.Name = "w_5_QuickAimGui"
QuickAimGui.ResetOnSpawn = false
QuickAimGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
QuickAimGui.Enabled = false

local QuickAimBtn = Instance.new("TextButton")
QuickAimBtn.Name = "QuickAimButton"
QuickAimBtn.Size = UDim2.new(0, 62, 0, 62)
QuickAimBtn.Position = UDim2.new(0.82, 0, 0.40, 0)
QuickAimBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
QuickAimBtn.BackgroundTransparency = 0.2
QuickAimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
QuickAimBtn.Text = "AIM\nOFF"
QuickAimBtn.Font = Enum.Font.GothamBold
QuickAimBtn.TextSize = 13
QuickAimBtn.AutoButtonColor = false
QuickAimBtn.Parent = QuickAimGui

local QuickAimCorner = Instance.new("UICorner")
QuickAimCorner.CornerRadius = UDim.new(1, 0)
QuickAimCorner.Parent = QuickAimBtn

local QuickAimStroke = Instance.new("UIStroke")
QuickAimStroke.Color = Color3.fromRGB(255, 80, 80)
QuickAimStroke.Thickness = 2
QuickAimStroke.Transparency = 0.25
QuickAimStroke.Parent = QuickAimBtn

pcall(function()
    QuickAimGui.Parent = game:GetService("CoreGui")
end)
if not QuickAimGui.Parent then
    QuickAimGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local function UpdateQuickAimVisual()
    if AimbotEnabled then
        QuickAimBtn.Text = "AIM\nON"
        QuickAimBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
        QuickAimStroke.Color = Color3.fromRGB(255, 160, 160)
    else
        QuickAimBtn.Text = "AIM\nOFF"
        QuickAimBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
        QuickAimStroke.Color = Color3.fromRGB(255, 80, 80)
    end
end

local aimDragging = false
local aimDragStart = Vector2.zero
local aimStartPos = UDim2.new()
local aimMovedDist = 0

QuickAimBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        aimDragging = true
        aimDragStart = Vector2.new(input.Position.X, input.Position.Y)
        aimStartPos = QuickAimBtn.Position
        aimMovedDist = 0
    end
end)

QuickAimBtn.InputChanged:Connect(function(input)
    if aimDragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1) then
        local currentPos = Vector2.new(input.Position.X, input.Position.Y)
        local delta = currentPos - aimDragStart
        aimMovedDist = delta.Magnitude
        QuickAimBtn.Position = UDim2.new(
            aimStartPos.X.Scale,
            aimStartPos.X.Offset + delta.X,
            aimStartPos.Y.Scale,
            aimStartPos.Y.Offset + delta.Y
        )
    end
end)

AimbotTab:CreateSection("Aimbot Main")

local AimbotMainToggle = AimbotTab:CreateToggle({
    Name = "Enable Aimbot",
    CurrentValue = false,
    Flag = "AimbotToggle",
    Callback = function(Value)
        AimbotEnabled = Value
        if not Value and not SilentAimEnabled then
            LockedTarget = nil
        end
        UpdateQuickAimVisual()
    end,
})

AimbotTab:CreateToggle({
    Name = "Silent Aim (Player Faces Enemy Only)",
    CurrentValue = false,
    Flag = "SilentAimToggle",
    Callback = function(Value)
        SilentAimEnabled = Value
        if not Value then
            if not AimbotEnabled then
                LockedTarget = nil
            end
            if SilentAimWasRotating then
                SilentAimWasRotating = false
                local char = LocalPlayer.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if hum and not (MobileShiftLockGuiEnabled and MobileShiftLockActive) then
                    hum.AutoRotate = true
                end
            end
        end
    end,
})

QuickAimBtn.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        local wasDrag = aimDragging and aimMovedDist > 8
        aimDragging = false
        if not wasDrag then
            AimbotEnabled = not AimbotEnabled
            if not AimbotEnabled and not SilentAimEnabled then
                LockedTarget = nil
            end
            UpdateQuickAimVisual()
            pcall(function()
                AimbotMainToggle:Set(AimbotEnabled)
            end)
        end
    end
end)

AimbotTab:CreateToggle({
    Name = "Quick Aimbot Floating Button",
    CurrentValue = false,
    Flag = "QuickAimBtnToggle",
    Callback = function(Value)
        QuickAimGuiEnabled = Value
        QuickAimGui.Enabled = Value
    end,
})

AimbotTab:CreateDropdown({
    Name = "Aim Target Part",
    Options = {"Head", "Body", "Left Arm", "Right Arm", "Left Leg", "Right Leg", "Random Body"},
    CurrentOption = "Head",
    Flag = "AimTargetDropdown",
    Callback = function(Option)
        if type(Option) == "table" then
            AimTargetMode = Option[1] or "Head"
        else
            AimTargetMode = Option
        end
    end,
})

AimbotTab:CreateToggle({
    Name = "Legit Aim (Smooth Turn & Lock)",
    CurrentValue = false,
    Flag = "SmoothAimToggle",
    Callback = function(Value)
        SmoothAimEnabled = Value
    end,
})

AimbotTab:CreateSlider({
    Name = "Legit Aim Turn Speed",
    Range = {5, 30},
    Increment = 1,
    CurrentValue = 12,
    Flag = "SmoothSpeedSlider",
    Callback = function(Value)
        SmoothnessValue = Value
    end,
})

AimbotTab:CreateToggle({
    Name = "Show FOV Circle",
    CurrentValue = true,
    Flag = "FOVShowToggle",
    Callback = function(Value)
        ShowFOVCircle = Value
    end,
})

AimbotTab:CreateSlider({
    Name = "FOV Radius",
    Range = {100, 120},
    Increment = 1,
    CurrentValue = 100,
    Flag = "FOVSlider",
    Callback = function(Value)
        FOVRadius = Value
        FOVDrawing.Radius = Value
    end,
})

AimbotTab:CreateToggle({
    Name = "Wall Check",
    CurrentValue = false,
    Flag = "WallCheckToggle",
    Callback = function(Value)
        WallCheckEnabled = Value
    end,
})

TeamTab:CreateSection("Team Management")

TeamTab:CreateToggle({
    Name = "Enable Team Check",
    CurrentValue = false,
    Flag = "TeamCheckToggle",
    Callback = function(Value)
        TeamCheckEnabled = Value
    end,
})

TeamTab:CreateParagraph({
    Title = "How to select teammates",
    Content = "Turn on Team Check, click directly on a player, type their name below, or pick them from the server list."
})

local typedName = ""
TeamTab:CreateInput({
    Name = "Add Teammate by Name/Username",
    PlaceholderText = "Type username or part of name...",
    RemoveTextAfterFocusLost = false,
    Callback = function(Text)
        typedName = Text
    end,
})

TeamTab:CreateButton({
    Name = "Add Typed Teammate",
    Callback = function()
        if LockTeam then
            Rayfield:Notify({Title = "Error", Content = "Team is locked!", Duration = 2})
            return
        end
        local found = false
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                if string.find(string.lower(player.Name), string.lower(typedName)) or string.find(string.lower(player.DisplayName), string.lower(typedName)) then
                    ManualTeammates[player] = true
                    found = true
                    Rayfield:Notify({
                        Title = "Teammate Added",
                        Content = "Added " .. player.Name .. " (" .. player.DisplayName .. ")",
                        Duration = 2,
                    })
                end
            end
        end
        if not found then
            Rayfield:Notify({Title = "Not Found", Content = "No player matches '" .. typedName .. "'", Duration = 2})
        end
    end,
})

TeamTab:CreateSection("Server Players List")

local function GetPlayerNames()
    local list = {}
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            table.insert(list, player.Name .. " (" .. player.DisplayName .. ")")
        end
    end
    if #list == 0 then table.insert(list, "No other players") end
    return list
end

local selectedDropdownPlayer = nil
local playerDropdown = TeamTab:CreateDropdown({
    Name = "Select Player in Server",
    Options = GetPlayerNames(),
    CurrentOption = "Select Player",
    Flag = "ServerPlayerDropdown",
    Callback = function(Option)
        if type(Option) == "table" then
            selectedDropdownPlayer = Option[1]
        else
            selectedDropdownPlayer = Option
        end
    end,
})

TeamTab:CreateButton({
    Name = "Add Selected Player from List",
    Callback = function()
        if LockTeam then
            Rayfield:Notify({Title = "Error", Content = "Team is locked!", Duration = 2})
            return
        end
        if selectedDropdownPlayer and selectedDropdownPlayer ~= "Select Player" and selectedDropdownPlayer ~= "No other players" then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and (player.Name .. " (" .. player.DisplayName .. ")") == selectedDropdownPlayer then
                    ManualTeammates[player] = true
                    Rayfield:Notify({
                        Title = "Teammate Added",
                        Content = "Added " .. player.Name,
                        Duration = 2,
                    })
                end
            end
        end
    end,
})

task.spawn(function()
    while true do
        task.wait(2)
        pcall(function()
            playerDropdown:Refresh(GetPlayerNames())
        end)
    end
end)

TeamTab:CreateSection("Team Controls")

TeamTab:CreateToggle({
    Name = "Lock Team",
    CurrentValue = false,
    Flag = "LockTeamToggle",
    Callback = function(Value)
        LockTeam = Value
    end,
})

TeamTab:CreateButton({
    Name = "Refresh Team List",
    Callback = function()
        ManualTeammates = {}
        LockedTarget = nil
        Rayfield:Notify({
            Title = "Refreshed",
            Content = "Teammate list has been cleared!",
            Duration = 3,
        })
    end,
})

local function RemovePlayerESP(player)
    if PlayerHighlights[player] then
        pcall(function() PlayerHighlights[player]:Destroy() end)
        PlayerHighlights[player] = nil
    end
    if PlayerBillboards[player] then
        pcall(function() PlayerBillboards[player]:Destroy() end)
        PlayerBillboards[player] = nil
    end
end

local function ClearAllPlayerESP()
    for player, _ in pairs(PlayerHighlights) do
        RemovePlayerESP(player)
    end
    for player, _ in pairs(PlayerBillboards) do
        RemovePlayerESP(player)
    end
end

local function ClearObjectESPList(list)
    for _, item in pairs(list) do
        if item.Highlight then pcall(function() item.Highlight:Destroy() end) end
        if item.Billboard then pcall(function() item.Billboard:Destroy() end) end
    end
    table.clear(list)
end

local function IsExactNameMatch(objName, exactName)
    return string.lower(objName) == string.lower(exactName)
end

local function ScanExactESP(exactName, tagText, fillCol, outlineCol, textCol, targetList)
    ClearObjectESPList(targetList)
    local seenAdornees = {}

    for _, obj in pairs(Workspace:GetDescendants()) do
        if (obj:IsA("Model") or obj:IsA("BasePart")) and IsExactNameMatch(obj.Name, exactName) then
            local adornee = nil
            if obj:IsA("Model") then
                adornee = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
            elseif obj:IsA("BasePart") then
                adornee = obj
            end

            local parentModel = obj:FindFirstAncestorOfClass("Model")
            local isPlayerChar = (parentModel and Players:GetPlayerFromCharacter(parentModel) ~= nil) or (Players:GetPlayerFromCharacter(obj) ~= nil)

            if adornee and not seenAdornees[adornee] and not isPlayerChar then
                seenAdornees[adornee] = true

                local hl = Instance.new("Highlight")
                hl.FillColor = fillCol
                hl.OutlineColor = outlineCol
                hl.FillTransparency = 0.72
                hl.OutlineTransparency = 0.25
                hl.Adornee = obj
                hl.Parent = obj

                local bb = Instance.new("BillboardGui")
                bb.Size = UDim2.new(0, 190, 0, 36)
                bb.StudsOffset = Vector3.new(0, 3, 0)
                bb.AlwaysOnTop = true
                bb.Adornee = adornee

                local lbl = Instance.new("TextLabel")
                lbl.Size = UDim2.new(1, 0, 1, 0)
                lbl.BackgroundTransparency = 1
                lbl.TextColor3 = textCol
                lbl.TextStrokeTransparency = 0
                lbl.TextSize = 13
                lbl.Font = Enum.Font.GothamBold
                lbl.Name = "ESPLabel"
                lbl.Text = tagText .. " " .. obj.Name
                lbl.Parent = bb

                bb.Parent = adornee

                table.insert(targetList, {
                    Highlight = hl,
                    Billboard = bb,
                    Label = lbl,
                    Adornee = adornee,
                    BaseName = tagText .. " " .. obj.Name
                })
            end
        end
    end
end

local function ScanWorldESP(keywords, tagText, fillCol, outlineCol, textCol, targetList)
    ClearObjectESPList(targetList)
    local seenAdornees = {}

    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") or obj:IsA("BasePart") then
            local lowerName = string.lower(obj.Name)
            local matched = false
            for _, kw in pairs(keywords) do
                if string.find(lowerName, kw, 1, true) then
                    matched = true
                    break
                end
            end

            if matched then
                local adornee = nil
                if obj:IsA("Model") then
                    adornee = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
                elseif obj:IsA("BasePart") then
                    adornee = obj
                end

                local parentModel = obj:FindFirstAncestorOfClass("Model")
                local isPlayerChar = (parentModel and Players:GetPlayerFromCharacter(parentModel) ~= nil) or (Players:GetPlayerFromCharacter(obj) ~= nil)

                if adornee and not seenAdornees[adornee] and not isPlayerChar then
                    seenAdornees[adornee] = true

                    local hl = Instance.new("Highlight")
                    hl.FillColor = fillCol
                    hl.OutlineColor = outlineCol
                    hl.FillTransparency = 0.72
                    hl.OutlineTransparency = 0.25
                    hl.Adornee = obj
                    hl.Parent = obj

                    local bb = Instance.new("BillboardGui")
                    bb.Size = UDim2.new(0, 190, 0, 36)
                    bb.StudsOffset = Vector3.new(0, 3, 0)
                    bb.AlwaysOnTop = true
                    bb.Adornee = adornee

                    local lbl = Instance.new("TextLabel")
                    lbl.Size = UDim2.new(1, 0, 1, 0)
                    lbl.BackgroundTransparency = 1
                    lbl.TextColor3 = textCol
                    lbl.TextStrokeTransparency = 0
                    lbl.TextSize = 13
                    lbl.Font = Enum.Font.GothamBold
                    lbl.Name = "ESPLabel"
                    lbl.Text = tagText .. " " .. obj.Name
                    lbl.Parent = bb

                    bb.Parent = adornee

                    table.insert(targetList, {
                        Highlight = hl,
                        Billboard = bb,
                        Label = lbl,
                        Adornee = adornee,
                        BaseName = tagText .. " " .. obj.Name
                    })
                end
            end
        end
    end
end

local function RefreshShopESP()
    if not ShopESPEnabled then
        ClearObjectESPList(ShopESPObjects)
        return
    end
    ScanWorldESP(
        {"shop", "store", "vendor", "merchant", "market", "upgrade", "weapon", "gun", "crate", "buy", "sell"},
        "[SHOP]",
        Color3.fromRGB(255, 200, 0),
        Color3.fromRGB(255, 230, 80),
        Color3.fromRGB(255, 220, 70),
        ShopESPObjects
    )
end

local function RefreshGiftESP()
    if not GiftESPEnabled then
        ClearObjectESPList(GiftESPObjects)
        return
    end
    ScanExactESP(
        "gift",
        "[GIFT]",
        Color3.fromRGB(0, 220, 255),
        Color3.fromRGB(120, 240, 255),
        Color3.fromRGB(90, 235, 255),
        GiftESPObjects
    )
end

local function RefreshTrashESP()
    if not TrashESPEnabled then
        ClearObjectESPList(TrashESPObjects)
        return
    end
    ScanExactESP(
        "trash",
        "[TRASH]",
        Color3.fromRGB(180, 120, 70),
        Color3.fromRGB(220, 165, 110),
        Color3.fromRGB(225, 175, 120),
        TrashESPObjects
    )
end

local function RefreshChestESP()
    if not ChestESPEnabled then
        ClearObjectESPList(ChestESPObjects)
        return
    end
    ScanExactESP(
        "chest",
        "[CHEST]",
        Color3.fromRGB(255, 140, 0),
        Color3.fromRGB(255, 195, 70),
        Color3.fromRGB(255, 185, 60),
        ChestESPObjects
    )
end

ESPTab:CreateSection("ESP Core, Shop & World Items")

ESPTab:CreateToggle({
    Name = "1. Loop Player ESP (Auto Join/Leave)",
    CurrentValue = false,
    Flag = "LoopPlayerESPToggle",
    Callback = function(Value)
        LoopPlayerESPEnabled = Value
        if not Value then
            ClearAllPlayerESP()
        end
    end,
})

ESPTab:CreateToggle({
    Name = "2. Shop ESP",
    CurrentValue = false,
    Flag = "ShopESPToggle",
    Callback = function(Value)
        ShopESPEnabled = Value
        if Value then
            RefreshShopESP()
        else
            ClearObjectESPList(ShopESPObjects)
        end
    end,
})

ESPTab:CreateToggle({
    Name = "Gift ESP (Exact: gift)",
    CurrentValue = false,
    Flag = "GiftESPToggle",
    Callback = function(Value)
        GiftESPEnabled = Value
        if Value then
            RefreshGiftESP()
        else
            ClearObjectESPList(GiftESPObjects)
        end
    end,
})

ESPTab:CreateToggle({
    Name = "Trash ESP (Exact: trash)",
    CurrentValue = false,
    Flag = "TrashESPToggle",
    Callback = function(Value)
        TrashESPEnabled = Value
        if Value then
            RefreshTrashESP()
        else
            ClearObjectESPList(TrashESPObjects)
        end
    end,
})

ESPTab:CreateToggle({
    Name = "Chest ESP (Exact: chest)",
    CurrentValue = false,
    Flag = "ChestESPToggle",
    Callback = function(Value)
        ChestESPEnabled = Value
        if Value then
            RefreshChestESP()
        else
            ClearObjectESPList(ChestESPObjects)
        end
    end,
})

ESPTab:CreateSection("ESP Info Overlays (Combinable)")

ESPTab:CreateToggle({
    Name = "3. ESP HP",
    CurrentValue = false,
    Flag = "ESPHPToggle",
    Callback = function(Value)
        ESPHPEnabled = Value
    end,
})

ESPTab:CreateToggle({
    Name = "4. ESP Distance",
    CurrentValue = false,
    Flag = "ESPDistToggle",
    Callback = function(Value)
        ESPDistEnabled = Value
    end,
})

ESPTab:CreateToggle({
    Name = "5. ESP Name (@Username)",
    CurrentValue = false,
    Flag = "ESPNameToggle",
    Callback = function(Value)
        ESPNameEnabled = Value
    end,
})

VisualsTab:CreateSection("Camera & Player Settings")

VisualsTab:CreateButton({
    Name = "Fix Camera",
    Callback = function()
        pcall(function()
            Camera = Workspace.CurrentCamera
            LocalPlayer.CameraMode = Enum.CameraMode.Classic
            LocalPlayer.DevComputerCameraMode = Enum.DevComputerCameraMode.Classic
            LocalPlayer.DevTouchCameraMode = Enum.DevTouchCameraMode.Classic
            LocalPlayer.CameraMaxZoomDistance = 400
            LocalPlayer.CameraMinZoomDistance = 0.5
            Camera.CameraType = Enum.CameraType.Custom
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                Camera.CameraSubject = hum
            end
            Rayfield:Notify({
                Title = "Camera Fixed",
                Content = "Camera rotation and third-person view restored!",
                Duration = 3,
            })
        end)
    end,
})

VisualsTab:CreateButton({
    Name = "Fix Movement",
    Callback = function()
        pcall(function()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hum then
                hum.PlatformStand = false
                hum.Sit = false
                hum.WalkSpeed = 16
                hum.JumpPower = 50
                hum.JumpHeight = 7.2
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
            if hrp then
                hrp.Anchored = false
                hrp.AssemblyLinearVelocity = Vector3.zero
                hrp.AssemblyAngularVelocity = Vector3.zero
            end
            if char then
                for _, part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.Anchored = false
                    end
                end
            end
            Rayfield:Notify({
                Title = "Movement Fixed",
                Content = "Character movement controls restored!",
                Duration = 3,
            })
        end)
    end,
})

local HidePlayerEnabled = false
local OriginalTransparencies = {}

local function SetCharacterVisibility(invisible)
    local char = LocalPlayer.Character
    if not char then return end
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") or part:IsA("Decal") then
            if invisible then
                if OriginalTransparencies[part] == nil then
                    OriginalTransparencies[part] = part.Transparency
                end
                part.Transparency = 1
            else
                if OriginalTransparencies[part] ~= nil then
                    part.Transparency = OriginalTransparencies[part]
                elseif part.Name == "HumanoidRootPart" then
                    part.Transparency = 1
                else
                    part.Transparency = 0
                end
            end
        end
    end
    if not invisible then
        OriginalTransparencies = {}
    end
end

VisualsTab:CreateToggle({
    Name = "Hide My Player (Invisible)",
    CurrentValue = false,
    Flag = "HidePlayerToggle",
    Callback = function(Value)
        HidePlayerEnabled = Value
        pcall(function()
            SetCharacterVisibility(Value)
        end)
    end,
})

LocalPlayer.CharacterAdded:Connect(function()
    OriginalTransparencies = {}
    SilentAimWasRotating = false
    if HidePlayerEnabled then
        task.wait(0.2)
        pcall(function()
            SetCharacterVisibility(true)
        end)
    end
end)

ShiftScriptTab:CreateSection("Mobile Shift Lock")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "w_5_MobileShiftLockGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Enabled = false

local ShiftBtn = Instance.new("TextButton")
ShiftBtn.Name = "ShiftLockButton"
ShiftBtn.Size = UDim2.new(0, ShiftLockButtonSize, 0, ShiftLockButtonSize)
ShiftBtn.Position = UDim2.new(0.82, 0, 0.55, 0)
ShiftBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
ShiftBtn.BackgroundTransparency = 0.2
ShiftBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ShiftBtn.Text = "SL\nOFF"
ShiftBtn.Font = Enum.Font.GothamBold
ShiftBtn.TextSize = 14
ShiftBtn.AutoButtonColor = false
ShiftBtn.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(1, 0)
UICorner.Parent = ShiftBtn

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(255, 255, 255)
UIStroke.Thickness = 2
UIStroke.Transparency = 0.35
UIStroke.Parent = ShiftBtn

pcall(function()
    local coreGui = game:GetService("CoreGui")
    ScreenGui.Parent = coreGui
end)
if not ScreenGui.Parent then
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local function UpdateShiftLockVisual()
    if MobileShiftLockActive then
        ShiftBtn.Text = "SL\nON"
        ShiftBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 90)
        UIStroke.Color = Color3.fromRGB(120, 255, 160)
    else
        ShiftBtn.Text = "SL\nOFF"
        ShiftBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
        UIStroke.Color = ShiftLockPosLocked and Color3.fromRGB(255, 180, 40) or Color3.fromRGB(255, 255, 255)
    end
end

local dragging = false
local dragStart = Vector2.zero
local startPos = UDim2.new()
local movedDistance = 0

ShiftBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if not ShiftLockPosLocked then
            dragging = true
            dragStart = Vector2.new(input.Position.X, input.Position.Y)
            startPos = ShiftBtn.Position
            movedDistance = 0
        end
    end
end)

ShiftBtn.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1) then
        local currentPos = Vector2.new(input.Position.X, input.Position.Y)
        local delta = currentPos - dragStart
        movedDistance = delta.Magnitude
        ShiftBtn.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

ShiftBtn.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        local wasDrag = dragging and movedDistance > 8
        dragging = false
        if not wasDrag then
            MobileShiftLockActive = not MobileShiftLockActive
            UpdateShiftLockVisual()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.AutoRotate = not MobileShiftLockActive
            end
        end
    end
end)

ShiftScriptTab:CreateToggle({
    Name = "1. Mobile Shift Lock Button",
    CurrentValue = false,
    Flag = "MobileShiftLockToggle",
    Callback = function(Value)
        MobileShiftLockGuiEnabled = Value
        ScreenGui.Enabled = Value
        if not Value then
            MobileShiftLockActive = false
            UpdateShiftLockVisual()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.AutoRotate = true
            end
        end
    end,
})

ShiftScriptTab:CreateSlider({
    Name = "Shift Lock Button Size",
    Range = {42, 110},
    Increment = 2,
    CurrentValue = 64,
    Flag = "ShiftLockSizeSlider",
    Callback = function(Value)
        ShiftLockButtonSize = Value
        ShiftBtn.Size = UDim2.new(0, Value, 0, Value)
        ShiftBtn.TextSize = math.clamp(math.floor(Value * 0.22), 11, 24)
    end,
})

ShiftScriptTab:CreateToggle({
    Name = "2. Lock Shift Lock Position",
    CurrentValue = false,
    Flag = "LockShiftLockPosToggle",
    Callback = function(Value)
        ShiftLockPosLocked = Value
        dragging = false
        UpdateShiftLockVisual()
    end,
})

ShiftScriptTab:CreateSection("3. Another Script")

ShiftScriptTab:CreateButton({
    Name = "moondiety hub [universal]",
    Callback = function()
        loadstring(game:HttpGet("https://moondiety.com/loader"))()
    end,
})

ShiftScriptTab:CreateButton({
    Name = "Anti Lag",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/w5emperor/anti-lag/main/Main.lua"))()
    end,
})

ShiftScriptTab:CreateButton({
    Name = "Fly GUI V4",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/linhmcfake/Script/refs/heads/main/FLYGUIV4"))()
    end,
})

ShiftScriptTab:CreateButton({
    Name = "Fly GUI V3",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.txt"))()
    end,
})

ShiftScriptTab:CreateButton({
    Name = "Hitbox Script",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/ItfO0tdg/raw"))()
    end,
})

ShiftScriptTab:CreateButton({
    Name = "FE emote and anim [only r15]",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/7yd7/Hub/refs/heads/Branch/GUIS/Emotes.lua"))()
    end,
})

ConfigTab:CreateSection("Configuration Manager")

local selectedConfigSlot = "Config 1"
ConfigTab:CreateDropdown({
    Name = "Select Slot",
    Options = {"Config 1", "Config 2", "Config 3", "Config 4", "Config 5"},
    CurrentOption = "Config 1",
    Flag = "ConfigSlotDropdown",
    Callback = function(Option)
        if type(Option) == "table" then
            selectedConfigSlot = Option[1] or "Config 1"
        else
            selectedConfigSlot = Option
        end
    end,
})

ConfigTab:CreateButton({
    Name = "Save Current Settings",
    Callback = function()
        pcall(function()
            Rayfield:SaveConfiguration()
            Rayfield:Notify({Title = "Saved", Content = "Successfully saved settings to " .. selectedConfigSlot, Duration = 3})
        end)
    end,
})

ConfigTab:CreateButton({
    Name = "Load Settings",
    Callback = function()
        pcall(function()
            Rayfield:LoadConfiguration()
            Rayfield:Notify({Title = "Loaded", Content = "Successfully loaded settings from " .. selectedConfigSlot, Duration = 3})
        end)
    end,
})

CreditsTab:CreateSection("Credits")
CreditsTab:CreateParagraph({
    Title = "Developer Information",
    Content = "Menu created and developed entirely by w_5."
})

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and TeamCheckEnabled and not LockTeam then
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            local mouse = LocalPlayer:GetMouse()
            local target = mouse.Target
            if target and target.Parent then
                local character = target.Parent
                local player = Players:GetPlayerFromCharacter(character)
                if player and player ~= LocalPlayer then
                    if not ManualTeammates[player] then
                        ManualTeammates[player] = true
                        Rayfield:Notify({
                            Title = "Teammate Added",
                            Content = "Added " .. player.Name .. " instantly.",
                            Duration = 2,
                        })
                    end
                end
            end
        end
    end
end)

local function GetAimPart(character)
    if not character then return nil end

    local mode = AimTargetMode
    if mode == "Random Body" then
        mode = LastRandomPart
    end

    if mode == "Head" then
        return character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
    elseif mode == "Body" then
        return character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso") or character:FindFirstChild("HumanoidRootPart")
    elseif mode == "Left Arm" then
        return character:FindFirstChild("LeftUpperArm") or character:FindFirstChild("Left Arm") or character:FindFirstChild("HumanoidRootPart")
    elseif mode == "Right Arm" then
        return character:FindFirstChild("RightUpperArm") or character:FindFirstChild("Right Arm") or character:FindFirstChild("HumanoidRootPart")
    elseif mode == "Left Leg" then
        return character:FindFirstChild("LeftUpperLeg") or character:FindFirstChild("Left Leg") or character:FindFirstChild("HumanoidRootPart")
    elseif mode == "Right Leg" then
        return character:FindFirstChild("RightUpperLeg") or character:FindFirstChild("Right Leg") or character:FindFirstChild("HumanoidRootPart")
    end

    return character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head")
end

local function BuildLevelLookCFrame(camPos, targetPos)
    local forward = (targetPos - camPos)
    if forward.Magnitude < 0.0001 then
        return CFrame.lookAt(camPos, targetPos, Vector3.yAxis)
    end
    forward = forward.Unit
    local right = forward:Cross(Vector3.yAxis)
    if right.Magnitude < 0.0001 then
        right = Vector3.xAxis
    else
        right = right.Unit
    end
    local up = right:Cross(forward).Unit
    return CFrame.fromMatrix(camPos, right, up, -forward)
end

local function ComputeAlignedAimPos(aimPart)
    local camPos = Camera.CFrame.Position
    local rawTargetPos = aimPart.Position
    local toTarget = rawTargetPos - camPos
    local dist = toTarget.Magnitude
    if dist < 0.001 then
        return rawTargetPos
    end

    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local levelCFrame = BuildLevelLookCFrame(camPos, rawTargetPos)
    local rightAxis = levelCFrame.RightVector

    local autoRightBias = 0
    if hrp then
        local camToChar = hrp.Position - camPos
        local lateralChar = camToChar:Dot(rightAxis)
        local forwardDist = math.max(camToChar:Dot(levelCFrame.LookVector), 1)
        if lateralChar > 0.15 then
            autoRightBias = -math.clamp((lateralChar / forwardDist) * (dist * 0.22), 0, 1.35)
        end
    end

    return rawTargetPos + (rightAxis * autoRightBias)
end

local function IsVisible(targetPart)
    if not WallCheckEnabled then return true end
    local origin = Camera.CFrame.Position
    local direction = (targetPart.Position - origin).Unit * (targetPart.Position - origin).Magnitude
    local raycastParams = RaycastParams.new()
    raycastParams.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams.IgnoreWater = true

    local result = Workspace:Raycast(origin, direction, raycastParams)
    if result then
        local hitPart = result.Instance
        if hitPart:IsDescendantOf(targetPart.Parent) then
            return true
        end
        return false
    end
    return true
end

local function IsValidTarget(player)
    if not player or player == LocalPlayer then return false, nil end
    if TeamCheckEnabled and ManualTeammates[player] then return false, nil end
    local char = player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    local aimPart = GetAimPart(char)
    if not hrp or not humanoid or humanoid.Health <= 0 or not aimPart then return false, nil end
    if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return false, nil end

    local distance = (hrp.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
    if distance > MaxDistance then return false, nil end

    local aimPos = ComputeAlignedAimPos(aimPart)
    local screenPoint, onScreen = Camera:WorldToViewportPoint(aimPos)
    if not onScreen then return false, nil end

    local centerPos = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local distToCenter = (Vector2.new(screenPoint.X, screenPoint.Y) - centerPos).Magnitude
    if distToCenter > FOVRadius then return false, nil end
    if not IsVisible(aimPart) then return false, nil end

    return true, aimPart, distToCenter
end

local function GetClosestPlayerInFOV()
    if LockedTarget then
        local ok, lockedPart = IsValidTarget(LockedTarget)
        if ok and lockedPart then
            return LockedTarget, lockedPart
        else
            LockedTarget = nil
        end
    end

    local closestPlayer = nil
    local closestPart = nil
    local shortestDistance = FOVRadius

    for _, player in pairs(Players:GetPlayers()) do
        local ok, aimPart, distToCenter = IsValidTarget(player)
        if ok and aimPart and distToCenter < shortestDistance then
            shortestDistance = distToCenter
            closestPlayer = player
            closestPart = aimPart
        end
    end

    LockedTarget = closestPlayer
    return closestPlayer, closestPart
end

Players.PlayerAdded:Connect(function(player)
    if LoopPlayerESPEnabled then
        RemovePlayerESP(player)
    end
end)

Players.PlayerRemoving:Connect(function(player)
    if ManualTeammates[player] then
        ManualTeammates[player] = nil
    end
    if LockedTarget == player then
        LockedTarget = nil
    end
    RemovePlayerESP(player)
end)

task.spawn(function()
    while true do
        task.wait(3)
        if ShopESPEnabled then
            pcall(function()
                RefreshShopESP()
            end)
        end
        if GiftESPEnabled then
            pcall(function()
                RefreshGiftESP()
            end)
        end
        if TrashESPEnabled then
            pcall(function()
                RefreshTrashESP()
            end)
        end
        if ChestESPEnabled then
            pcall(function()
                RefreshChestESP()
            end)
        end
    end
end)

RunService:BindToRenderStep("w_5_AimbotStep", Enum.RenderPriority.Camera.Value + 1, function(dt)
    Camera = Workspace.CurrentCamera

    if AimTargetMode == "Random Body" then
        RandomSwitchTimer = RandomSwitchTimer + dt
        if RandomSwitchTimer >= 0.45 then
            RandomSwitchTimer = 0
            local pool = {"Body", "Left Arm", "Right Arm", "Left Leg", "Right Leg"}
            LastRandomPart = pool[math.random(1, #pool)]
        end
    end

    if HidePlayerEnabled then
        pcall(function()
            SetCharacterVisibility(true)
        end)
    end

    local anyAimActive = AimbotEnabled or SilentAimEnabled

    if ShowFOVCircle and anyAimActive then
        FOVDrawing.Visible = true
        FOVDrawing.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    else
        FOVDrawing.Visible = false
    end

    local localChar = LocalPlayer.Character
    local localHRP = localChar and localChar:FindFirstChild("HumanoidRootPart")
    local localHum = localChar and localChar:FindFirstChildOfClass("Humanoid")

    local silentAimRotatedThisFrame = false

    if anyAimActive and localHRP then
        local target, aimPart = GetClosestPlayerInFOV()
        if target and aimPart then
            if SilentAimEnabled then
                local flatToEnemy = Vector3.new(aimPart.Position.X - localHRP.Position.X, 0, aimPart.Position.Z - localHRP.Position.Z)
                if flatToEnemy.Magnitude > 0.001 then
                    flatToEnemy = flatToEnemy.Unit
                    if localHum then
                        localHum.AutoRotate = false
                    end
                    local goalPlayerCF = CFrame.lookAt(localHRP.Position, localHRP.Position + flatToEnemy, Vector3.yAxis)
                    if SmoothAimEnabled then
                        local turnAlpha = math.clamp(SmoothnessValue * 1.8 * dt, 0.15, 1)
                        localHRP.CFrame = localHRP.CFrame:Lerp(goalPlayerCF, turnAlpha)
                    else
                        localHRP.CFrame = goalPlayerCF
                    end
                    silentAimRotatedThisFrame = true
                    SilentAimWasRotating = true
                end
            elseif AimbotEnabled then
                local camPos = Camera.CFrame.Position
                local aimPos = ComputeAlignedAimPos(aimPart)
                local goalCFrame = BuildLevelLookCFrame(camPos, aimPos)
                if SmoothAimEnabled then
                    local currentLook = Camera.CFrame.LookVector
                    local targetLook = (aimPos - camPos).Unit
                    local dot = math.clamp(currentLook:Dot(targetLook), -1, 1)
                    local angle = math.acos(dot)
                    if angle <= math.rad(2) then
                        Camera.CFrame = goalCFrame
                    else
                        local turnRate = math.rad(SmoothnessValue * 55) * dt
                        local alpha = math.clamp(turnRate / math.max(angle, 0.001), 0.15, 1)
                        local blendedLook = currentLook:Lerp(targetLook, alpha).Unit
                        Camera.CFrame = BuildLevelLookCFrame(camPos, camPos + blendedLook)
                    end
                else
                    Camera.CFrame = goalCFrame
                end
            end
        end
    else
        LockedTarget = nil
    end

    if not silentAimRotatedThisFrame and SilentAimWasRotating then
        SilentAimWasRotating = false
        if localHum and not (MobileShiftLockGuiEnabled and MobileShiftLockActive) then
            localHum.AutoRotate = true
        end
    end

    if not silentAimRotatedThisFrame and MobileShiftLockGuiEnabled and MobileShiftLockActive then
        if localHRP and localHum and localHum.Health > 0 then
            localHum.AutoRotate = false
            local lookVec = Camera.CFrame.LookVector
            local flatLook = Vector3.new(lookVec.X, 0, lookVec.Z)
            if flatLook.Magnitude > 0.001 then
                flatLook = flatLook.Unit
                local goalCF = CFrame.lookAt(localHRP.Position, localHRP.Position + flatLook, Vector3.yAxis)
                localHRP.CFrame = localHRP.CFrame:Lerp(goalCF, math.clamp(22 * dt, 0.15, 1))
            end
        end
    end

    if LoopPlayerESPEnabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                local char = player.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                local humanoid = char and char:FindFirstChildOfClass("Humanoid")

                if char and hrp and humanoid and humanoid.Health > 0 then
                    local isTeammate = ManualTeammates[player] == true
                    local espColor = isTeammate and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)

                    if not PlayerHighlights[player] or PlayerHighlights[player].Parent ~= char then
                        if PlayerHighlights[player] then PlayerHighlights[player]:Destroy() end
                        local hl = Instance.new("Highlight")
                        hl.FillTransparency = 0.72
                        hl.OutlineTransparency = 0.25
                        hl.Adornee = char
                        hl.Parent = char
                        PlayerHighlights[player] = hl
                    end
                    PlayerHighlights[player].FillColor = espColor
                    PlayerHighlights[player].OutlineColor = espColor
                    PlayerHighlights[player].Enabled = true

                    local wantLabel = ESPNameEnabled or ESPHPEnabled or ESPDistEnabled
                    if wantLabel then
                        if not PlayerBillboards[player] or PlayerBillboards[player].Parent ~= char then
                            if PlayerBillboards[player] then PlayerBillboards[player]:Destroy() end
                            local bb = Instance.new("BillboardGui")
                            bb.Size = UDim2.new(0, 240, 0, 42)
                            bb.StudsOffset = Vector3.new(0, 3.2, 0)
                            bb.AlwaysOnTop = true

                            local textLabel = Instance.new("TextLabel")
                            textLabel.Size = UDim2.new(1, 0, 1, 0)
                            textLabel.BackgroundTransparency = 1
                            textLabel.TextStrokeTransparency = 0
                            textLabel.TextSize = 13
                            textLabel.Font = Enum.Font.GothamBold
                            textLabel.Name = "InfoText"
                            textLabel.Parent = bb

                            bb.Adornee = char:FindFirstChild("Head") or hrp
                            bb.Parent = char
                            PlayerBillboards[player] = bb
                        end

                        local textLabel = PlayerBillboards[player]:FindFirstChild("InfoText")
                        if textLabel then
                            local parts = {}
                            if ESPNameEnabled then
                                if player.DisplayName ~= "" and player.DisplayName ~= player.Name then
                                    table.insert(parts, player.DisplayName .. " (@" .. player.Name .. ")")
                                else
                                    table.insert(parts, "@" .. player.Name)
                                end
                            end
                            if ESPHPEnabled then
                                local hp = math.clamp(math.floor(humanoid.Health), 0, math.floor(humanoid.MaxHealth))
                                local maxHp = math.max(1, math.floor(humanoid.MaxHealth))
                                table.insert(parts, "HP: " .. hp .. "/" .. maxHp)
                            end
                            if ESPDistEnabled and localHRP then
                                local dist = math.floor((hrp.Position - localHRP.Position).Magnitude)
                                table.insert(parts, "[" .. dist .. "m]")
                            end
                            textLabel.Text = table.concat(parts, " | ")
                            textLabel.TextColor3 = espColor
                        end
                        PlayerBillboards[player].Enabled = true
                    else
                        if PlayerBillboards[player] then
                            PlayerBillboards[player].Enabled = false
                        end
                    end
                else
                    RemovePlayerESP(player)
                end
            end
        end
    else
        if next(PlayerHighlights) ~= nil or next(PlayerBillboards) ~= nil then
            ClearAllPlayerESP()
        end
    end

    if ShopESPEnabled and localHRP then
        for _, item in pairs(ShopESPObjects) do
            if item.Adornee and item.Adornee.Parent and item.Label then
                local dist = math.floor((item.Adornee.Position - localHRP.Position).Magnitude)
                item.Label.Text = item.BaseName .. " [" .. dist .. "m]"
            end
        end
    end

    if GiftESPEnabled and localHRP then
        for _, item in pairs(GiftESPObjects) do
            if item.Adornee and item.Adornee.Parent and item.Label then
                local dist = math.floor((item.Adornee.Position - localHRP.Position).Magnitude)
                item.Label.Text = item.BaseName .. " [" .. dist .. "m]"
            end
        end
    end

    if TrashESPEnabled and localHRP then
        for _, item in pairs(TrashESPObjects) do
            if item.Adornee and item.Adornee.Parent and item.Label then
                local dist = math.floor((item.Adornee.Position - localHRP.Position).Magnitude)
                item.Label.Text = item.BaseName .. " [" .. dist .. "m]"
            end
        end
    end

    if ChestESPEnabled and localHRP then
        for _, item in pairs(ChestESPObjects) do
            if item.Adornee and item.Adornee.Parent and item.Label then
                local dist = math.floor((item.Adornee.Position - localHRP.Position).Magnitude)
                item.Label.Text = item.BaseName .. " [" .. dist .. "m]"
            end
        end
    end
end)
