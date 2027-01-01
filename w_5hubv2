if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")
local StarterGui = game:GetService("StarterGui")
local Debris = game:GetService("Debris")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local env = getgenv and getgenv() or _G

local CurrentLang = "VI" -- "VI" hoặc "EN"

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

local HidePlayerEnabled = false
local OriginalTransparencies = {}

local AutoExecuteEnabled = false
local AutoOpenMenuOnStart = true
local AutoExecuteScriptURL = ""
local AutoExecQueued = false

local FPS_LIMIT = 60
local AntiLagActive = false
local AntiLagSaved = {}
local AntiLagConnections = {}
local AntiLagOldFps = (getfpscap and getfpscap()) or 60

local Translations = {
    VI = {
        WindowTitle = "Aimbot Script",
        SearchPlaceholder = "Tìm tính năng...",
        IconsOnly = "[<] Chỉ hiện Icon",
        Tab_Aimbot = "Aimbot",
        Tab_Teams = "Đội nhóm",
        Tab_ESP = "ESP",
        Tab_Visuals = "Hiển thị",
        Tab_Hub = "Shift Lock & Script",
        Tab_Settings = "Cài đặt",
        Tab_Configs = "Cấu hình",
        Tab_Credits = "Thông tin",

        Card_AimMain = "Aimbot Chính",
        Card_AimSettings = "Cài đặt Aim & FOV",
        Tgl_Aimbot = "Bật Aimbot",
        Tgl_SilentAim = "Silent Aim (Chỉ xoay nhân vật)",
        Tgl_QuickAim = "Nút nổi bật nhanh Aimbot",
        Drp_TargetPart = "Bộ phận ngắm mục tiêu",
        Tgl_SmoothAim = "Aim Mượt (Legit Turn)",
        Sld_SmoothSpeed = "Tốc độ xoay Aim Mượt",
        Tgl_ShowFOV = "Hiện vòng tròn FOV",
        Sld_FOVRadius = "Bán kính FOV",
        Tgl_WallCheck = "Kiểm tra tường (Wall Check)",

        Card_TeamManage = "Quản lý Đồng đội",
        Card_TeamServer = "Người chơi trong Server",
        Tgl_TeamCheck = "Bật kiểm tra đồng đội",
        Para_TeamHow_T = "Cách chọn đồng đội",
        Para_TeamHow_C = "Bật Team Check, chạm trực tiếp vào người chơi, nhập tên bên dưới hoặc chọn từ danh sách server.",
        Inp_TeammateName = "Thêm đồng đội theo tên",
        Inp_TeammateName_P = "Nhập tên hoặc một phần tên...",
        Btn_AddTyped = "Thêm đồng đội đã nhập",
        Drp_SelectPlayer = "Chọn người chơi trong Server",
        Btn_AddSelected = "Thêm người chơi đã chọn",
        Tgl_LockTeam = "Khóa danh sách đội",
        Btn_RefreshTeam = "Xóa danh sách đồng đội",

        Card_ESPWorld = "ESP Người chơi & Vật phẩm",
        Card_ESPOverlay = "Thông tin hiển thị ESP",
        Tgl_PlayerESP = "1. ESP Người chơi",
        Tgl_ShopESP = "2. ESP Cửa hàng (Shop)",
        Tgl_GiftESP = "ESP Hộp quà (gift)",
        Tgl_TrashESP = "ESP Thùng rác (trash)",
        Tgl_ChestESP = "ESP Rương (chest)",
        Tgl_ESPHP = "3. Hiện máu (HP)",
        Tgl_ESPDist = "4. Hiện khoảng cách (m)",
        Tgl_ESPName = "5. Hiện tên (@Username)",

        Card_VisFix = "Sửa lỗi Camera & Di chuyển",
        Card_VisChar = "Hiển thị Nhân vật",
        Btn_FixCam = "Sửa lỗi Camera",
        Btn_FixMove = "Sửa lỗi Di chuyển",
        Tgl_HidePlayer = "Tàng hình nhân vật (Invisible)",

        Card_ShiftLock = "Shift Lock Điện thoại",
        Card_AnotherHub = "Kho Script Tích hợp",
        Tgl_MobileSL = "1. Nút Shift Lock nổi",
        Sld_SLSize = "Kích thước nút Shift Lock",
        Tgl_LockSLPos = "2. Khóa vị trí nút Shift Lock",
        Btn_AntiLag = "Anti Lag (Bật / Khôi phục)",
        Btn_Moondiety = "moondiety hub [universal]",
        Btn_FlyV4 = "Fly GUI V4",
        Btn_FlyV3 = "Fly GUI V3",
        Btn_Hitbox = "Hitbox Script",
        Btn_Emotes = "FE emote và anim [chỉ r15]",

        Card_LangSet = "Ngôn ngữ & Giao diện",
        Card_AutoExecSet = "Tự động chạy & Bật Menu",
        Drp_Language = "Ngôn ngữ Menu (Language)",
        Btn_QuickLang = "Đổi nhanh: Tiếng Việt <-> English",
        Tgl_AutoOpenMenu = "Tự động mở menu khi chạy script",
        Para_AutoExec_T = "Tự động kích hoạt (Auto Execute)",
        Para_AutoExec_C = "Bật nút dưới đây để tự động lưu và khôi phục toàn bộ tính năng đã bật ở lần vào game sau.",
        Inp_RawURL = "Link Raw Script (Tùy chọn cho autoexec)",
        Inp_RawURL_P = "Dán link raw GitHub để tự chạy khi mở lại Roblox...",
        Tgl_AutoExecute = "Auto Execute (Tự động bật lại)",

        Card_CfgSlots = "Quản lý Cấu hình",
        Card_CfgNote = "Ghi chú Cấu hình",
        Drp_CfgSlot = "Chọn ô lưu trữ",
        Btn_SaveCfg = "Lưu cài đặt hiện tại",
        Btn_LoadCfg = "Tải cài đặt đã lưu",
        Para_CfgTip_T = "Mẹo lưu cấu hình",
        Para_CfgTip_C = "Bạn có thể lưu tối đa 5 bộ cài đặt khác nhau để dùng cho từng chế độ chơi.",

        Card_Credits = "Tác giả",
        Card_BuildInfo = "Thông tin Phiên bản",
        Para_Dev_T = "Nhà phát triển",
        Para_Dev_C = "Menu được thiết kế và phát triển bởi w_5.",
        Para_Tet_T = "Phiên bản Đặc biệt Ngày Tết",
        Para_Tet_C = "Giao diện Tết cổ truyền kèm tiếng chuông, song ngữ Việt - Anh, Anti Lag gốc và Auto Execute.",
    },
    EN = {
        WindowTitle = "Aimbot Script",
        SearchPlaceholder = "Search feature...",
        IconsOnly = "[<] Icons Only",
        Tab_Aimbot = "Aimbot",
        Tab_Teams = "Teams",
        Tab_ESP = "ESP",
        Tab_Visuals = "Visuals",
        Tab_Hub = "Shift Lock & Scripts",
        Tab_Settings = "Settings",
        Tab_Configs = "Configs",
        Tab_Credits = "Credits",

        Card_AimMain = "Aimbot Main",
        Card_AimSettings = "Aim & FOV Settings",
        Tgl_Aimbot = "Enable Aimbot",
        Tgl_SilentAim = "Silent Aim (Player Faces Only)",
        Tgl_QuickAim = "Quick Aimbot Floating Button",
        Drp_TargetPart = "Aim Target Part",
        Tgl_SmoothAim = "Legit Aim (Smooth Turn)",
        Sld_SmoothSpeed = "Legit Aim Turn Speed",
        Tgl_ShowFOV = "Show FOV Circle",
        Sld_FOVRadius = "FOV Radius",
        Tgl_WallCheck = "Wall Check",

        Card_TeamManage = "Team Management",
        Card_TeamServer = "Server Players & Controls",
        Tgl_TeamCheck = "Enable Team Check",
        Para_TeamHow_T = "How to select teammates",
        Para_TeamHow_C = "Turn on Team Check, tap directly on a player, type their name below, or pick them from the server list.",
        Inp_TeammateName = "Add Teammate by Username",
        Inp_TeammateName_P = "Type username or part of name...",
        Btn_AddTyped = "Add Typed Teammate",
        Drp_SelectPlayer = "Select Player in Server",
        Btn_AddSelected = "Add Selected Player",
        Tgl_LockTeam = "Lock Team",
        Btn_RefreshTeam = "Refresh Team List",

        Card_ESPWorld = "Player & World ESP",
        Card_ESPOverlay = "ESP Info Overlays",
        Tgl_PlayerESP = "1. Loop Player ESP",
        Tgl_ShopESP = "2. Shop ESP",
        Tgl_GiftESP = "Gift ESP (Exact: gift)",
        Tgl_TrashESP = "Trash ESP (Exact: trash)",
        Tgl_ChestESP = "Chest ESP (Exact: chest)",
        Tgl_ESPHP = "3. ESP HP",
        Tgl_ESPDist = "4. ESP Distance",
        Tgl_ESPName = "5. ESP Name (@Username)",

        Card_VisFix = "Camera & Movement Fix",
        Card_VisChar = "Character Visibility",
        Btn_FixCam = "Fix Camera",
        Btn_FixMove = "Fix Movement",
        Tgl_HidePlayer = "Hide My Player (Invisible)",

        Card_ShiftLock = "Mobile Shift Lock",
        Card_AnotherHub = "Another Script Hub",
        Tgl_MobileSL = "1. Mobile Shift Lock Button",
        Sld_SLSize = "Shift Lock Button Size",
        Tgl_LockSLPos = "2. Lock Shift Lock Position",
        Btn_AntiLag = "Anti Lag (Toggle + Restore)",
        Btn_Moondiety = "moondiety hub [universal]",
        Btn_FlyV4 = "Fly GUI V4",
        Btn_FlyV3 = "Fly GUI V3",
        Btn_Hitbox = "Hitbox Script",
        Btn_Emotes = "FE emote and anim [only r15]",

        Card_LangSet = "Language & Interface",
        Card_AutoExecSet = "Auto Execute & Auto Open",
        Drp_Language = "Menu Language",
        Btn_QuickLang = "Switch Language: English <-> Tiếng Việt",
        Tgl_AutoOpenMenu = "Auto Open Menu on Start",
        Para_AutoExec_T = "Auto Execute Persistence",
        Para_AutoExec_C = "Enable Auto Execute so your active features auto-restore next time you join or server hop.",
        Inp_RawURL = "Script Raw URL (Optional for autoexec)",
        Inp_RawURL_P = "Paste raw GitHub link for autoexec folder...",
        Tgl_AutoExecute = "Auto Execute (Auto Re-Enable)",

        Card_CfgSlots = "Configuration Slots",
        Card_CfgNote = "Configuration Notes",
        Drp_CfgSlot = "Select Slot",
        Btn_SaveCfg = "Save Current Settings",
        Btn_LoadCfg = "Load Settings",
        Para_CfgTip_T = "Config Tip",
        Para_CfgTip_C = "Save up to 5 separate presets for different game modes.",

        Card_Credits = "Credits",
        Card_BuildInfo = "Build Details",
        Para_Dev_T = "Developer Information",
        Para_Dev_C = "Menu created and developed entirely by w_5.",
        Para_Tet_T = "Tet Special Edition",
        Para_Tet_C = "Lunar New Year edition with animated lanterns, bell chimes, bilingual VI/EN, embedded Anti Lag, and Auto Execute.",
    }
}

local function Tr(key)
    local pack = Translations[CurrentLang] or Translations.VI
    return pack[key] or Translations.EN[key] or key
end

local LocalizedBindings = {}
local function BindText(key, applyFn)
    table.insert(LocalizedBindings, {Key = key, Apply = applyFn})
    applyFn(Tr(key))
end

local function PlayBellSound(pitch)
    task.spawn(function()
        pcall(function()
            local snd = Instance.new("Sound")
            snd.Name = "w_5_BellChime"
            snd.SoundId = "rbxassetid://6026984224"
            snd.Volume = 1
            snd.PlaybackSpeed = pitch or 1.15
            snd.Parent = Workspace
            if SoundService and SoundService.PlayLocalSound then
                pcall(function()
                    SoundService:PlayLocalSound(snd)
                end)
            end
            snd:Play()
            Debris:AddItem(snd, 2.5)
        end)
    end)
end

local function ding()
    pcall(function()
        local s = Instance.new("Sound")
        s.SoundId = "rbxasset://sounds/electronicpingshort.wav"
        s.Volume = 1
        s.Parent = SoundService
        s:Play()
        Debris:AddItem(s, 3)
    end)
end

local FOVDrawing = nil
pcall(function()
    FOVDrawing = Drawing.new("Circle")
    FOVDrawing.Visible = false
    FOVDrawing.Transparency = 0.75
    FOVDrawing.Thickness = 2
    FOVDrawing.Color = Color3.fromRGB(255, 210, 65)
    FOVDrawing.Filled = false
    FOVDrawing.NumSides = 64
    FOVDrawing.Radius = FOVRadius
end)

local ParentGui = nil
pcall(function()
    ParentGui = game:GetService("CoreGui")
end)
if not ParentGui then
    ParentGui = LocalPlayer:WaitForChild("PlayerGui")
end

for _, oldName in ipairs({"w_5_CustomHubGui", "w_5_QuickAimGui", "w_5_MobileShiftLockGui"}) do
    local existing = ParentGui:FindFirstChild(oldName)
    if existing then
        pcall(function() existing:Destroy() end)
    end
end

local Theme = {
    BgDark = Color3.fromRGB(34, 11, 13),
    SidebarBg = Color3.fromRGB(44, 14, 16),
    CardBg = Color3.fromRGB(52, 17, 19),
    ElemBg = Color3.fromRGB(66, 22, 24),
    ElemHover = Color3.fromRGB(82, 28, 30),
    Accent = Color3.fromRGB(255, 212, 72),
    AccentDark = Color3.fromRGB(185, 128, 22),
    AccentSoft = Color3.fromRGB(92, 32, 24),
    JadeAccent = Color3.fromRGB(72, 215, 135),
    TextMain = Color3.fromRGB(255, 246, 228),
    TextDim = Color3.fromRGB(224, 188, 152),
    Border = Color3.fromRGB(245, 196, 62),
    BorderDim = Color3.fromRGB(122, 52, 42),
    PillOff = Color3.fromRGB(88, 36, 36),
}

local HubGui = Instance.new("ScreenGui")
HubGui.Name = "w_5_CustomHubGui"
HubGui.ResetOnSpawn = false
HubGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
HubGui.Parent = ParentGui

local NotifyHolder = Instance.new("Frame")
NotifyHolder.Name = "NotifyHolder"
NotifyHolder.Size = UDim2.new(0, 270, 1, -24)
NotifyHolder.Position = UDim2.new(1, -282, 0, 12)
NotifyHolder.BackgroundTransparency = 1
NotifyHolder.ZIndex = 50
NotifyHolder.Parent = HubGui

local NotifyLayout = Instance.new("UIListLayout")
NotifyLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
NotifyLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
NotifyLayout.Padding = UDim.new(0, 8)
NotifyLayout.Parent = NotifyHolder

local function Notify(opts)
    local title = (opts and opts.Title) or "Notice"
    local content = (opts and opts.Content) or ""
    local duration = (opts and opts.Duration) or 3

    task.spawn(function()
        local toast = Instance.new("Frame")
        toast.Size = UDim2.new(1, 0, 0, 58)
        toast.BackgroundColor3 = Theme.BgDark
        toast.BackgroundTransparency = 0.05
        toast.BorderSizePixel = 0
        toast.ZIndex = 51
        toast.Parent = NotifyHolder

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 10)
        corner.Parent = toast

        local stroke = Instance.new("UIStroke")
        stroke.Color = Theme.Accent
        stroke.Thickness = 1.6
        stroke.Parent = toast

        local bar = Instance.new("Frame")
        bar.Size = UDim2.new(0, 4, 1, -14)
        bar.Position = UDim2.new(0, 8, 0, 7)
        bar.BackgroundColor3 = Theme.Accent
        bar.BorderSizePixel = 0
        bar.ZIndex = 52
        bar.Parent = toast

        local barCorner = Instance.new("UICorner")
        barCorner.CornerRadius = UDim.new(1, 0)
        barCorner.Parent = bar

        local tLbl = Instance.new("TextLabel")
        tLbl.Size = UDim2.new(1, -26, 0, 20)
        tLbl.Position = UDim2.new(0, 18, 0, 6)
        tLbl.BackgroundTransparency = 1
        tLbl.Text = tostring(title)
        tLbl.TextColor3 = Theme.Accent
        tLbl.Font = Enum.Font.GothamBold
        tLbl.TextSize = 13
        tLbl.TextXAlignment = Enum.TextXAlignment.Left
        tLbl.ZIndex = 52
        tLbl.Parent = toast

        local cLbl = Instance.new("TextLabel")
        cLbl.Size = UDim2.new(1, -26, 0, 28)
        cLbl.Position = UDim2.new(0, 18, 0, 25)
        cLbl.BackgroundTransparency = 1
        cLbl.Text = tostring(content)
        cLbl.TextColor3 = Theme.TextMain
        cLbl.Font = Enum.Font.Gotham
        cLbl.TextSize = 11
        cLbl.TextWrapped = true
        cLbl.TextXAlignment = Enum.TextXAlignment.Left
        cLbl.TextYAlignment = Enum.TextYAlignment.Top
        cLbl.ZIndex = 52
        cLbl.Parent = toast

        task.wait(duration)
        if toast and toast.Parent then
            pcall(function() toast:Destroy() end)
        end
    end)
end

local ToggleFloatingBtn = Instance.new("TextButton")
ToggleFloatingBtn.Name = "HubFloatingLogo"
ToggleFloatingBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleFloatingBtn.Position = UDim2.new(0.03, 0, 0.36, 0)
ToggleFloatingBtn.BackgroundColor3 = Color3.fromRGB(138, 22, 26)
ToggleFloatingBtn.Text = ""
ToggleFloatingBtn.AutoButtonColor = false
ToggleFloatingBtn.Active = true
ToggleFloatingBtn.ZIndex = 40
ToggleFloatingBtn.Parent = HubGui

local LogoCorner = Instance.new("UICorner")
LogoCorner.CornerRadius = UDim.new(0, 14)
LogoCorner.Parent = ToggleFloatingBtn

local LogoStroke = Instance.new("UIStroke")
LogoStroke.Color = Color3.fromRGB(255, 214, 70)
LogoStroke.Thickness = 2.2
LogoStroke.Parent = ToggleFloatingBtn

local LogoInnerRing = Instance.new("Frame")
LogoInnerRing.Size = UDim2.new(1, -6, 1, -6)
LogoInnerRing.Position = UDim2.new(0, 3, 0, 3)
LogoInnerRing.BackgroundColor3 = Color3.fromRGB(82, 14, 18)
LogoInnerRing.Active = false
LogoInnerRing.ZIndex = 41
LogoInnerRing.Parent = ToggleFloatingBtn

local LogoInnerCorner = Instance.new("UICorner")
LogoInnerCorner.CornerRadius = UDim.new(0, 11)
LogoInnerCorner.Parent = LogoInnerRing

local LogoText = Instance.new("TextLabel")
LogoText.Size = UDim2.new(1, 0, 0, 24)
LogoText.Position = UDim2.new(0, 0, 0, 5)
LogoText.BackgroundTransparency = 1
LogoText.Text = "W5"
LogoText.TextColor3 = Color3.fromRGB(255, 232, 120)
LogoText.Font = Enum.Font.GothamBlack
LogoText.TextSize = 16
LogoText.Active = false
LogoText.ZIndex = 42
LogoText.Parent = LogoInnerRing

local LogoTextOutline = Instance.new("UIStroke")
LogoTextOutline.Color = Color3.fromRGB(25, 6, 8)
LogoTextOutline.Thickness = 1.6
LogoTextOutline.Parent = LogoText

local LogoSubText = Instance.new("TextLabel")
LogoSubText.Size = UDim2.new(1, 0, 0, 12)
LogoSubText.Position = UDim2.new(0, 0, 1, -14)
LogoSubText.BackgroundTransparency = 1
LogoSubText.Text = "TET"
LogoSubText.TextColor3 = Color3.fromRGB(255, 255, 255)
LogoSubText.Font = Enum.Font.GothamBold
LogoSubText.TextSize = 9
LogoSubText.Active = false
LogoSubText.ZIndex = 42
LogoSubText.Parent = LogoInnerRing

local MainWrapper = Instance.new("Frame")
MainWrapper.Name = "MainWrapper"
MainWrapper.Size = UDim2.new(0, 610, 0, 365)
MainWrapper.Position = UDim2.new(0.5, -305, 0.5, -182)
MainWrapper.BackgroundTransparency = 1
MainWrapper.ClipsDescendants = false
MainWrapper.ZIndex = 10
MainWrapper.Parent = HubGui

local UIScaleObj = Instance.new("UIScale")
UIScaleObj.Parent = MainWrapper

local function UpdateResponsiveScale()
    local vp = Camera and Camera.ViewportSize or Vector2.new(800, 450)
    local scaleX = (vp.X - 44) / 610
    local scaleY = (vp.Y - 40) / 365
    UIScaleObj.Scale = math.clamp(math.min(scaleX, scaleY, 1), 0.58, 1)
end
UpdateResponsiveScale()
Camera:GetPropertyChangedSignal("ViewportSize"):Connect(UpdateResponsiveScale)

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainWindow"
MainFrame.Size = UDim2.new(1, 0, 1, 0)
MainFrame.Position = UDim2.new(0, 0, 0, 0)
MainFrame.BackgroundColor3 = Theme.BgDark
MainFrame.BackgroundTransparency = 0.03
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.ZIndex = 10
MainFrame.Parent = MainWrapper

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Theme.Border
MainStroke.Thickness = 2
MainStroke.Parent = MainFrame

local MainGrad = Instance.new("UIGradient")
MainGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(58, 16, 18)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(34, 11, 13)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(48, 14, 16))
})
MainGrad.Rotation = 135
MainGrad.Parent = MainFrame

local BlossomLayer = Instance.new("Frame")
BlossomLayer.Name = "TetBlossomLayer"
BlossomLayer.Size = UDim2.new(1, 0, 1, 0)
BlossomLayer.BackgroundTransparency = 1
BlossomLayer.ClipsDescendants = true
BlossomLayer.ZIndex = 11
BlossomLayer.Parent = MainFrame

local Petals = {}
for i = 1, 14 do
    local p = Instance.new("Frame")
    local sz = math.random(4, 7)
    p.Size = UDim2.new(0, sz, 0, sz)
    p.Position = UDim2.new(math.random(), 0, math.random(), 0)
    p.BackgroundColor3 = (i % 3 == 0) and Color3.fromRGB(255, 160, 175) or Color3.fromRGB(255, 218, 75)
    p.BackgroundTransparency = 0.45
    p.BorderSizePixel = 0
    p.Rotation = math.random(0, 90)
    p.ZIndex = 11
    p.Parent = BlossomLayer

    local pc = Instance.new("UICorner")
    pc.CornerRadius = UDim.new(1, 0)
    pc.Parent = p

    table.insert(Petals, {
        Obj = p,
        SpeedY = 0.04 + (math.random() * 0.06),
        Drift = (math.random() - 0.5) * 0.04,
        RotSpeed = math.random(-45, 45)
    })
end

local LanternSwayObjects = {}

local function CreateDetailedTetLantern(side)
    local isLeft = (side == "left")
    local anchor = Instance.new("Frame")
    anchor.Size = UDim2.new(0, 34, 0, 84)
    anchor.Position = isLeft and UDim2.new(0, -18, 0, 6) or UDim2.new(1, -16, 0, 6)
    anchor.BackgroundTransparency = 1
    anchor.ZIndex = 35
    anchor.Parent = MainWrapper

    local bracket = Instance.new("Frame")
    bracket.Size = UDim2.new(0, 18, 0, 4)
    bracket.Position = isLeft and UDim2.new(0.5, 0, 0, 2) or UDim2.new(0, 0, 0, 2)
    bracket.BackgroundColor3 = Color3.fromRGB(255, 212, 72)
    bracket.BorderSizePixel = 0
    bracket.ZIndex = 35
    bracket.Parent = anchor

    local swingFrame = Instance.new("Frame")
    swingFrame.Size = UDim2.new(1, 0, 1, -4)
    swingFrame.Position = UDim2.new(0, 0, 0, 4)
    swingFrame.BackgroundTransparency = 1
    swingFrame.ZIndex = 35
    swingFrame.Parent = anchor

    local cord = Instance.new("Frame")
    cord.Size = UDim2.new(0, 2, 0, 12)
    cord.Position = UDim2.new(0.5, -1, 0, 0)
    cord.BackgroundColor3 = Color3.fromRGB(255, 215, 80)
    cord.BorderSizePixel = 0
    cord.ZIndex = 35
    cord.Parent = swingFrame

    local knot = Instance.new("Frame")
    knot.Size = UDim2.new(0, 8, 0, 8)
    knot.Position = UDim2.new(0.5, -4, 0, 8)
    knot.Rotation = 45
    knot.BackgroundColor3 = Color3.fromRGB(220, 35, 38)
    knot.BorderSizePixel = 0
    knot.ZIndex = 36
    knot.Parent = swingFrame

    local knotStroke = Instance.new("UIStroke")
    knotStroke.Color = Color3.fromRGB(255, 215, 80)
    knotStroke.Thickness = 1.2
    knotStroke.Parent = knot

    local capTop = Instance.new("Frame")
    capTop.Size = UDim2.new(0, 16, 0, 4)
    capTop.Position = UDim2.new(0.5, -8, 0, 15)
    capTop.BackgroundColor3 = Color3.fromRGB(255, 208, 65)
    capTop.BorderSizePixel = 0
    capTop.ZIndex = 37
    capTop.Parent = swingFrame

    local capTopCorner = Instance.new("UICorner")
    capTopCorner.CornerRadius = UDim.new(0, 2)
    capTopCorner.Parent = capTop

    local body = Instance.new("Frame")
    body.Size = UDim2.new(0, 28, 0, 32)
    body.Position = UDim2.new(0.5, -14, 0, 18)
    body.BackgroundColor3 = Color3.fromRGB(215, 28, 32)
    body.BorderSizePixel = 0
    body.ZIndex = 36
    body.Parent = swingFrame

    local bodyCorner = Instance.new("UICorner")
    bodyCorner.CornerRadius = UDim.new(0, 12)
    bodyCorner.Parent = body

    local bodyStroke = Instance.new("UIStroke")
    bodyStroke.Color = Color3.fromRGB(255, 212, 72)
    bodyStroke.Thickness = 1.6
    bodyStroke.Parent = body

    local bodyGrad = Instance.new("UIGradient")
    bodyGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(165, 18, 22)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(245, 58, 42)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(165, 18, 22))
    })
    bodyGrad.Parent = body

    for _, ribOffset in ipairs({-7, 7}) do
        local rib = Instance.new("Frame")
        rib.Size = UDim2.new(0, 1, 1, -4)
        rib.Position = UDim2.new(0.5, ribOffset, 0, 2)
        rib.BackgroundColor3 = Color3.fromRGB(255, 200, 75)
        rib.BackgroundTransparency = 0.45
        rib.BorderSizePixel = 0
        rib.ZIndex = 37
        rib.Parent = body
    end

    local diamond = Instance.new("Frame")
    diamond.Size = UDim2.new(0, 12, 0, 12)
    diamond.Position = UDim2.new(0.5, -6, 0.5, -6)
    diamond.Rotation = 45
    diamond.BackgroundColor3 = Color3.fromRGB(255, 214, 72)
    diamond.BorderSizePixel = 0
    diamond.ZIndex = 37
    diamond.Parent = body

    local kanji = Instance.new("TextLabel")
    kanji.Size = UDim2.new(1, 0, 1, 0)
    kanji.BackgroundTransparency = 1
    kanji.Text = "福"
    kanji.TextColor3 = Color3.fromRGB(145, 16, 20)
    kanji.Font = Enum.Font.GothamBlack
    kanji.TextSize = 9
    kanji.Rotation = -45
    kanji.ZIndex = 38
    kanji.Parent = diamond

    local capBot = Instance.new("Frame")
    capBot.Size = UDim2.new(0, 16, 0, 4)
    capBot.Position = UDim2.new(0.5, -8, 0, 49)
    capBot.BackgroundColor3 = Color3.fromRGB(255, 208, 65)
    capBot.BorderSizePixel = 0
    capBot.ZIndex = 37
    capBot.Parent = swingFrame

    local capBotCorner = Instance.new("UICorner")
    capBotCorner.CornerRadius = UDim.new(0, 2)
    capBotCorner.Parent = capBot

    local bead = Instance.new("Frame")
    bead.Size = UDim2.new(0, 6, 0, 6)
    bead.Position = UDim2.new(0.5, -3, 0, 53)
    bead.BackgroundColor3 = Color3.fromRGB(255, 220, 90)
    bead.BorderSizePixel = 0
    bead.ZIndex = 37
    bead.Parent = swingFrame

    local beadCorner = Instance.new("UICorner")
    beadCorner.CornerRadius = UDim.new(1, 0)
    beadCorner.Parent = bead

    for _, tOff in ipairs({-3, 0, 3}) do
        local tassel = Instance.new("Frame")
        tassel.Size = UDim2.new(0, 2, 0, tOff == 0 and 16 or 13)
        tassel.Position = UDim2.new(0.5, tOff - 1, 0, 58)
        tassel.BackgroundColor3 = (tOff == 0) and Color3.fromRGB(255, 214, 72) or Color3.fromRGB(235, 55, 55)
        tassel.BorderSizePixel = 0
        tassel.ZIndex = 36
        tassel.Parent = swingFrame
    end

    table.insert(LanternSwayObjects, {
        Frame = swingFrame,
        Phase = isLeft and 0 or 1.6
    })
end

CreateDetailedTetLantern("left")
CreateDetailedTetLantern("right")

local function MakeDraggable(handle, targetObj, onClick)
    local dragging = false
    local dragInput = nil
    local dragStart = Vector2.zero
    local startPos = UDim2.new()
    local moved = 0

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragInput = input
            dragStart = Vector2.new(input.Position.X, input.Position.Y)
            startPos = targetObj.Position
            moved = 0
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input == dragInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local cur = Vector2.new(input.Position.X, input.Position.Y)
            local delta = cur - dragStart
            if delta.Magnitude > moved then
                moved = delta.Magnitude
            end
            if moved > 10 then
                targetObj.Position = UDim2.new(
                    startPos.X.Scale,
                    startPos.X.Offset + delta.X,
                    startPos.Y.Scale,
                    startPos.Y.Offset + delta.Y
                )
            end
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if dragging and (input == dragInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            local wasDrag = moved > 12
            dragging = false
            dragInput = nil
            if not wasDrag and onClick then
                onClick()
            end
        end
    end)
end

MakeDraggable(ToggleFloatingBtn, ToggleFloatingBtn, function()
    MainWrapper.Visible = not MainWrapper.Visible
    if MainWrapper.Visible then
        PlayBellSound(1.25)
    end
end)

local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Size = UDim2.new(1, 0, 0, 44)
TopBar.BackgroundColor3 = Color3.fromRGB(48, 14, 16)
TopBar.BackgroundTransparency = 0.1
TopBar.BorderSizePixel = 0
TopBar.ZIndex = 12
TopBar.Parent = MainFrame

MakeDraggable(TopBar, MainWrapper, nil)

local TopDivider = Instance.new("Frame")
TopDivider.Size = UDim2.new(1, -20, 0, 1)
TopDivider.Position = UDim2.new(0, 10, 1, -1)
TopDivider.BackgroundColor3 = Theme.Border
TopDivider.BackgroundTransparency = 0.45
TopDivider.BorderSizePixel = 0
TopDivider.ZIndex = 12
TopDivider.Parent = TopBar

local BrandBadge = Instance.new("Frame")
BrandBadge.Size = UDim2.new(0, 26, 0, 26)
BrandBadge.Position = UDim2.new(0, 12, 0.5, -13)
BrandBadge.BackgroundColor3 = Color3.fromRGB(145, 24, 28)
BrandBadge.ZIndex = 13
BrandBadge.Parent = TopBar

local BrandBadgeCorner = Instance.new("UICorner")
BrandBadgeCorner.CornerRadius = UDim.new(0, 8)
BrandBadgeCorner.Parent = BrandBadge

local BrandBadgeStroke = Instance.new("UIStroke")
BrandBadgeStroke.Color = Theme.Accent
BrandBadgeStroke.Thickness = 1.5
BrandBadgeStroke.Parent = BrandBadge

local BrandIconText = Instance.new("TextLabel")
BrandIconText.Size = UDim2.new(1, 0, 1, 0)
BrandIconText.BackgroundTransparency = 1
BrandIconText.Text = "W5"
BrandIconText.TextColor3 = Theme.Accent
BrandIconText.Font = Enum.Font.GothamBlack
BrandIconText.TextSize = 11
BrandIconText.ZIndex = 14
BrandIconText.Parent = BrandBadge

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0, 125, 1, 0)
TitleLabel.Position = UDim2.new(0, 44, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Aimbot Script"
TitleLabel.TextColor3 = Theme.TextMain
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 15
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.ZIndex = 13
TitleLabel.Parent = TopBar

BindText("WindowTitle", function(txt)
    TitleLabel.Text = txt
end)

local VersionPill = Instance.new("TextLabel")
VersionPill.Size = UDim2.new(0, 74, 0, 18)
VersionPill.Position = UDim2.new(0, 152, 0.5, -9)
VersionPill.BackgroundColor3 = Theme.AccentSoft
VersionPill.Text = "TET - w_5"
VersionPill.TextColor3 = Theme.Accent
VersionPill.Font = Enum.Font.GothamBold
VersionPill.TextSize = 10
VersionPill.ZIndex = 13
VersionPill.Parent = TopBar

local VerCorner = Instance.new("UICorner")
VerCorner.CornerRadius = UDim.new(1, 0)
VerCorner.Parent = VersionPill

local VerStroke = Instance.new("UIStroke")
VerStroke.Color = Theme.Accent
VerStroke.Thickness = 1
VerStroke.Parent = VersionPill

local SearchBox = Instance.new("TextBox")
SearchBox.Name = "SearchBox"
SearchBox.Size = UDim2.new(0, 210, 0, 26)
SearchBox.Position = UDim2.new(1, -268, 0.5, -13)
SearchBox.BackgroundColor3 = Theme.ElemBg
SearchBox.PlaceholderText = "Tìm tính năng..."
SearchBox.PlaceholderColor3 = Theme.TextDim
SearchBox.Text = ""
SearchBox.TextColor3 = Theme.TextMain
SearchBox.Font = Enum.Font.Gotham
SearchBox.TextSize = 11
SearchBox.ClearTextOnFocus = false
SearchBox.ZIndex = 13
SearchBox.Parent = TopBar

BindText("SearchPlaceholder", function(txt)
    SearchBox.PlaceholderText = txt
end)

local SearchCorner = Instance.new("UICorner")
SearchCorner.CornerRadius = UDim.new(0, 8)
SearchCorner.Parent = SearchBox

local SearchStroke = Instance.new("UIStroke")
SearchStroke.Color = Theme.BorderDim
SearchStroke.Thickness = 1
SearchStroke.Parent = SearchBox

local SearchPad = Instance.new("UIPadding")
SearchPad.PaddingLeft = UDim.new(0, 8)
SearchPad.PaddingRight = UDim.new(0, 8)
SearchPad.Parent = SearchBox

local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 22, 0, 22)
MinimizeBtn.Position = UDim2.new(1, -50, 0.5, -11)
MinimizeBtn.BackgroundColor3 = Theme.ElemBg
MinimizeBtn.Text = "-"
MinimizeBtn.TextColor3 = Theme.Accent
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.TextSize = 14
MinimizeBtn.ZIndex = 13
MinimizeBtn.Parent = TopBar

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 6)
MinCorner.Parent = MinimizeBtn

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 22, 0, 22)
CloseBtn.Position = UDim2.new(1, -25, 0.5, -11)
CloseBtn.BackgroundColor3 = Color3.fromRGB(130, 24, 28)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Theme.Accent
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 11
CloseBtn.ZIndex = 13
CloseBtn.Parent = TopBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

MinimizeBtn.MouseButton1Click:Connect(function()
    MainWrapper.Visible = false
    Notify({
        Title = CurrentLang == "VI" and "Đã thu nhỏ" or "Minimized",
        Content = CurrentLang == "VI" and "Chạm nút W5 để mở lại menu." or "Tap W5 icon to reopen menu.",
        Duration = 2
    })
end)

CloseBtn.MouseButton1Click:Connect(function()
    MainWrapper.Visible = false
end)

local BodyFrame = Instance.new("Frame")
BodyFrame.Name = "BodyFrame"
BodyFrame.Size = UDim2.new(1, 0, 1, -44)
BodyFrame.Position = UDim2.new(0, 0, 0, 44)
BodyFrame.BackgroundTransparency = 1
BodyFrame.ZIndex = 11
BodyFrame.Parent = MainFrame

local SidebarWidth = 148
local IconsOnlyMode = false

local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, SidebarWidth, 1, -12)
Sidebar.Position = UDim2.new(0, 8, 0, 6)
Sidebar.BackgroundColor3 = Theme.SidebarBg
Sidebar.BorderSizePixel = 0
Sidebar.ZIndex = 12
Sidebar.Parent = BodyFrame

local SideCorner = Instance.new("UICorner")
SideCorner.CornerRadius = UDim.new(0, 10)
SideCorner.Parent = Sidebar

local SideStroke = Instance.new("UIStroke")
SideStroke.Color = Theme.BorderDim
SideStroke.Thickness = 1
SideStroke.Parent = Sidebar

local TabListScroll = Instance.new("ScrollingFrame")
TabListScroll.Size = UDim2.new(1, 0, 1, -36)
TabListScroll.Position = UDim2.new(0, 0, 0, 6)
TabListScroll.BackgroundTransparency = 1
TabListScroll.BorderSizePixel = 0
TabListScroll.ScrollBarThickness = 2
TabListScroll.ScrollBarImageColor3 = Theme.Accent
TabListScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
TabListScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
TabListScroll.ZIndex = 13
TabListScroll.Parent = Sidebar

local TabListLayout = Instance.new("UIListLayout")
TabListLayout.Padding = UDim.new(0, 4)
TabListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabListLayout.Parent = TabListScroll

local IconsOnlyBtn = Instance.new("TextButton")
IconsOnlyBtn.Name = "IconsOnlyBtn"
IconsOnlyBtn.Size = UDim2.new(1, -12, 0, 24)
IconsOnlyBtn.Position = UDim2.new(0, 6, 1, -30)
IconsOnlyBtn.BackgroundColor3 = Theme.ElemBg
IconsOnlyBtn.Text = Tr("IconsOnly")
IconsOnlyBtn.TextColor3 = Theme.TextDim
IconsOnlyBtn.Font = Enum.Font.GothamSemibold
IconsOnlyBtn.TextSize = 11
IconsOnlyBtn.ZIndex = 13
IconsOnlyBtn.Parent = Sidebar

BindText("IconsOnly", function(txt)
    if not IconsOnlyMode then
        IconsOnlyBtn.Text = txt
    end
end)

local IconsOnlyCorner = Instance.new("UICorner")
IconsOnlyCorner.CornerRadius = UDim.new(0, 7)
IconsOnlyCorner.Parent = IconsOnlyBtn

local ContentContainer = Instance.new("Frame")
ContentContainer.Name = "ContentContainer"
ContentContainer.Size = UDim2.new(1, -(SidebarWidth + 22), 1, -12)
ContentContainer.Position = UDim2.new(0, SidebarWidth + 14, 0, 6)
ContentContainer.BackgroundTransparency = 1
ContentContainer.ZIndex = 12
ContentContainer.Parent = BodyFrame

local AllTabs = {}
local AllSearchableCards = {}

local function SelectTab(tabObj)
    for _, t in ipairs(AllTabs) do
        local isSel = (t == tabObj)
        t.Page.Visible = isSel
        t.Button.BackgroundColor3 = isSel and Theme.AccentSoft or Theme.CardBg
        t.Indicator.Visible = isSel
        t.TitleLbl.TextColor3 = isSel and Theme.Accent or Theme.TextDim
        t.IconLbl.TextColor3 = isSel and Theme.Accent or Theme.TextDim
    end
end

IconsOnlyBtn.MouseButton1Click:Connect(function()
    PlayBellSound(1.3)
    IconsOnlyMode = not IconsOnlyMode
    SidebarWidth = IconsOnlyMode and 48 or 148
    Sidebar.Size = UDim2.new(0, SidebarWidth, 1, -12)
    ContentContainer.Size = UDim2.new(1, -(SidebarWidth + 22), 1, -12)
    ContentContainer.Position = UDim2.new(0, SidebarWidth + 14, 0, 6)
    IconsOnlyBtn.Text = IconsOnlyMode and "[>]" or Tr("IconsOnly")
    for _, t in ipairs(AllTabs) do
        t.TitleLbl.Visible = not IconsOnlyMode
    end
end)

local function CreateCustomTab(tabNameKey, iconBadge)
    local tabBtn = Instance.new("TextButton")
    tabBtn.Size = UDim2.new(1, -10, 0, 30)
    tabBtn.BackgroundColor3 = Theme.CardBg
    tabBtn.Text = ""
    tabBtn.AutoButtonColor = false
    tabBtn.ZIndex = 14
    tabBtn.Parent = TabListScroll

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = tabBtn

    local indicator = Instance.new("Frame")
    indicator.Size = UDim2.new(0, 3, 0, 18)
    indicator.Position = UDim2.new(0, 3, 0.5, -9)
    indicator.BackgroundColor3 = Theme.Accent
    indicator.BorderSizePixel = 0
    indicator.Visible = false
    indicator.ZIndex = 15
    indicator.Parent = tabBtn

    local indCorner = Instance.new("UICorner")
    indCorner.CornerRadius = UDim.new(1, 0)
    indCorner.Parent = indicator

    local iconLbl = Instance.new("TextLabel")
    iconLbl.Size = UDim2.new(0, 24, 1, 0)
    iconLbl.Position = UDim2.new(0, 8, 0, 0)
    iconLbl.BackgroundTransparency = 1
    iconLbl.Text = iconBadge
    iconLbl.TextColor3 = Theme.TextDim
    iconLbl.Font = Enum.Font.GothamBold
    iconLbl.TextSize = 11
    iconLbl.ZIndex = 15
    iconLbl.Parent = tabBtn

    local titleLbl = Instance.new("TextLabel")
    titleLbl.Size = UDim2.new(1, -36, 1, 0)
    titleLbl.Position = UDim2.new(0, 34, 0, 0)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = Tr(tabNameKey)
    titleLbl.TextColor3 = Theme.TextDim
    titleLbl.Font = Enum.Font.GothamSemibold
    titleLbl.TextSize = 11
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
    titleLbl.ZIndex = 15
    titleLbl.Parent = tabBtn

    BindText(tabNameKey, function(txt)
        titleLbl.Text = txt
    end)

    local page = Instance.new("ScrollingFrame")
    page.Name = tabNameKey .. "_Page"
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = Theme.Accent
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.ZIndex = 13
    page.Parent = ContentContainer

    local colsHolder = Instance.new("Frame")
    colsHolder.Size = UDim2.new(1, -6, 0, 0)
    colsHolder.AutomaticSize = Enum.AutomaticSize.Y
    colsHolder.BackgroundTransparency = 1
    colsHolder.ZIndex = 13
    colsHolder.Parent = page

    local leftCol = Instance.new("Frame")
    leftCol.Name = "LeftCol"
    leftCol.Size = UDim2.new(0.5, -4, 0, 0)
    leftCol.Position = UDim2.new(0, 0, 0, 0)
    leftCol.AutomaticSize = Enum.AutomaticSize.Y
    leftCol.BackgroundTransparency = 1
    leftCol.ZIndex = 13
    leftCol.Parent = colsHolder

    local leftLayout = Instance.new("UIListLayout")
    leftLayout.Padding = UDim.new(0, 8)
    leftLayout.Parent = leftCol

    local rightCol = Instance.new("Frame")
    rightCol.Name = "RightCol"
    rightCol.Size = UDim2.new(0.5, -4, 0, 0)
    rightCol.Position = UDim2.new(0.5, 4, 0, 0)
    rightCol.AutomaticSize = Enum.AutomaticSize.Y
    rightCol.BackgroundTransparency = 1
    rightCol.ZIndex = 13
    rightCol.Parent = colsHolder

    local rightLayout = Instance.new("UIListLayout")
    rightLayout.Padding = UDim.new(0, 8)
    rightLayout.Parent = rightCol

    local tabObj = {
        NameKey = tabNameKey,
        Button = tabBtn,
        Indicator = indicator,
        IconLbl = iconLbl,
        TitleLbl = titleLbl,
        Page = page,
        LeftCol = leftCol,
        RightCol = rightCol,
    }
    table.insert(AllTabs, tabObj)

    tabBtn.MouseButton1Click:Connect(function()
        PlayBellSound(1.35)
        SelectTab(tabObj)
    end)

    function tabObj:CreateCard(sectionTitleKey, columnSide)
        local parentCol = (columnSide == 2) and rightCol or leftCol

        local card = Instance.new("Frame")
        card.Size = UDim2.new(1, 0, 0, 0)
        card.AutomaticSize = Enum.AutomaticSize.Y
        card.BackgroundColor3 = Theme.CardBg
        card.BackgroundTransparency = 0.08
        card.BorderSizePixel = 0
        card.ZIndex = 14
        card.Parent = parentCol

        local cardCorner = Instance.new("UICorner")
        cardCorner.CornerRadius = UDim.new(0, 10)
        cardCorner.Parent = card

        local cardStroke = Instance.new("UIStroke")
        cardStroke.Color = Theme.BorderDim
        cardStroke.Thickness = 1
        cardStroke.Parent = card

        local cardPad = Instance.new("UIPadding")
        cardPad.PaddingTop = UDim.new(0, 8)
        cardPad.PaddingBottom = UDim.new(0, 8)
        cardPad.PaddingLeft = UDim.new(0, 8)
        cardPad.PaddingRight = UDim.new(0, 8)
        cardPad.Parent = card

        local cardList = Instance.new("UIListLayout")
        cardList.Padding = UDim.new(0, 6)
        cardList.Parent = card

        local headerRow = Instance.new("Frame")
        headerRow.Size = UDim2.new(1, 0, 0, 18)
        headerRow.BackgroundTransparency = 1
        headerRow.ZIndex = 15
        headerRow.Parent = card

        local headerAccent = Instance.new("Frame")
        headerAccent.Size = UDim2.new(0, 3, 0, 13)
        headerAccent.Position = UDim2.new(0, 0, 0.5, -6)
        headerAccent.BackgroundColor3 = Theme.Accent
        headerAccent.BorderSizePixel = 0
        headerAccent.ZIndex = 16
        headerAccent.Parent = headerRow

        local headerLbl = Instance.new("TextLabel")
        headerLbl.Size = UDim2.new(1, -8, 1, 0)
        headerLbl.Position = UDim2.new(0, 8, 0, 0)
        headerLbl.BackgroundTransparency = 1
        headerLbl.Text = Tr(sectionTitleKey)
        headerLbl.TextColor3 = Theme.Accent
        headerLbl.Font = Enum.Font.GothamBold
        headerLbl.TextSize = 11
        headerLbl.TextXAlignment = Enum.TextXAlignment.Left
        headerLbl.ZIndex = 16
        headerLbl.Parent = headerRow

        BindText(sectionTitleKey, function(txt)
            headerLbl.Text = txt
        end)

        local cardObj = {}

        local function RegisterSearch(itemFrame, keyOrText)
            local viTxt = Translations.VI[keyOrText] or keyOrText
            local enTxt = Translations.EN[keyOrText] or keyOrText
            local secVi = Translations.VI[sectionTitleKey] or sectionTitleKey
            local secEn = Translations.EN[sectionTitleKey] or sectionTitleKey
            table.insert(AllSearchableCards, {
                Frame = itemFrame,
                Text = string.lower(viTxt .. " " .. enTxt .. " " .. secVi .. " " .. secEn),
                Tab = tabObj
            })
        end

        function cardObj:CreateToggle(cfg)
            local state = cfg.CurrentValue == true
            local row = Instance.new("TextButton")
            row.Size = UDim2.new(1, 0, 0, 30)
            row.BackgroundColor3 = Theme.ElemBg
            row.Text = ""
            row.AutoButtonColor = false
            row.ZIndex = 15
            row.Parent = card

            local rCorner = Instance.new("UICorner")
            rCorner.CornerRadius = UDim.new(0, 7)
            rCorner.Parent = row

            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, -52, 1, 0)
            lbl.Position = UDim2.new(0, 8, 0, 0)
            lbl.BackgroundTransparency = 1
            lbl.Text = Tr(cfg.NameKey or cfg.Name)
            lbl.TextColor3 = Theme.TextMain
            lbl.Font = Enum.Font.GothamMedium
            lbl.TextSize = 11
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.TextTruncate = Enum.TextTruncate.AtEnd
            lbl.ZIndex = 16
            lbl.Parent = row

            if cfg.NameKey then
                BindText(cfg.NameKey, function(txt) lbl.Text = txt end)
            end

            local pill = Instance.new("Frame")
            pill.Size = UDim2.new(0, 34, 0, 16)
            pill.Position = UDim2.new(1, -42, 0.5, -8)
            pill.BackgroundColor3 = state and Theme.AccentDark or Theme.PillOff
            pill.ZIndex = 16
            pill.Parent = row

            local pCorner = Instance.new("UICorner")
            pCorner.CornerRadius = UDim.new(1, 0)
            pCorner.Parent = pill

            local knob = Instance.new("Frame")
            knob.Size = UDim2.new(0, 12, 0, 12)
            knob.Position = state and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
            knob.BackgroundColor3 = state and Theme.Accent or Theme.TextMain
            knob.ZIndex = 17
            knob.Parent = pill

            local kCorner = Instance.new("UICorner")
            kCorner.CornerRadius = UDim.new(1, 0)
            kCorner.Parent = knob

            local function SetVisual(val)
                state = val
                pill.BackgroundColor3 = state and Theme.AccentDark or Theme.PillOff
                knob.BackgroundColor3 = state and Theme.Accent or Theme.TextMain
                knob.Position = state and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
            end

            local ctrl = {}
            function ctrl:Set(val, silentSound)
                local nextVal = (val == true)
                if nextVal and not state and not silentSound then
                    PlayBellSound(1.3)
                end
                SetVisual(nextVal)
                if cfg.Callback then
                    task.spawn(function()
                        pcall(cfg.Callback, state)
                    end)
                end
            end

            row.MouseButton1Click:Connect(function()
                ctrl:Set(not state, false)
            end)

            RegisterSearch(row, cfg.NameKey or cfg.Name)
            return ctrl
        end

        function cardObj:CreateButton(cfg)
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, 0, 0, 29)
            btn.BackgroundColor3 = Theme.ElemBg
            btn.Text = ""
            btn.AutoButtonColor = false
            btn.ZIndex = 15
            btn.Parent = card

            local bCorner = Instance.new("UICorner")
            bCorner.CornerRadius = UDim.new(0, 7)
            bCorner.Parent = btn

            local bStroke = Instance.new("UIStroke")
            bStroke.Color = Theme.BorderDim
            bStroke.Thickness = 1
            bStroke.Parent = btn

            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, -30, 1, 0)
            lbl.Position = UDim2.new(0, 8, 0, 0)
            lbl.BackgroundTransparency = 1
            lbl.Text = Tr(cfg.NameKey or cfg.Name)
            lbl.TextColor3 = Theme.TextMain
            lbl.Font = Enum.Font.GothamMedium
            lbl.TextSize = 11
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.TextTruncate = Enum.TextTruncate.AtEnd
            lbl.ZIndex = 16
            lbl.Parent = btn

            if cfg.NameKey then
                BindText(cfg.NameKey, function(txt) lbl.Text = txt end)
            end

            local runBadge = Instance.new("TextLabel")
            runBadge.Size = UDim2.new(0, 18, 0, 18)
            runBadge.Position = UDim2.new(1, -24, 0.5, -9)
            runBadge.BackgroundColor3 = Theme.AccentSoft
            runBadge.Text = ">"
            runBadge.TextColor3 = Theme.Accent
            runBadge.Font = Enum.Font.GothamBold
            runBadge.TextSize = 11
            runBadge.ZIndex = 16
            runBadge.Parent = btn

            local rbCorner = Instance.new("UICorner")
            rbCorner.CornerRadius = UDim.new(0, 5)
            rbCorner.Parent = runBadge

            btn.MouseButton1Click:Connect(function()
                PlayBellSound(1.2)
                btn.BackgroundColor3 = Theme.AccentSoft
                task.delay(0.15, function()
                    if btn then btn.BackgroundColor3 = Theme.ElemBg end
                end)
                if cfg.Callback then
                    task.spawn(function()
                        local ok, err = pcall(cfg.Callback)
                        if not ok then
                            Notify({Title = "Button Error", Content = tostring(err), Duration = 4})
                        end
                    end)
                end
            end)

            RegisterSearch(btn, cfg.NameKey or cfg.Name)
            return btn
        end

        function cardObj:CreateSlider(cfg)
            local minVal = cfg.Range[1]
            local maxVal = cfg.Range[2]
            local inc = cfg.Increment or 1
            local curVal = cfg.CurrentValue or minVal

            local box = Instance.new("Frame")
            box.Size = UDim2.new(1, 0, 0, 42)
            box.BackgroundColor3 = Theme.ElemBg
            box.ZIndex = 15
            box.Parent = card

            local sCorner = Instance.new("UICorner")
            sCorner.CornerRadius = UDim.new(0, 7)
            sCorner.Parent = box

            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, -55, 0, 18)
            lbl.Position = UDim2.new(0, 8, 0, 3)
            lbl.BackgroundTransparency = 1
            lbl.Text = Tr(cfg.NameKey or cfg.Name)
            lbl.TextColor3 = Theme.TextMain
            lbl.Font = Enum.Font.GothamMedium
            lbl.TextSize = 11
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.TextTruncate = Enum.TextTruncate.AtEnd
            lbl.ZIndex = 16
            lbl.Parent = box

            if cfg.NameKey then
                BindText(cfg.NameKey, function(txt) lbl.Text = txt end)
            end

            local valLbl = Instance.new("TextLabel")
            valLbl.Size = UDim2.new(0, 44, 0, 18)
            valLbl.Position = UDim2.new(1, -50, 0, 3)
            valLbl.BackgroundTransparency = 1
            valLbl.Text = tostring(curVal)
            valLbl.TextColor3 = Theme.Accent
            valLbl.Font = Enum.Font.GothamBold
            valLbl.TextSize = 11
            valLbl.TextXAlignment = Enum.TextXAlignment.Right
            valLbl.ZIndex = 16
            valLbl.Parent = box

            local track = Instance.new("TextButton")
            track.Size = UDim2.new(1, -16, 0, 8)
            track.Position = UDim2.new(0, 8, 0, 26)
            track.BackgroundColor3 = Theme.PillOff
            track.Text = ""
            track.AutoButtonColor = false
            track.ZIndex = 16
            track.Parent = box

            local tCorner = Instance.new("UICorner")
            tCorner.CornerRadius = UDim.new(1, 0)
            tCorner.Parent = track

            local initAlpha = math.clamp((curVal - minVal) / math.max(maxVal - minVal, 0.001), 0, 1)
            local fill = Instance.new("Frame")
            fill.Size = UDim2.new(initAlpha, 0, 1, 0)
            fill.BackgroundColor3 = Theme.Accent
            fill.BorderSizePixel = 0
            fill.ZIndex = 17
            fill.Parent = track

            local fCorner = Instance.new("UICorner")
            fCorner.CornerRadius = UDim.new(1, 0)
            fCorner.Parent = fill

            local sliding = false
            local function UpdateFromX(inputX)
                local absPos = track.AbsolutePosition.X
                local absSize = math.max(track.AbsoluteSize.X, 1)
                local alpha = math.clamp((inputX - absPos) / absSize, 0, 1)
                local raw = minVal + (maxVal - minVal) * alpha
                local stepped = math.floor((raw / inc) + 0.5) * inc
                stepped = math.clamp(stepped, minVal, maxVal)
                curVal = stepped
                valLbl.Text = tostring(curVal)
                fill.Size = UDim2.new(math.clamp((curVal - minVal) / math.max(maxVal - minVal, 0.001), 0, 1), 0, 1, 0)
                if cfg.Callback then
                    pcall(cfg.Callback, curVal)
                end
            end

            track.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    sliding = true
                    UpdateFromX(input.Position.X)
                end
            end)

            UserInputService.InputChanged:Connect(function(input)
                if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    UpdateFromX(input.Position.X)
                end
            end)

            UserInputService.InputEnded:Connect(function(input)
                if sliding and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                    sliding = false
                end
            end)

            local ctrl = {}
            function ctrl:Set(v)
                curVal = math.clamp(v, minVal, maxVal)
                valLbl.Text = tostring(curVal)
                fill.Size = UDim2.new(math.clamp((curVal - minVal) / math.max(maxVal - minVal, 0.001), 0, 1), 0, 1, 0)
                if cfg.Callback then pcall(cfg.Callback, curVal) end
            end

            RegisterSearch(box, cfg.NameKey or cfg.Name)
            return ctrl
        end

        function cardObj:CreateDropdown(cfg)
            local options = cfg.Options or {}
            local currentOpt = cfg.CurrentOption or (options[1] or "Select")
            local expanded = false

            local wrap = Instance.new("Frame")
            wrap.Size = UDim2.new(1, 0, 0, 44)
            wrap.AutomaticSize = Enum.AutomaticSize.Y
            wrap.BackgroundColor3 = Theme.ElemBg
            wrap.ZIndex = 15
            wrap.Parent = card

            local wCorner = Instance.new("UICorner")
            wCorner.CornerRadius = UDim.new(0, 7)
            wCorner.Parent = wrap

            local wList = Instance.new("UIListLayout")
            wList.Padding = UDim.new(0, 2)
            wList.Parent = wrap

            local headerBtn = Instance.new("TextButton")
            headerBtn.Size = UDim2.new(1, 0, 0, 42)
            headerBtn.BackgroundTransparency = 1
            headerBtn.Text = ""
            headerBtn.ZIndex = 16
            headerBtn.Parent = wrap

            local topTitle = Instance.new("TextLabel")
            topTitle.Size = UDim2.new(1, -28, 0, 16)
            topTitle.Position = UDim2.new(0, 8, 0, 4)
            topTitle.BackgroundTransparency = 1
            topTitle.Text = Tr(cfg.NameKey or cfg.Name)
            topTitle.TextColor3 = Theme.TextDim
            topTitle.Font = Enum.Font.Gotham
            topTitle.TextSize = 10
            topTitle.TextXAlignment = Enum.TextXAlignment.Left
            topTitle.ZIndex = 17
            topTitle.Parent = headerBtn

            if cfg.NameKey then
                BindText(cfg.NameKey, function(txt) topTitle.Text = txt end)
            end

            local selLbl = Instance.new("TextLabel")
            selLbl.Size = UDim2.new(1, -28, 0, 18)
            selLbl.Position = UDim2.new(0, 8, 0, 20)
            selLbl.BackgroundTransparency = 1
            selLbl.Text = tostring(currentOpt)
            selLbl.TextColor3 = Theme.TextMain
            selLbl.Font = Enum.Font.GothamBold
            selLbl.TextSize = 11
            selLbl.TextXAlignment = Enum.TextXAlignment.Left
            selLbl.TextTruncate = Enum.TextTruncate.AtEnd
            selLbl.ZIndex = 17
            selLbl.Parent = headerBtn

            local arrowLbl = Instance.new("TextLabel")
            arrowLbl.Size = UDim2.new(0, 20, 1, 0)
            arrowLbl.Position = UDim2.new(1, -24, 0, 0)
            arrowLbl.BackgroundTransparency = 1
            arrowLbl.Text = "v"
            arrowLbl.TextColor3 = Theme.Accent
            arrowLbl.Font = Enum.Font.GothamBold
            arrowLbl.TextSize = 12
            arrowLbl.ZIndex = 17
            arrowLbl.Parent = headerBtn

            local optHolder = Instance.new("Frame")
            optHolder.Size = UDim2.new(1, 0, 0, 0)
            optHolder.AutomaticSize = Enum.AutomaticSize.Y
            optHolder.BackgroundTransparency = 1
            optHolder.Visible = false
            optHolder.ZIndex = 16
            optHolder.Parent = wrap

            local optLayout = Instance.new("UIListLayout")
            optLayout.Padding = UDim.new(0, 2)
            optLayout.Parent = optHolder

            local optPad = Instance.new("UIPadding")
            optPad.PaddingLeft = UDim.new(0, 6)
            optPad.PaddingRight = UDim.new(0, 6)
            optPad.PaddingBottom = UDim.new(0, 6)
            optPad.Parent = optHolder

            local function RebuildOptions(newOpts)
                options = newOpts or {}
                for _, child in ipairs(optHolder:GetChildren()) do
                    if child:IsA("TextButton") then
                        child:Destroy()
                    end
                end
                for _, opt in ipairs(options) do
                    local ob = Instance.new("TextButton")
                    ob.Size = UDim2.new(1, 0, 0, 24)
                    ob.BackgroundColor3 = (opt == currentOpt) and Theme.AccentSoft or Theme.CardBg
                    ob.Text = "  " .. tostring(opt)
                    ob.TextColor3 = (opt == currentOpt) and Theme.Accent or Theme.TextMain
                    ob.Font = Enum.Font.GothamMedium
                    ob.TextSize = 11
                    ob.TextXAlignment = Enum.TextXAlignment.Left
                    ob.ZIndex = 17
                    ob.Parent = optHolder

                    local oc = Instance.new("UICorner")
                    oc.CornerRadius = UDim.new(0, 5)
                    oc.Parent = ob

                    ob.MouseButton1Click:Connect(function()
                        PlayBellSound(1.3)
                        currentOpt = opt
                        selLbl.Text = tostring(opt)
                        expanded = false
                        optHolder.Visible = false
                        arrowLbl.Text = "v"
                        RebuildOptions(options)
                        if cfg.Callback then
                            pcall(cfg.Callback, opt)
                        end
                    end)
                end
            end

            RebuildOptions(options)

            headerBtn.MouseButton1Click:Connect(function()
                expanded = not expanded
                optHolder.Visible = expanded
                arrowLbl.Text = expanded and "^" or "v"
            end)

            local ctrl = {}
            function ctrl:Refresh(newList)
                RebuildOptions(newList)
            end
            function ctrl:Set(val)
                currentOpt = val
                selLbl.Text = tostring(val)
                RebuildOptions(options)
                if cfg.Callback then pcall(cfg.Callback, val) end
            end

            RegisterSearch(wrap, cfg.NameKey or cfg.Name)
            return ctrl
        end

        function cardObj:CreateInput(cfg)
            local box = Instance.new("Frame")
            box.Size = UDim2.new(1, 0, 0, 44)
            box.BackgroundColor3 = Theme.ElemBg
            box.ZIndex = 15
            box.Parent = card

            local iCorner = Instance.new("UICorner")
            iCorner.CornerRadius = UDim.new(0, 7)
            iCorner.Parent = box

            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, -16, 0, 16)
            lbl.Position = UDim2.new(0, 8, 0, 3)
            lbl.BackgroundTransparency = 1
            lbl.Text = Tr(cfg.NameKey or cfg.Name)
            lbl.TextColor3 = Theme.TextDim
            lbl.Font = Enum.Font.Gotham
            lbl.TextSize = 10
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.ZIndex = 16
            lbl.Parent = box

            if cfg.NameKey then
                BindText(cfg.NameKey, function(txt) lbl.Text = txt end)
            end

            local tb = Instance.new("TextBox")
            tb.Size = UDim2.new(1, -16, 0, 20)
            tb.Position = UDim2.new(0, 8, 0, 20)
            tb.BackgroundColor3 = Theme.CardBg
            tb.PlaceholderText = cfg.PlaceholderKey and Tr(cfg.PlaceholderKey) or (cfg.PlaceholderText or "")
            tb.PlaceholderColor3 = Theme.TextDim
            tb.Text = ""
            tb.TextColor3 = Theme.TextMain
            tb.Font = Enum.Font.Gotham
            tb.TextSize = 11
            tb.TextXAlignment = Enum.TextXAlignment.Left
            tb.ClearTextOnFocus = false
            tb.ZIndex = 16
            tb.Parent = box

            if cfg.PlaceholderKey then
                BindText(cfg.PlaceholderKey, function(txt) tb.PlaceholderText = txt end)
            end

            local tbCorner = Instance.new("UICorner")
            tbCorner.CornerRadius = UDim.new(0, 5)
            tbCorner.Parent = tb

            local tbPad = Instance.new("UIPadding")
            tbPad.PaddingLeft = UDim.new(0, 6)
            tbPad.Parent = tb

            tb:GetPropertyChangedSignal("Text"):Connect(function()
                if cfg.Callback then pcall(cfg.Callback, tb.Text) end
            end)

            RegisterSearch(box, cfg.NameKey or cfg.Name)
            return tb
        end

        function cardObj:CreateParagraph(cfg)
            local box = Instance.new("Frame")
            box.Size = UDim2.new(1, 0, 0, 0)
            box.AutomaticSize = Enum.AutomaticSize.Y
            box.BackgroundColor3 = Theme.ElemBg
            box.ZIndex = 15
            box.Parent = card

            local pCorner = Instance.new("UICorner")
            pCorner.CornerRadius = UDim.new(0, 7)
            pCorner.Parent = box

            local pPad = Instance.new("UIPadding")
            pPad.PaddingTop = UDim.new(0, 6)
            pPad.PaddingBottom = UDim.new(0, 6)
            pPad.PaddingLeft = UDim.new(0, 8)
            pPad.PaddingRight = UDim.new(0, 8)
            pPad.Parent = box

            local pList = Instance.new("UIListLayout")
            pList.Padding = UDim.new(0, 2)
            pList.Parent = box

            local tLbl = Instance.new("TextLabel")
            tLbl.Size = UDim2.new(1, 0, 0, 15)
            tLbl.BackgroundTransparency = 1
            tLbl.Text = cfg.TitleKey and Tr(cfg.TitleKey) or (cfg.Title or "")
            tLbl.TextColor3 = Theme.Accent
            tLbl.Font = Enum.Font.GothamBold
            tLbl.TextSize = 11
            tLbl.TextXAlignment = Enum.TextXAlignment.Left
            tLbl.ZIndex = 16
            tLbl.Parent = box

            local cLbl = Instance.new("TextLabel")
            cLbl.Size = UDim2.new(1, 0, 0, 0)
            cLbl.AutomaticSize = Enum.AutomaticSize.Y
            cLbl.BackgroundTransparency = 1
            cLbl.Text = cfg.ContentKey and Tr(cfg.ContentKey) or (cfg.Content or "")
            cLbl.TextColor3 = Theme.TextDim
            cLbl.Font = Enum.Font.Gotham
            cLbl.TextSize = 10
            cLbl.TextWrapped = true
            cLbl.TextXAlignment = Enum.TextXAlignment.Left
            cLbl.ZIndex = 16
            cLbl.Parent = box

            if cfg.TitleKey then
                BindText(cfg.TitleKey, function(txt) tLbl.Text = txt end)
            end
            if cfg.ContentKey then
                BindText(cfg.ContentKey, function(txt) cLbl.Text = txt end)
            end

            RegisterSearch(box, (cfg.TitleKey or cfg.Title or "") .. " " .. (cfg.ContentKey or cfg.Content or ""))
            return box
        end

        return cardObj
    end

    return tabObj
end

local function ApplyLanguage(langCode)
    CurrentLang = (langCode == "EN") and "EN" or "VI"
    for _, item in ipairs(LocalizedBindings) do
        pcall(item.Apply, Tr(item.Key))
    end
end

SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    local q = string.lower(SearchBox.Text)
    for _, item in ipairs(AllSearchableCards) do
        if item.Frame and item.Frame.Parent then
            if q == "" then
                item.Frame.Visible = true
            else
                item.Frame.Visible = string.find(item.Text, q, 1, true) ~= nil
            end
        end
    end
end)

local AimbotTab = CreateCustomTab("Tab_Aimbot", "AIM")
local TeamTab = CreateCustomTab("Tab_Teams", "TM")
local ESPTab = CreateCustomTab("Tab_ESP", "ESP")
local VisualsTab = CreateCustomTab("Tab_Visuals", "VIS")
local ShiftScriptTab = CreateCustomTab("Tab_Hub", "HUB")
local SettingsTab = CreateCustomTab("Tab_Settings", "SET")
local ConfigTab = CreateCustomTab("Tab_Configs", "CFG")
local CreditsTab = CreateCustomTab("Tab_Credits", "CR")

SelectTab(AimbotTab)

local QuickAimGui = Instance.new("ScreenGui")
QuickAimGui.Name = "w_5_QuickAimGui"
QuickAimGui.ResetOnSpawn = false
QuickAimGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
QuickAimGui.Enabled = false
QuickAimGui.Parent = ParentGui

local QuickAimBtn = Instance.new("TextButton")
QuickAimBtn.Name = "QuickAimButton"
QuickAimBtn.Size = UDim2.new(0, 62, 0, 62)
QuickAimBtn.Position = UDim2.new(0.82, 0, 0.40, 0)
QuickAimBtn.BackgroundColor3 = Theme.BgDark
QuickAimBtn.BackgroundTransparency = 0.12
QuickAimBtn.TextColor3 = Theme.TextMain
QuickAimBtn.Text = "AIM\nOFF"
QuickAimBtn.Font = Enum.Font.GothamBold
QuickAimBtn.TextSize = 13
QuickAimBtn.AutoButtonColor = false
QuickAimBtn.Parent = QuickAimGui

local QuickAimCorner = Instance.new("UICorner")
QuickAimCorner.CornerRadius = UDim.new(1, 0)
QuickAimCorner.Parent = QuickAimBtn

local QuickAimStroke = Instance.new("UIStroke")
QuickAimStroke.Color = Theme.Accent
QuickAimStroke.Thickness = 2
QuickAimStroke.Transparency = 0.15
QuickAimStroke.Parent = QuickAimBtn

local function UpdateQuickAimVisual()
    if AimbotEnabled then
        QuickAimBtn.Text = "AIM\nON"
        QuickAimBtn.BackgroundColor3 = Color3.fromRGB(165, 28, 32)
        QuickAimStroke.Color = Theme.Accent
    else
        QuickAimBtn.Text = "AIM\nOFF"
        QuickAimBtn.BackgroundColor3 = Theme.BgDark
        QuickAimStroke.Color = Theme.Accent
    end
end

local AimMainCard = AimbotTab:CreateCard("Card_AimMain", 1)
local AimSettingsCard = AimbotTab:CreateCard("Card_AimSettings", 2)

local AimbotMainToggle = AimMainCard:CreateToggle({
    NameKey = "Tgl_Aimbot",
    CurrentValue = false,
    Callback = function(Value)
        AimbotEnabled = Value
        if not Value and not SilentAimEnabled then
            LockedTarget = nil
        end
        UpdateQuickAimVisual()
    end,
})

local SilentAimToggle = AimMainCard:CreateToggle({
    NameKey = "Tgl_SilentAim",
    CurrentValue = false,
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

MakeDraggable(QuickAimBtn, QuickAimBtn, function()
    AimbotEnabled = not AimbotEnabled
    if not AimbotEnabled and not SilentAimEnabled then
        LockedTarget = nil
    end
    UpdateQuickAimVisual()
    AimbotMainToggle:Set(AimbotEnabled, false)
end)

local QuickAimBtnToggle = AimMainCard:CreateToggle({
    NameKey = "Tgl_QuickAim",
    CurrentValue = false,
    Callback = function(Value)
        QuickAimGuiEnabled = Value
        QuickAimGui.Enabled = Value
    end,
})

local AimTargetDropdown = AimMainCard:CreateDropdown({
    NameKey = "Drp_TargetPart",
    Options = {"Head", "Body", "Left Arm", "Right Arm", "Left Leg", "Right Leg", "Random Body"},
    CurrentOption = "Head",
    Callback = function(Option)
        AimTargetMode = Option
    end,
})

local SmoothAimToggle = AimSettingsCard:CreateToggle({
    NameKey = "Tgl_SmoothAim",
    CurrentValue = false,
    Callback = function(Value)
        SmoothAimEnabled = Value
    end,
})

local SmoothSpeedSlider = AimSettingsCard:CreateSlider({
    NameKey = "Sld_SmoothSpeed",
    Range = {5, 30},
    Increment = 1,
    CurrentValue = 12,
    Callback = function(Value)
        SmoothnessValue = Value
    end,
})

local ShowFOVToggle = AimSettingsCard:CreateToggle({
    NameKey = "Tgl_ShowFOV",
    CurrentValue = true,
    Callback = function(Value)
        ShowFOVCircle = Value
    end,
})

local FOVSlider = AimSettingsCard:CreateSlider({
    NameKey = "Sld_FOVRadius",
    Range = {100, 120},
    Increment = 1,
    CurrentValue = 100,
    Callback = function(Value)
        FOVRadius = Value
        if FOVDrawing then
            FOVDrawing.Radius = Value
        end
    end,
})

local WallCheckToggle = AimSettingsCard:CreateToggle({
    NameKey = "Tgl_WallCheck",
    CurrentValue = false,
    Callback = function(Value)
        WallCheckEnabled = Value
    end,
})

local TeamManageCard = TeamTab:CreateCard("Card_TeamManage", 1)
local TeamServerCard = TeamTab:CreateCard("Card_TeamServer", 2)

local TeamCheckToggle = TeamManageCard:CreateToggle({
    NameKey = "Tgl_TeamCheck",
    CurrentValue = false,
    Callback = function(Value)
        TeamCheckEnabled = Value
    end,
})

TeamManageCard:CreateParagraph({
    TitleKey = "Para_TeamHow_T",
    ContentKey = "Para_TeamHow_C",
})

local typedName = ""
TeamManageCard:CreateInput({
    NameKey = "Inp_TeammateName",
    PlaceholderKey = "Inp_TeammateName_P",
    Callback = function(Text)
        typedName = Text
    end,
})

TeamManageCard:CreateButton({
    NameKey = "Btn_AddTyped",
    Callback = function()
        if LockTeam then
            Notify({Title = "Error", Content = CurrentLang == "VI" and "Danh sách đội đang khóa!" or "Team is locked!", Duration = 2})
            return
        end
        local found = false
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                if string.find(string.lower(player.Name), string.lower(typedName)) or string.find(string.lower(player.DisplayName), string.lower(typedName)) then
                    ManualTeammates[player] = true
                    found = true
                    Notify({
                        Title = CurrentLang == "VI" and "Đã thêm đồng đội" or "Teammate Added",
                        Content = player.Name .. " (" .. player.DisplayName .. ")",
                        Duration = 2,
                    })
                end
            end
        end
        if not found then
            Notify({Title = "Not Found", Content = typedName, Duration = 2})
        end
    end,
})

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
local playerDropdown = TeamServerCard:CreateDropdown({
    NameKey = "Drp_SelectPlayer",
    Options = GetPlayerNames(),
    CurrentOption = "Select Player",
    Callback = function(Option)
        selectedDropdownPlayer = Option
    end,
})

TeamServerCard:CreateButton({
    NameKey = "Btn_AddSelected",
    Callback = function()
        if LockTeam then
            Notify({Title = "Error", Content = CurrentLang == "VI" and "Danh sách đội đang khóa!" or "Team is locked!", Duration = 2})
            return
        end
        if selectedDropdownPlayer and selectedDropdownPlayer ~= "Select Player" and selectedDropdownPlayer ~= "No other players" then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and (player.Name .. " (" .. player.DisplayName .. ")") == selectedDropdownPlayer then
                    ManualTeammates[player] = true
                    Notify({
                        Title = CurrentLang == "VI" and "Đã thêm đồng đội" or "Teammate Added",
                        Content = player.Name,
                        Duration = 2,
                    })
                end
            end
        end
    end,
})

task.spawn(function()
    while true do
        task.wait(2.5)
        pcall(function()
            playerDropdown:Refresh(GetPlayerNames())
        end)
    end
end)

local LockTeamToggle = TeamServerCard:CreateToggle({
    NameKey = "Tgl_LockTeam",
    CurrentValue = false,
    Callback = function(Value)
        LockTeam = Value
    end,
})

TeamServerCard:CreateButton({
    NameKey = "Btn_RefreshTeam",
    Callback = function()
        ManualTeammates = {}
        LockedTarget = nil
        Notify({
            Title = CurrentLang == "VI" and "Đã làm mới" or "Refreshed",
            Content = CurrentLang == "VI" and "Đã xóa toàn bộ đồng đội!" or "Teammate list has been cleared!",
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

local ESPWorldCard = ESPTab:CreateCard("Card_ESPWorld", 1)
local ESPOverlayCard = ESPTab:CreateCard("Card_ESPOverlay", 2)

local LoopPlayerESPToggle = ESPWorldCard:CreateToggle({
    NameKey = "Tgl_PlayerESP",
    CurrentValue = false,
    Callback = function(Value)
        LoopPlayerESPEnabled = Value
        if not Value then
            ClearAllPlayerESP()
        end
    end,
})

local ShopESPToggle = ESPWorldCard:CreateToggle({
    NameKey = "Tgl_ShopESP",
    CurrentValue = false,
    Callback = function(Value)
        ShopESPEnabled = Value
        if Value then
            RefreshShopESP()
        else
            ClearObjectESPList(ShopESPObjects)
        end
    end,
})

local GiftESPToggle = ESPWorldCard:CreateToggle({
    NameKey = "Tgl_GiftESP",
    CurrentValue = false,
    Callback = function(Value)
        GiftESPEnabled = Value
        if Value then
            RefreshGiftESP()
        else
            ClearObjectESPList(GiftESPObjects)
        end
    end,
})

local TrashESPToggle = ESPWorldCard:CreateToggle({
    NameKey = "Tgl_TrashESP",
    CurrentValue = false,
    Callback = function(Value)
        TrashESPEnabled = Value
        if Value then
            RefreshTrashESP()
        else
            ClearObjectESPList(TrashESPObjects)
        end
    end,
})

local ChestESPToggle = ESPWorldCard:CreateToggle({
    NameKey = "Tgl_ChestESP",
    CurrentValue = false,
    Callback = function(Value)
        ChestESPEnabled = Value
        if Value then
            RefreshChestESP()
        else
            ClearObjectESPList(ChestESPObjects)
        end
    end,
})

local ESPHPToggle = ESPOverlayCard:CreateToggle({
    NameKey = "Tgl_ESPHP",
    CurrentValue = false,
    Callback = function(Value)
        ESPHPEnabled = Value
    end,
})

local ESPDistToggle = ESPOverlayCard:CreateToggle({
    NameKey = "Tgl_ESPDist",
    CurrentValue = false,
    Callback = function(Value)
        ESPDistEnabled = Value
    end,
})

local ESPNameToggle = ESPOverlayCard:CreateToggle({
    NameKey = "Tgl_ESPName",
    CurrentValue = false,
    Callback = function(Value)
        ESPNameEnabled = Value
    end,
})

local VisFixCard = VisualsTab:CreateCard("Card_VisFix", 1)
local VisCharCard = VisualsTab:CreateCard("Card_VisChar", 2)

VisFixCard:CreateButton({
    NameKey = "Btn_FixCam",
    Callback = function()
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
        Notify({
            Title = CurrentLang == "VI" and "Đã sửa Camera" or "Camera Fixed",
            Content = CurrentLang == "VI" and "Đã khôi phục góc nhìn camera!" or "Camera rotation restored!",
            Duration = 3,
        })
    end,
})

VisFixCard:CreateButton({
    NameKey = "Btn_FixMove",
    Callback = function()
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
        Notify({
            Title = CurrentLang == "VI" and "Đã sửa Di chuyển" or "Movement Fixed",
            Content = CurrentLang == "VI" and "Đã mở khóa di chuyển nhân vật!" or "Character movement restored!",
            Duration = 3,
        })
    end,
})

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

local HidePlayerToggle = VisCharCard:CreateToggle({
    NameKey = "Tgl_HidePlayer",
    CurrentValue = false,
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

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "w_5_MobileShiftLockGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Enabled = false
ScreenGui.Parent = ParentGui

local ShiftBtn = Instance.new("TextButton")
ShiftBtn.Name = "ShiftLockButton"
ShiftBtn.Size = UDim2.new(0, ShiftLockButtonSize, 0, ShiftLockButtonSize)
ShiftBtn.Position = UDim2.new(0.82, 0, 0.55, 0)
ShiftBtn.BackgroundColor3 = Theme.BgDark
ShiftBtn.BackgroundTransparency = 0.12
ShiftBtn.TextColor3 = Theme.TextMain
ShiftBtn.Text = "SL\nOFF"
ShiftBtn.Font = Enum.Font.GothamBold
ShiftBtn.TextSize = 14
ShiftBtn.AutoButtonColor = false
ShiftBtn.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(1, 0)
UICorner.Parent = ShiftBtn

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Theme.Accent
UIStroke.Thickness = 2
UIStroke.Transparency = 0.15
UIStroke.Parent = ShiftBtn

local function UpdateShiftLockVisual()
    if MobileShiftLockActive then
        ShiftBtn.Text = "SL\nON"
        ShiftBtn.BackgroundColor3 = Theme.AccentDark
        UIStroke.Color = Theme.Accent
    else
        ShiftBtn.Text = "SL\nOFF"
        ShiftBtn.BackgroundColor3 = Theme.BgDark
        UIStroke.Color = ShiftLockPosLocked and Theme.JadeAccent or Theme.Accent
    end
end

local slDragging = false
local slDragStart = Vector2.zero
local slStartPos = UDim2.new()
local slMoved = 0

ShiftBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if not ShiftLockPosLocked then
            slDragging = true
            slDragStart = Vector2.new(input.Position.X, input.Position.Y)
            slStartPos = ShiftBtn.Position
            slMoved = 0
        end
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if slDragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local currentPos = Vector2.new(input.Position.X, input.Position.Y)
        local delta = currentPos - slDragStart
        slMoved = delta.Magnitude
        ShiftBtn.Position = UDim2.new(
            slStartPos.X.Scale,
            slStartPos.X.Offset + delta.X,
            slStartPos.Y.Scale,
            slStartPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        local wasDrag = slDragging and slMoved > 8
        slDragging = false
        if not wasDrag and input.Target == ShiftBtn then
            MobileShiftLockActive = not MobileShiftLockActive
            if MobileShiftLockActive then
                PlayBellSound(1.3)
            end
            UpdateShiftLockVisual()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.AutoRotate = not MobileShiftLockActive
            end
        end
    end
end)

local ShiftLockCard = ShiftScriptTab:CreateCard("Card_ShiftLock", 1)
local AnotherScriptCard = ShiftScriptTab:CreateCard("Card_AnotherHub", 2)

local MobileShiftLockToggle = ShiftLockCard:CreateToggle({
    NameKey = "Tgl_MobileSL",
    CurrentValue = false,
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

local ShiftLockSizeSlider = ShiftLockCard:CreateSlider({
    NameKey = "Sld_SLSize",
    Range = {42, 110},
    Increment = 2,
    CurrentValue = 64,
    Callback = function(Value)
        ShiftLockButtonSize = Value
        ShiftBtn.Size = UDim2.new(0, Value, 0, Value)
        ShiftBtn.TextSize = math.clamp(math.floor(Value * 0.22), 11, 24)
    end,
})

local LockShiftLockPosToggle = ShiftLockCard:CreateToggle({
    NameKey = "Tgl_LockSLPos",
    CurrentValue = false,
    Callback = function(Value)
        ShiftLockPosLocked = Value
        slDragging = false
        UpdateShiftLockVisual()
    end,
})

local function AntiLagSet(obj, prop, value)
    pcall(function()
        local old = obj[prop]
        AntiLagSaved[obj] = AntiLagSaved[obj] or {}
        if AntiLagSaved[obj][prop] == nil then
            AntiLagSaved[obj][prop] = old
        end
        obj[prop] = value
    end)
end

local function AntiLagOptimize(v)
    if not AntiLagActive then return end
    if v:IsA("BasePart") then
        AntiLagSet(v, "Material", Enum.Material.SmoothPlastic)
        AntiLagSet(v, "Reflectance", 0)
        AntiLagSet(v, "CastShadow", false)
        if v:IsA("MeshPart") then
            AntiLagSet(v, "RenderFidelity", Enum.RenderFidelity.Performance)
        end
    elseif v:IsA("ParticleEmitter") then
        AntiLagSet(v, "Enabled", false)
        AntiLagSet(v, "Lifetime", NumberRange.new(0))
        AntiLagSet(v, "Transparency", NumberSequence.new(1))
    elseif v:IsA("Trail") or v:IsA("Beam") then
        AntiLagSet(v, "Enabled", false)
        AntiLagSet(v, "Transparency", NumberSequence.new(1))
    elseif v:IsA("PostEffect") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles")
        or v:IsA("Light") or v:IsA("Highlight") or v:IsA("Clouds") then
        AntiLagSet(v, "Enabled", false)
    elseif v:IsA("Explosion") then
        AntiLagSet(v, "Visible", false)
    elseif v:IsA("Texture") or (v:IsA("Decal") and not (v.Parent and v.Parent.Name == "Head")) then
        AntiLagSet(v, "Transparency", 1)
    elseif v:IsA("Atmosphere") then
        AntiLagSet(v, "Density", 0)
    end
end

local function DisableAntiLag()
    AntiLagActive = false
    for _, c in ipairs(AntiLagConnections) do
        pcall(function() c:Disconnect() end)
    end
    table.clear(AntiLagConnections)
    for obj, props in pairs(AntiLagSaved) do
        for prop, value in pairs(props) do
            pcall(function() obj[prop] = value end)
        end
    end
    table.clear(AntiLagSaved)
    pcall(function() if setfpscap then setfpscap(AntiLagOldFps) end end)
    env.TSB_AntiLag = nil
    ding()
    pcall(function()
        StarterGui:SetCore("SendNotification", {Title = "Anti Lag", Text = "Disabled!", Duration = 4})
    end)
    Notify({Title = "Anti Lag", Content = CurrentLang == "VI" and "Đã tắt & khôi phục đồ họa!" or "Disabled & restored settings!", Duration = 3})
end

local function ToggleOriginalAntiLag()
    if AntiLagActive or env.TSB_AntiLag then
        local answer = Instance.new("BindableFunction")
        answer.OnInvoke = function(button)
            if button == "Yes" then
                DisableAntiLag()
            end
        end
        ding()
        pcall(function()
            StarterGui:SetCore("SendNotification", {
                Title = "Anti Lag",
                Text = "Are you sure you want to turn off Anti-Lag?",
                Duration = 10,
                Button1 = "Yes",
                Button2 = "No",
                Callback = answer,
            })
        end)
        Notify({Title = "Anti Lag", Content = CurrentLang == "VI" and "Chọn Yes ở thông báo góc dưới để tắt." or "Confirm Yes on Roblox popup to disable.", Duration = 4})
        return
    end

    AntiLagActive = true
    AntiLagOldFps = (getfpscap and getfpscap()) or 60
    pcall(function() AntiLagSet(settings().Rendering, "QualityLevel", Enum.QualityLevel.Level01) end)
    pcall(function() if setfpscap then setfpscap(FPS_LIMIT) end end)

    AntiLagSet(Lighting, "GlobalShadows", false)
    AntiLagSet(Lighting, "FogEnd", 9e9)
    AntiLagSet(Lighting, "EnvironmentDiffuseScale", 0)
    AntiLagSet(Lighting, "EnvironmentSpecularScale", 0)

    local terrain = Workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        AntiLagSet(terrain, "WaterWaveSize", 0)
        AntiLagSet(terrain, "WaterWaveSpeed", 0)
        AntiLagSet(terrain, "WaterReflectance", 0)
        AntiLagSet(terrain, "WaterTransparency", 0)
    end

    env.TSB_AntiLag = DisableAntiLag

    local function watch(v) task.defer(AntiLagOptimize, v) end
    table.insert(AntiLagConnections, Workspace.DescendantAdded:Connect(watch))
    table.insert(AntiLagConnections, Lighting.DescendantAdded:Connect(watch))

    ding()
    pcall(function()
        StarterGui:SetCore("SendNotification", {Title = "Anti Lag", Text = "Enabled!", Duration = 4})
    end)
    Notify({Title = "Anti Lag", Content = CurrentLang == "VI" and "Đã bật Anti Lag (FPS 60)!" or "Enabled (FPS cap 60)!", Duration = 3})

    task.spawn(function()
        for _, root in ipairs({Lighting, Workspace}) do
            for i, v in ipairs(root:GetDescendants()) do
                if not AntiLagActive then return end
                AntiLagOptimize(v)
                if i % 500 == 0 then task.wait() end
            end
        end
    end)
end

local function SafeRunRemoteScript(scriptName, url)
    Notify({Title = scriptName, Content = CurrentLang == "VI" and "Đang tải script..." or "Loading script...", Duration = 2})
    local okFetch, src = pcall(function()
        return game:HttpGet(url)
    end)
    if not okFetch or not src or src == "" or string.find(src, "404: Not Found", 1, true) then
        Notify({Title = scriptName .. " Error", Content = CurrentLang == "VI" and "Link lỗi hoặc bị chặn." or "Link offline or blocked.", Duration = 3})
        return
    end
    local fn, loadErr = loadstring(src)
    if not fn then
        Notify({Title = scriptName .. " Syntax Error", Content = tostring(loadErr), Duration = 3})
        return
    end
    local okRun, runErr = pcall(fn)
    if not okRun then
        Notify({Title = scriptName .. " Runtime Error", Content = tostring(runErr), Duration = 3})
    end
end

AnotherScriptCard:CreateButton({
    NameKey = "Btn_AntiLag",
    Callback = function()
        ToggleOriginalAntiLag()
    end,
})

AnotherScriptCard:CreateButton({
    NameKey = "Btn_Moondiety",
    Callback = function()
        SafeRunRemoteScript("Moondiety Hub", "https://moondiety.com/loader")
    end,
})

AnotherScriptCard:CreateButton({
    NameKey = "Btn_FlyV4",
    Callback = function()
        SafeRunRemoteScript("Fly GUI V4", "https://raw.githubusercontent.com/linhmcfake/Script/refs/heads/main/FLYGUIV4")
    end,
})

AnotherScriptCard:CreateButton({
    NameKey = "Btn_FlyV3",
    Callback = function()
        SafeRunRemoteScript("Fly GUI V3", "https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.txt")
    end,
})

AnotherScriptCard:CreateButton({
    NameKey = "Btn_Hitbox",
    Callback = function()
        SafeRunRemoteScript("Hitbox Script", "https://pastefy.app/ItfO0tdg/raw")
    end,
})

AnotherScriptCard:CreateButton({
    NameKey = "Btn_Emotes",
    Callback = function()
        SafeRunRemoteScript("FE Emotes", "https://raw.githubusercontent.com/7yd7/Hub/refs/heads/Branch/GUIS/Emotes.lua")
    end,
})

local SetLangCard = SettingsTab:CreateCard("Card_LangSet", 1)
local SetAutoCard = SettingsTab:CreateCard("Card_AutoExecSet", 2)

local LangDropdown = nil
LangDropdown = SetLangCard:CreateDropdown({
    NameKey = "Drp_Language",
    Options = {"Tiếng Việt", "English"},
    CurrentOption = "Tiếng Việt",
    Callback = function(Option)
        if Option == "English" then
            ApplyLanguage("EN")
            Notify({Title = "Language", Content = "Switched menu to English!", Duration = 2})
        else
            ApplyLanguage("VI")
            Notify({Title = "Ngôn ngữ", Content = "Đã chuyển menu sang Tiếng Việt!", Duration = 2})
        end
    end,
})

SetLangCard:CreateButton({
    NameKey = "Btn_QuickLang",
    Callback = function()
        if CurrentLang == "VI" then
            LangDropdown:Set("English")
        else
            LangDropdown:Set("Tiếng Việt")
        end
    end,
})

local AutoOpenMenuToggle = SetAutoCard:CreateToggle({
    NameKey = "Tgl_AutoOpenMenu",
    CurrentValue = true,
    Callback = function(Value)
        AutoOpenMenuOnStart = Value
    end,
})

SetAutoCard:CreateParagraph({
    TitleKey = "Para_AutoExec_T",
    ContentKey = "Para_AutoExec_C",
})

local AutoExecUrlInput = SetAutoCard:CreateInput({
    NameKey = "Inp_RawURL",
    PlaceholderKey = "Inp_RawURL_P",
    Callback = function(Text)
        AutoExecuteScriptURL = Text
    end,
})

local AutoExecuteToggle = nil

local ConfigMgrCard = ConfigTab:CreateCard("Card_CfgSlots", 1)
local ConfigNoteCard = ConfigTab:CreateCard("Card_CfgNote", 2)

local selectedConfigSlot = "Config 1"

local function BuildSettingsPayload()
    return {
        CurrentLang = CurrentLang,
        AimbotEnabled = AimbotEnabled,
        SilentAimEnabled = SilentAimEnabled,
        QuickAimGuiEnabled = QuickAimGuiEnabled,
        AimTargetMode = AimTargetMode,
        SmoothAimEnabled = SmoothAimEnabled,
        SmoothnessValue = SmoothnessValue,
        ShowFOVCircle = ShowFOVCircle,
        FOVRadius = FOVRadius,
        WallCheckEnabled = WallCheckEnabled,
        TeamCheckEnabled = TeamCheckEnabled,
        LockTeam = LockTeam,
        LoopPlayerESPEnabled = LoopPlayerESPEnabled,
        ShopESPEnabled = ShopESPEnabled,
        GiftESPEnabled = GiftESPEnabled,
        TrashESPEnabled = TrashESPEnabled,
        ChestESPEnabled = ChestESPEnabled,
        ESPHPEnabled = ESPHPEnabled,
        ESPDistEnabled = ESPDistEnabled,
        ESPNameEnabled = ESPNameEnabled,
        HidePlayerEnabled = HidePlayerEnabled,
        MobileShiftLockGuiEnabled = MobileShiftLockGuiEnabled,
        ShiftLockButtonSize = ShiftLockButtonSize,
        ShiftLockPosLocked = ShiftLockPosLocked,
        AutoExecuteEnabled = AutoExecuteEnabled,
        AutoOpenMenuOnStart = AutoOpenMenuOnStart,
        AutoExecuteScriptURL = AutoExecuteScriptURL,
    }
end

local function SaveJsonFile(fileName, tbl)
    return pcall(function()
        if makefolder and isfolder and not isfolder("w_5_AimbotFolder") then
            makefolder("w_5_AimbotFolder")
        end
        if writefile then
            writefile("w_5_AimbotFolder/" .. fileName, HttpService:JSONEncode(tbl))
        end
    end)
end

local function ReadJsonFile(fileName)
    local ok, raw = pcall(function()
        if readfile and isfile and isfile("w_5_AimbotFolder/" .. fileName) then
            return readfile("w_5_AimbotFolder/" .. fileName)
        end
        return nil
    end)
    if ok and raw and raw ~= "" then
        local okDec, decoded = pcall(function()
            return HttpService:JSONDecode(raw)
        end)
        if okDec then
            return decoded
        end
    end
    return nil
end

local function ApplySettingsPayload(data, includeStates)
    if not data then return end
    if data.CurrentLang then
        if data.CurrentLang == "EN" then
            LangDropdown:Set("English")
        else
            LangDropdown:Set("Tiếng Việt")
        end
    end
    if data.AutoOpenMenuOnStart ~= nil then
        AutoOpenMenuOnStart = data.AutoOpenMenuOnStart
        AutoOpenMenuToggle:Set(data.AutoOpenMenuOnStart, true)
    end
    if data.AimTargetMode then AimTargetDropdown:Set(data.AimTargetMode) end
    if data.SmoothAimEnabled ~= nil then SmoothAimToggle:Set(data.SmoothAimEnabled, true) end
    if data.SmoothnessValue then SmoothSpeedSlider:Set(data.SmoothnessValue) end
    if data.ShowFOVCircle ~= nil then ShowFOVToggle:Set(data.ShowFOVCircle, true) end
    if data.FOVRadius then FOVSlider:Set(data.FOVRadius) end
    if data.WallCheckEnabled ~= nil then WallCheckToggle:Set(data.WallCheckEnabled, true) end
    if data.TeamCheckEnabled ~= nil then TeamCheckToggle:Set(data.TeamCheckEnabled, true) end
    if data.LockTeam ~= nil then LockTeamToggle:Set(data.LockTeam, true) end
    if data.LoopPlayerESPEnabled ~= nil then LoopPlayerESPToggle:Set(data.LoopPlayerESPEnabled, true) end
    if data.ShopESPEnabled ~= nil then ShopESPToggle:Set(data.ShopESPEnabled, true) end
    if data.GiftESPEnabled ~= nil then GiftESPToggle:Set(data.GiftESPEnabled, true) end
    if data.TrashESPEnabled ~= nil then TrashESPToggle:Set(data.TrashESPEnabled, true) end
    if data.ChestESPEnabled ~= nil then ChestESPToggle:Set(data.ChestESPEnabled, true) end
    if data.ESPHPEnabled ~= nil then ESPHPToggle:Set(data.ESPHPEnabled, true) end
    if data.ESPDistEnabled ~= nil then ESPDistToggle:Set(data.ESPDistEnabled, true) end
    if data.ESPNameEnabled ~= nil then ESPNameToggle:Set(data.ESPNameEnabled, true) end
    if data.HidePlayerEnabled ~= nil then HidePlayerToggle:Set(data.HidePlayerEnabled, true) end
    if data.MobileShiftLockGuiEnabled ~= nil then MobileShiftLockToggle:Set(data.MobileShiftLockGuiEnabled, true) end
    if data.ShiftLockButtonSize then ShiftLockSizeSlider:Set(data.ShiftLockButtonSize) end
    if data.ShiftLockPosLocked ~= nil then LockShiftLockPosToggle:Set(data.ShiftLockPosLocked, true) end
    if data.QuickAimGuiEnabled ~= nil then QuickAimBtnToggle:Set(data.QuickAimGuiEnabled, true) end
    if includeStates then
        if data.AimbotEnabled ~= nil then AimbotMainToggle:Set(data.AimbotEnabled, true) end
        if data.SilentAimEnabled ~= nil then SilentAimToggle:Set(data.SilentAimEnabled, true) end
    end
end

local function SyncAutoExecuteState()
    SaveJsonFile("AutoExecState.json", BuildSettingsPayload())
    pcall(function()
        if makefolder and isfolder and not isfolder("autoexec") then
            makefolder("autoexec")
        end
        if writefile and AutoExecuteEnabled and AutoExecuteScriptURL ~= "" then
            writefile("autoexec/w_5_AimbotHub.lua", 'loadstring(game:HttpGet("' .. AutoExecuteScriptURL .. '"))()')
        end
    end)
    if AutoExecuteEnabled and not AutoExecQueued then
        local qot = queue_on_teleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)
        if qot and AutoExecuteScriptURL ~= "" then
            AutoExecQueued = true
            pcall(function()
                qot('loadstring(game:HttpGet("' .. AutoExecuteScriptURL .. '"))()')
            end)
        end
    end
end

AutoExecUrlInput:GetPropertyChangedSignal("Text"):Connect(function()
    if AutoExecuteEnabled then
        SyncAutoExecuteState()
    end
end)

AutoExecuteToggle = SetAutoCard:CreateToggle({
    NameKey = "Tgl_AutoExecute",
    CurrentValue = false,
    Callback = function(Value)
        AutoExecuteEnabled = Value
        SyncAutoExecuteState()
        if Value then
            Notify({
                Title = "Auto Execute ON",
                Content = CurrentLang == "VI" and "Đã lưu & kích hoạt tự động bật cho lần vào sau!" or "Settings saved & queued for next join!",
                Duration = 3,
            })
        else
            Notify({
                Title = "Auto Execute OFF",
                Content = CurrentLang == "VI" and "Đã tắt tự động khôi phục." or "Auto restore disabled.",
                Duration = 2,
            })
        end
    end,
})

ConfigMgrCard:CreateDropdown({
    NameKey = "Drp_CfgSlot",
    Options = {"Config 1", "Config 2", "Config 3", "Config 4", "Config 5"},
    CurrentOption = "Config 1",
    Callback = function(Option)
        selectedConfigSlot = Option
    end,
})

ConfigMgrCard:CreateButton({
    NameKey = "Btn_SaveCfg",
    Callback = function()
        local ok = SaveJsonFile(selectedConfigSlot .. ".json", BuildSettingsPayload())
        if AutoExecuteEnabled then
            SyncAutoExecuteState()
        end
        if ok then
            Notify({Title = CurrentLang == "VI" and "Đã lưu" or "Saved", Content = selectedConfigSlot, Duration = 3})
        else
            Notify({Title = "Save Failed", Content = "Executor does not support file saving.", Duration = 3})
        end
    end,
})

ConfigMgrCard:CreateButton({
    NameKey = "Btn_LoadCfg",
    Callback = function()
        local data = ReadJsonFile(selectedConfigSlot .. ".json")
        if data then
            ApplySettingsPayload(data, true)
            Notify({Title = CurrentLang == "VI" and "Đã tải" or "Loaded", Content = selectedConfigSlot, Duration = 3})
        else
            Notify({Title = "Not Found", Content = selectedConfigSlot, Duration = 3})
        end
    end,
})

ConfigNoteCard:CreateParagraph({
    TitleKey = "Para_CfgTip_T",
    ContentKey = "Para_CfgTip_C",
})

local CreditsMainCard = CreditsTab:CreateCard("Card_Credits", 1)
local CreditsNoteCard = CreditsTab:CreateCard("Card_BuildInfo", 2)

CreditsMainCard:CreateParagraph({
    TitleKey = "Para_Dev_T",
    ContentKey = "Para_Dev_C",
})

CreditsNoteCard:CreateParagraph({
    TitleKey = "Para_Tet_T",
    ContentKey = "Para_Tet_C",
})

task.spawn(function()
    task.wait(0.2)
    local savedAuto = ReadJsonFile("AutoExecState.json")
    if savedAuto and savedAuto.AutoExecuteEnabled then
        AutoExecuteEnabled = true
        AutoExecuteScriptURL = savedAuto.AutoExecuteScriptURL or ""
        if AutoExecuteScriptURL ~= "" then
            AutoExecUrlInput.Text = AutoExecuteScriptURL
        end
        AutoExecuteToggle:Set(true, true)
        ApplySettingsPayload(savedAuto, true)
        MainWrapper.Visible = (savedAuto.AutoOpenMenuOnStart ~= false)
        Notify({
            Title = "Auto Executed",
            Content = CurrentLang == "VI" and "Đã tự động khôi phục cài đặt trước đó!" or "Restored your previous settings automatically!",
            Duration = 3,
        })
    else
        MainWrapper.Visible = AutoOpenMenuOnStart
    end
    if MainWrapper.Visible then
        PlayBellSound(1.25)
    end
end)

Players.LocalPlayer.OnTeleport:Connect(function()
    if AutoExecuteEnabled then
        SyncAutoExecuteState()
    end
end)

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
                        Notify({
                            Title = CurrentLang == "VI" and "Đã thêm đồng đội" or "Teammate Added",
                            Content = player.Name,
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

local elapsedTime = 0
RunService:BindToRenderStep("w_5_AimbotStep", Enum.RenderPriority.Camera.Value + 1, function(dt)
    Camera = Workspace.CurrentCamera
    elapsedTime = elapsedTime + dt

    if MainWrapper.Visible then
        for _, l in ipairs(LanternSwayObjects) do
            l.Frame.Rotation = math.sin((elapsedTime * 2.2) + l.Phase) * 5
        end
        for _, p in ipairs(Petals) do
            local obj = p.Obj
            local curPos = obj.Position
            local nextY = curPos.Y.Scale + (p.SpeedY * dt)
            local nextX = curPos.X.Scale + (p.Drift * dt)
            if nextY > 1.05 then
                nextY = -0.05
                nextX = math.random()
            end
            obj.Position = UDim2.new(nextX, 0, nextY, 0)
            obj.Rotation = (obj.Rotation + p.RotSpeed * dt) % 360
        end
    end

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

    if FOVDrawing then
        if ShowFOVCircle and anyAimActive then
            FOVDrawing.Visible = true
            FOVDrawing.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
        else
            FOVDrawing.Visible = false
        end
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
