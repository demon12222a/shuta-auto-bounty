getgenv().AB_Config = {
    AutoJoinTeam = "Pirates",
    Theme = "light",
    SkillKeys = {
        Fighting = { "Z", "X", "C" },
        Fruit    = { "Z", "X", "C", "V","F" },
        Gun      = { "Z", "X" },
        Sword    = { "Z", "X" },
    },
}

local Vars = {
    VERSION = "v1(beta)",
    _CFG = getgenv().AB_Config or {},

    DefaultConfig = {
        AutoJoinTeam = (getgenv().AB_Config or {}).AutoJoinTeam or "Pirates",
        LevelTolerance = 0.25,
        ComboOrder = { "Fighting", "Fruit", "Gun", "Sword" },
        SkillKeys = (getgenv().AB_Config or {}).SkillKeys or {
            Fighting = { "Z", "X", "C" },
            Fruit    = { "Z", "X", "C", "V", "F" },
            Gun      = { "Z", "X" },
            Sword    = { "Z", "X" },
        },
        Theme = (getgenv().AB_Config or {}).Theme or "dark",
        ChaseSpeed = 250,
        SkillInterval = 0.22,
        EquipWait = 0.30,
        SkillMaxRange = 300,
        AimPosUpdateRate = 0.03,

        TargetPriority = "Nearest",
        KillOnSightList = {},
        AntiAFK = true,
        AutoRejoin = true,
        DebugLog = false,
        SkillCooldowns = {
            Fighting = { 0.5, 1.2, 1.8 },
            Fruit    = { 1.0, 2.0, 3.0, 5.0, 6.0 },
            Gun      = { 1.5, 3.0 },
            Sword    = { 0.5, 1.5 },
        },
        AutoTPThreshold = 1000,
        AutoTPCooldown = 5,
        TargetHoldLimit = 120,
        HopCountdown = 5,
        RiseHeight = 10000,
        RiseSpeed = 250,
        HopTeleportWait = 2,
        UnderwaterYThreshold = -100,
        BuddhaFastRange = 50000,
        FruitM1Interval = 0.1,
        V3ActivationRange = 100,
        HopGraceSeconds = 5,
        WaterSurfaceMargin = 10,

        OrbitSpeedPercent = 50,
        CloseChaseRange = 300,
        CloseChaseMultiplier = 1.25
    },

    CONFIG = {},

    Themes = {
        dark = {
            MainBg = Color3.fromRGB(13, 16, 26),
            CardBg = Color3.fromRGB(21, 26, 40),
            HighlightCardBg = Color3.fromRGB(25, 34, 58),
            MainBgTransparency = 0.08,
            CardTransparency = 0.16,
            Stroke = Color3.fromRGB(82, 118, 255),
            SubtleStroke = Color3.fromRGB(46, 56, 86),
            Accent = Color3.fromRGB(86, 214, 255),
            AccentAlt = Color3.fromRGB(138, 108, 255),
            AccentSoft = Color3.fromRGB(30, 54, 84),
            TitleBarBg = Color3.fromRGB(17, 21, 34),
            TitleSep = Color3.fromRGB(44, 54, 82),
            TextPrimary = Color3.fromRGB(246, 248, 255),
            TextSecondary = Color3.fromRGB(142, 154, 188),
            TextValue = Color3.fromRGB(224, 232, 255),
            ButtonBg = Color3.fromRGB(30, 37, 56),
            ButtonHover = Color3.fromRGB(44, 54, 82),
            ButtonText = Color3.fromRGB(238, 243, 255),
            SkipBg = Color3.fromRGB(54, 92, 224),
            SkipHover = Color3.fromRGB(72, 116, 255),
            SkipText = Color3.fromRGB(250, 252, 255),
            DangerBg = Color3.fromRGB(72, 28, 44),
            DangerHover = Color3.fromRGB(102, 36, 58),
            DangerText = Color3.fromRGB(255, 196, 210),
            Divider = Color3.fromRGB(42, 50, 76),
            ToggleBtnBg = Color3.fromRGB(16, 20, 32),
            ToggleBtnStroke = Color3.fromRGB(86, 214, 255),
            ToggleBtnText = Color3.fromRGB(246, 248, 255),
        },
        light = {
            MainBg = Color3.fromRGB(242, 246, 255),
            CardBg = Color3.fromRGB(255, 255, 255),
            HighlightCardBg = Color3.fromRGB(235, 243, 255),
            MainBgTransparency = 0.06,
            CardTransparency = 0.12,
            Stroke = Color3.fromRGB(58, 124, 255),
            SubtleStroke = Color3.fromRGB(202, 214, 238),
            Accent = Color3.fromRGB(24, 128, 232),
            AccentAlt = Color3.fromRGB(106, 76, 235),
            AccentSoft = Color3.fromRGB(218, 236, 255),
            TitleBarBg = Color3.fromRGB(232, 238, 250),
            TitleSep = Color3.fromRGB(202, 214, 238),
            TextPrimary = Color3.fromRGB(18, 24, 38),
            TextSecondary = Color3.fromRGB(88, 102, 134),
            TextValue = Color3.fromRGB(30, 38, 60),
            ButtonBg = Color3.fromRGB(228, 235, 248),
            ButtonHover = Color3.fromRGB(212, 222, 242),
            ButtonText = Color3.fromRGB(20, 26, 42),
            SkipBg = Color3.fromRGB(36, 112, 242),
            SkipHover = Color3.fromRGB(24, 92, 215),
            SkipText = Color3.fromRGB(255, 255, 255),
            DangerBg = Color3.fromRGB(252, 224, 230),
            DangerHover = Color3.fromRGB(246, 202, 212),
            DangerText = Color3.fromRGB(168, 30, 56),
            Divider = Color3.fromRGB(208, 218, 240),
            ToggleBtnBg = Color3.fromRGB(255, 255, 255),
            ToggleBtnStroke = Color3.fromRGB(24, 128, 232),
            ToggleBtnText = Color3.fromRGB(18, 24, 38),
        }
    },
    currentTheme = nil,

    Players = game:GetService("Players"),
    ReplicatedStorage = game:GetService("ReplicatedStorage"),
    TweenService = game:GetService("TweenService"),
    RunService = game:GetService("RunService"),
    VirtualInputManager = game:GetService("VirtualInputManager"),
    TeleportService = game:GetService("TeleportService"),
    VirtualUser = game:GetService("VirtualUser"),
    LP = nil,
    unpack = unpack or table.unpack,

    State = {
        Loaded = true,
        StartupTime = tick(),

        TPChase = true,
        AutoM1 = true,
        CameraLock = true,
        AutoCombo = true,
        AutoHop = false,
        FruitM1 = true,
        Unbreakable = true,
        NoClip = false,
        WalkWater = true,
        Target = nil,
        TargetIndex = 1,
        TargetList = {},
        FarBlacklist = {},
        AllyBlacklist = {},
        SafeZoneSkip = {},
        TimeoutBlacklist = {},

        ChaseSpeed = 250,
        OrbitRadius = 46.875,
        OrbitHeight = 16,
        AttackRange = 187.5,
        BuddhaRange = 1000,
        MaxTargetDistance = 75000,
        MinFlyHeight = 40,

        RequireOutsideSafeZone = true,
        RequirePvpOn = true,
        RequireLevelRange = true,

        ComboIndex = 1,
        CurrentComboWeapon = nil,
        AimPos = nil,

        HopMinBounty = 30000000,
        HopScanDepth = 100,
        HopState = "off",
        HopStartTime = 0,

        LastAutoTeleport = 0,
        TrackedTarget = nil,
        TrackedSince = 0,

        DeathDodge = true,
        GunAimbot = true,
        LastHealth = 0,
    },

    Stats = { StartTime = os.time(), StartBounty = 0, LastBounty = 0, BountyEarned = 0, TotalKills = 0 },
    SkillNext = { Fighting = {}, Fruit = {}, Gun = {}, Sword = {} },
    noclipConn = nil,
    unbreakableConns = {},
    DeathDodgeConns = {},
    Alliances = {},
    InCombatCache = { Labels = {}, RiskLabels = {}, LastScan = 0, ScanInterval = 2.0 },
    AllyMsgCache = { LastScan = 0, ScanInterval = 1.5, Seen = {} },
    NameESPConnections = {},
    SafeZoneCache = {},
    SAFEZONE_CACHE_TTL = 0.3,
    hopLoopRunning = false,
    fpsCounter = 0,
    fpsValue = 0,

    FightingStyleNames = {
        ["Combat"]=true,["Dark Step"]=true,["Electric Claw"]=true,["Dragon Talon"]=true,
        ["Superhuman"]=true,["Death Step"]=true,["Sharkman Karate"]=true,
        ["Godhuman"]=true,["Sanguine Art"]=true,
    },

    tpRunning = false,
    antiSitRunning = false,
    lastAttack = 0,
    lastListRebuild = 0,
    heartbeatConn = nil,
    minimized = false,
    loaderFrame = nil,
    loaderBarFill = nil,
    loaderStatusLbl = nil,
    ui = nil,
    main = nil,
    mainGrad = nil,
    stroke = nil,
    titleBar = nil,
    titleCover = nil,
    titleSep = nil,
    accentBar = nil,
    accentBarGrad = nil,
    titleText = nil,
    subTitleText = nil,
    seaBadge = nil,
    playerInfo = nil,
    avatar = nil,
    textContainer = nil,
    displayNameLbl = nil,
    usernameLbl = nil,
    minBtn = nil,
    closeBtn = nil,
    body = nil,
    statsCard = nil,
    perfCard = nil,
    highlightCard = nil,
    highlightTitle = nil,
    highlightVal = nil,
    statusBadge = nil,
    lblStatus = nil,
    lblBounty = nil,
    lblPlayers = nil,
    lblJobId = nil,
    lblTarget = nil,
    lblEarned = nil,
    lblTime = nil,
    fpsDot = nil,
    fpsLabel = nil,
    pingDot = nil,
    pingLabel = nil,
    footer = nil,
    btnSkip = nil,
    btnUnload = nil,
    btnHop = nil,
    versionText = nil,
    authorBadge = nil,
    toggleBtn = nil,
    toggleStroke = nil,
}

for k, v in pairs(Vars.DefaultConfig) do Vars.CONFIG[k] = v end
Vars.currentTheme = Vars.Themes[Vars.CONFIG.Theme] or Vars.Themes.dark
Vars.LP = Vars.Players.LocalPlayer
Vars.State.ChaseSpeed = Vars.CONFIG.ChaseSpeed

local Funcs = {}

Funcs.getSeaName = function()
    local pid = game.PlaceId
    if pid == 2753915549 or pid == 85211729168715 then return "First Sea" end
    if pid == 4442272183 or pid == 79091703265657 then return "Second Sea" end
    if pid == 7449423635 or pid == 100117331123089 then return "Third Sea" end
    return "Unknown Sea"
end

Funcs.log = function(...)
    if Vars.CONFIG.DebugLog then print("[AB " .. Vars.VERSION .. "]", ...) end
end

Funcs.getChar = function() return Vars.LP.Character end
Funcs.getHRP = function() return Funcs.getChar() and Funcs.getChar():FindFirstChild("HumanoidRootPart") end
Funcs.getHum = function() return Funcs.getChar() and Funcs.getChar():FindFirstChildOfClass("Humanoid") end

Funcs.safeSetCFrame = function(hrp, cf)
    hrp.CFrame = cf
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero
end

Funcs.getRemotes = function()
    local remotes = Vars.ReplicatedStorage:FindFirstChild("Remotes")
    if not remotes then return nil, nil end
    return remotes:FindFirstChild("CommF_"), remotes:FindFirstChild("CommE")
end

Funcs.commaFormat = function(n)
    n = math.floor(tonumber(n) or 0)
    local s = tostring(n)
    local k
    repeat s, k = s:gsub("^(-?%d+)(%d%d%d)", "%1,%2") until k == 0
    return s
end

Funcs.shortNumber = function(n)
    n = tonumber(n) or 0
    if n >= 1e9 then return string.format("%.1fB", n/1e9) end
    if n >= 1e6 then return string.format("%.1fM", n/1e6) end
    if n >= 1e3 then return string.format("%.1fK", n/1e3) end
    return tostring(math.floor(n))
end

Funcs.formatTime = function(seconds)
    local h = math.floor(seconds / 3600)
    local m = math.floor((seconds % 3600) / 60)
    local s = seconds % 60
    if h > 0 then return string.format("%dH %dM %dS", h, m, s) end
    return string.format("%dM %dS", m, s)
end

Funcs.getBounty = function(plr)
    local ls = plr:FindFirstChild("leaderstats")
    if ls then
        local bh = ls:FindFirstChild("Bounty/Honor")
        if bh and bh:IsA("ValueBase") then return bh.Value end
    end
    local d = plr:FindFirstChild("Data")
    local b = d and d:FindFirstChild("Bounty")
    if b and b:IsA("ValueBase") then return b.Value end
    return 0
end

Funcs.getLevel = function(plr)
    local d = plr:FindFirstChild("Data")
    local l = d and d:FindFirstChild("Level")
    if l then return l.Value end
    return plr:GetAttribute("Level")
end

Funcs.getBeli = function(plr)
    local d = plr:FindFirstChild("Data")
    local b = d and d:FindFirstChild("Beli")
    if b then return b.Value end
    return 0
end

Funcs.dodgeDeath = function(duration)
    local hrp = Funcs.getHRP()
    local hum = Funcs.getHum()
    if not (hrp and hum and hum.Health > 0) then return end

    local originalCFrame = hrp.CFrame
    local now = tick()

    local conn
    conn = Vars.RunService.Heartbeat:Connect(function()
        if tick() - now > duration or hum.Health <= 0 then
            conn:Disconnect()
            if hum.Health > 0 then
                hrp.CFrame = originalCFrame
                hrp.AssemblyLinearVelocity = Vector3.zero
            end
            return
        end
        hrp.CFrame = CFrame.new(originalCFrame.Position.X, -199996.48, originalCFrame.Position.Z)
        hrp.AssemblyLinearVelocity = Vector3.zero
    end)
end

Funcs.setupDeathDodge = function(character)
    if not character then return end

    local childAddedConn = character.ChildAdded:Connect(function(child)
        if not Vars.State.DeathDodge then return end
        if child.Name == "TridentGrabZ" then
            task.spawn(function() Funcs.dodgeDeath(1.3) end)
        end
    end)
    table.insert(Vars.DeathDodgeConns, childAddedConn)

    local hum = character:FindFirstChildOfClass("Humanoid")
    if hum then
        local animPlayedConn = hum.AnimationPlayed:Connect(function(animTrack)
            if not Vars.State.DeathDodge then return end
            local anim = animTrack.Animation
            if anim and (animTrack.Name == "Saddi_Z_Attack" or (anim.AnimationId and anim.AnimationId:find("Saddi_Z"))) then
                task.spawn(function() Funcs.dodgeDeath(1.0) end)
            end
        end)
        table.insert(Vars.DeathDodgeConns, animPlayedConn)
    end
end

Funcs.applyNoClip = function(enabled)
    if Vars.noclipConn then Vars.noclipConn:Disconnect(); Vars.noclipConn = nil end
    Vars.State.NoClip = enabled
    if not enabled then
        local char = Funcs.getChar()
        if char then
            for _, d in ipairs(char:GetDescendants()) do
                if d:IsA("BasePart") then pcall(function() d.CanCollide = true end) end
            end
        end
        return
    end
    Vars.noclipConn = Vars.RunService.Stepped:Connect(function()
        local char = Funcs.getChar()
        if not char then return end
        for _, d in ipairs(char:GetDescendants()) do
            if d:IsA("BasePart") then pcall(function() d.CanCollide = false end) end
        end
    end)
end

Funcs.applyWalkWater = function(enabled)
    Vars.State.WalkWater = enabled
    local map = workspace:FindFirstChild("Map")
    local water = map and map:FindFirstChild("WaterBase-Plane")
    if not water then return end
    pcall(function()
        water.Size = enabled and Vector3.new(1000, 112, 1000) or Vector3.new(1000, 80, 1000)
    end)
end

Funcs.applyUnbreakable = function(plr)
    if not plr then return end
    pcall(function()
        if plr:GetAttribute("UnbreakableAll") ~= true then
            plr:SetAttribute("UnbreakableAll", true)
        end
    end)
end

Funcs.enableUnbreakable = function()
    for _, c in ipairs(Vars.unbreakableConns) do c:Disconnect() end
    Vars.unbreakableConns = {}
    if not Vars.State.Unbreakable then return end

    local function hook(char)
        if not char then return end
        Funcs.applyUnbreakable(char)
        table.insert(Vars.unbreakableConns, char:GetAttributeChangedSignal("UnbreakableAll"):Connect(function()
            if Vars.State.Unbreakable then Funcs.applyUnbreakable(char) end
        end))
    end

    if Vars.LP.Character then hook(Vars.LP.Character) end
    table.insert(Vars.unbreakableConns, Vars.LP.CharacterAdded:Connect(function(c)
        task.wait(0.3)
        if Vars.State.Unbreakable then hook(c) end
    end))
    table.insert(Vars.unbreakableConns, workspace.ChildAdded:Connect(function(ch)
        if ch.Name == Vars.LP.Name and Vars.State.Unbreakable then hook(ch) end
    end))

    local existing = workspace:FindFirstChild(Vars.LP.Name)
    if existing and Vars.State.Unbreakable then hook(existing) end
end

Funcs.isVisibleChain = function(obj)
    local o = obj
    while o and o ~= game do
        if o:IsA("GuiObject") and not o.Visible then return false end
        if o:IsA("LayerCollector") and not o.Enabled then return false end
        o = o.Parent
    end
    return true
end

Funcs.textMatchesInCombat = function(t)
    if type(t) ~= "string" or #t == 0 then return false end
    local low = t:lower()
    return low:find("in combat", 1, true) ~= nil
        or (low:find("combat", 1, true) ~= nil and #low < 40)
        or t:find("戦闘中", 1, true) ~= nil
        or t:find("交戦中", 1, true) ~= nil
end

Funcs.textMatchesBountyRisk = function(t)
    if type(t) ~= "string" or #t == 0 then return false end
    local low = t:lower()
    return low:find("at risk", 1, true) ~= nil
        or low:find("bounty at risk", 1, true) ~= nil
        or low:find("honor at risk", 1, true) ~= nil
        or (t:find("賞金", 1, true) ~= nil and (t:find("危険", 1, true) ~= nil or t:find("リスク", 1, true) ~= nil))
end

Funcs.scanInCombatLabels = function()
    local pg = Vars.LP:FindFirstChild("PlayerGui")
    if not pg then return end
    Vars.InCombatCache.Labels = {}
    Vars.InCombatCache.RiskLabels = {}
    for _, d in ipairs(pg:GetDescendants()) do
        if (d:IsA("TextLabel") or d:IsA("TextButton")) then
            local txt = d.Text
            if Funcs.textMatchesInCombat(txt) then
                table.insert(Vars.InCombatCache.Labels, d)
                if Funcs.textMatchesBountyRisk(txt) then table.insert(Vars.InCombatCache.RiskLabels, d) end
            end
        end
    end
    Vars.InCombatCache.LastScan = tick()
end

Funcs.isInCombat = function()
    local now = tick()
    for i = #Vars.InCombatCache.Labels, 1, -1 do
        if not Vars.InCombatCache.Labels[i] or not Vars.InCombatCache.Labels[i].Parent then table.remove(Vars.InCombatCache.Labels, i) end
    end
    if #Vars.InCombatCache.Labels == 0 or (now - Vars.InCombatCache.LastScan) > Vars.InCombatCache.ScanInterval then Funcs.scanInCombatLabels() end
    for _, lbl in ipairs(Vars.InCombatCache.Labels) do
        if Funcs.textMatchesInCombat(lbl.Text) and Funcs.isVisibleChain(lbl) then return true end
    end
    return false
end

Funcs.isBountyLossCombat = function()
    local now = tick()
    for i = #Vars.InCombatCache.RiskLabels, 1, -1 do
        if not Vars.InCombatCache.RiskLabels[i] or not Vars.InCombatCache.RiskLabels[i].Parent then table.remove(Vars.InCombatCache.RiskLabels, i) end
    end
    if (now - Vars.InCombatCache.LastScan) > Vars.InCombatCache.ScanInterval then Funcs.scanInCombatLabels() end
    for _, lbl in ipairs(Vars.InCombatCache.RiskLabels) do
        if Funcs.textMatchesBountyRisk(lbl.Text) and Funcs.isVisibleChain(lbl) then return true end
    end
    return false
end

Funcs.scanAllyMessages = function()
    local now = tick()
    if now - Vars.AllyMsgCache.LastScan < Vars.AllyMsgCache.ScanInterval then return end
    Vars.AllyMsgCache.LastScan = now
    for d in pairs(Vars.AllyMsgCache.Seen) do
        if not d or not d.Parent then Vars.AllyMsgCache.Seen[d] = nil end
    end
    local t = Vars.State.Target
    if not t then return end
    local pg = Vars.LP:FindFirstChild("PlayerGui")
    if not pg then return end
    for _, d in ipairs(pg:GetDescendants()) do
        if (d:IsA("TextLabel") or d:IsA("TextButton")) and Funcs.isVisibleChain(d) and not Vars.AllyMsgCache.Seen[d] then
            local txt = d.Text:lower()
            if txt:find("cannot attack players in a safe zone", 1, true) or txt:find("セーフゾーン内のプレイヤー", 1, true) then
                Vars.AllyMsgCache.Seen[d] = true
                Vars.State.SafeZoneSkip[t.UserId] = true
                Vars.State.Target = nil; Vars.State.TargetIndex = 1
                return
            end
            if txt:find("cannot attack players on the same team", 1, true)
                or txt:find("cannot attack allied players", 1, true)
                or txt:find("同じチームのプレイヤー", 1, true)
                or txt:find("味方のプレイヤー", 1, true) then
                Vars.AllyMsgCache.Seen[d] = true
                if Vars.LP.Team and t.Team and t.Team == Vars.LP.Team then
                    Vars.State.AllyBlacklist[t.UserId] = true
                end
                Vars.State.Target = nil; Vars.State.TargetIndex = 1
                return
            end
        end
    end
end

Funcs.removeNameESP = function(plr)
    if plr.Character and plr.Character:FindFirstChild("Head") then
        local esp = plr.Character.Head:FindFirstChild("ABNameESP")
        if esp then esp:Destroy() end
    end
    if Vars.NameESPConnections[plr] then
        for _, conn in ipairs(Vars.NameESPConnections[plr]) do pcall(function() conn:Disconnect() end) end
        Vars.NameESPConnections[plr] = nil
    end
end

Funcs.addNameESP = function(plr)
    if plr == Vars.LP then return end
    Funcs.removeNameESP(plr)
    local function setup(char)
        local head = char:WaitForChild("Head", 5)
        local hum = char:WaitForChild("Humanoid", 5)
        local hrp = char:WaitForChild("HumanoidRootPart", 5)
        if not (head and hum and hrp) then return end

        local existing = head:FindFirstChild("ABNameESP")
        if existing then existing:Destroy() end

        local billboard = Instance.new("BillboardGui")
        billboard.Name = "ABNameESP"
        billboard.Size = UDim2.new(0, 200, 0, 30)
        billboard.StudsOffset = Vector3.new(0, 3, 0)
        billboard.AlwaysOnTop = true
        billboard.Adornee = head
        billboard.Parent = head

        local avatarFrame = Instance.new("Frame")
        avatarFrame.Size = UDim2.new(0, 24, 0, 24)
        avatarFrame.Position = UDim2.new(0, 0, 0.5, -12)
        avatarFrame.BackgroundTransparency = 1
        avatarFrame.Parent = billboard

        local avatarImage = Instance.new("ImageLabel")
        avatarImage.Size = UDim2.new(1, 0, 1, 0)
        avatarImage.BackgroundTransparency = 1
        avatarImage.BorderSizePixel = 0
        avatarImage.Parent = avatarFrame
        Instance.new("UICorner", avatarImage).CornerRadius = UDim.new(1, 0)

        local lbl = Instance.new("TextLabel")
        lbl.AnchorPoint = Vector2.new(0, 0.5)
        lbl.Position = UDim2.new(0, 30, 0.5, 0)
        lbl.Size = UDim2.new(1, -30, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.TextColor3 = Color3.new(1, 1, 1)
        lbl.TextStrokeTransparency = 0.5
        lbl.Font = Enum.Font.GothamBold
        lbl.TextScaled = true
        lbl.RichText = true
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Parent = billboard

        task.spawn(function()
            local ok, url = pcall(function()
                return Vars.Players:GetUserThumbnailAsync(plr.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
            end)
            if ok and url and avatarImage and avatarImage.Parent then
                avatarImage.Image = url
            end
        end)

        local function update()
            if not (hrp and Vars.LP.Character and Vars.LP.Character:FindFirstChild("HumanoidRootPart")) then return end
            local myHrp = Vars.LP.Character.HumanoidRootPart
            local dist = (myHrp.Position - hrp.Position).Magnitude
            lbl.Text = string.format("<font color='rgb(255,255,255)'>%s</font> <font color='rgb(0,255,0)'>%.0fm</font>\n<font color='rgb(0,255,255)'>[%d/%d]</font>",
                plr.Name, dist, math.floor(hum.Health), math.max(1, math.floor(hum.MaxHealth)))
        end
        update()

        local conns = Vars.NameESPConnections[plr] or {}
        table.insert(conns, hum.HealthChanged:Connect(update))
        table.insert(conns, Vars.RunService.RenderStepped:Connect(update))
        Vars.NameESPConnections[plr] = conns
    end

    local conns = Vars.NameESPConnections[plr] or {}
    table.insert(conns, plr.CharacterAdded:Connect(setup))
    Vars.NameESPConnections[plr] = conns

    if plr.Character then setup(plr.Character) end
end

Funcs.isInSafeZone = function(plr)
    local now = tick()
    local cached = Vars.SafeZoneCache[plr.UserId]
    if cached and cached.expires > now then return cached.inSafe end

    local result = false
    local char = plr.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
    if hrp and worldOrigin then
        local safeZones = worldOrigin:FindFirstChild("SafeZones") or worldOrigin
        for _, child in ipairs(safeZones:GetChildren()) do
            local mesh = child:FindFirstChild("Mesh")
            if mesh and child:IsA("BasePart") then
                if (hrp.Position - child.Position).Magnitude <= child.Size.X * mesh.Scale.X / 2 then
                    result = true
                    break
                end
            end
        end
    end

    Vars.SafeZoneCache[plr.UserId] = { inSafe = result, expires = now + Vars.SAFEZONE_CACHE_TTL }
    return result
end

Funcs.isPvpOff = function(plr) return plr:GetAttribute("PvpDisabled") == true end

Funcs.isLevelEligible = function(plr)
    if plr == Vars.LP then return false end
    local myLevel = Funcs.getLevel(Vars.LP)
    if not myLevel or myLevel <= 0 then return true end
    local tLevel = Funcs.getLevel(plr)
    if not tLevel or tLevel <= 0 then return false end
    return tLevel >= myLevel * (1 - Vars.CONFIG.LevelTolerance) and tLevel <= myLevel * (1 + Vars.CONFIG.LevelTolerance)
end

Funcs.inKillOnSight = function(plr)
    for _, n in ipairs(Vars.CONFIG.KillOnSightList) do
        if n == plr.Name then return true end
    end
    return false
end

Funcs.isUnderwater = function(plr)
    local char = plr.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    return hrp.Position.Y < Vars.CONFIG.UnderwaterYThreshold
end

Funcs.isAttackable = function(plr)
    if plr == Vars.LP then return false end
    if Vars.Alliances[plr.UserId] then return false end
    if Vars.State.AllyBlacklist[plr.UserId] then return false end
    if Vars.State.TimeoutBlacklist[plr.UserId] then return false end
    if Funcs.isUnderwater(plr) then return false end
    if Vars.State.RequirePvpOn and Funcs.isPvpOff(plr) then return false end
    if Vars.State.RequireOutsideSafeZone and Funcs.isInSafeZone(plr) then
        if not Funcs.isInCombat() then return false end
        if Vars.State.SafeZoneSkip[plr.UserId] then return false end
    end
    if Vars.State.RequireLevelRange and not Funcs.isLevelEligible(plr) and not Funcs.inKillOnSight(plr) then return false end
    return true
end

Funcs.isEnemyWithinRange = function(range)
    local hrp = Funcs.getHRP()
    if not hrp then return false end
    for _, plr in ipairs(Vars.Players:GetPlayers()) do
        if plr ~= Vars.LP and Funcs.isAttackable(plr) then
            local tChar = plr.Character
            local tHRP = tChar and tChar:FindFirstChild("HumanoidRootPart")
            local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
            if tHRP and tHum and tHum.Health > 0 then
                if (tHRP.Position - hrp.Position).Magnitude <= range then
                    return true
                end
            end
        end
    end
    return false
end

Funcs.hookPlayer = function(plr)
    if plr == Vars.LP then return end
    local conns = {}
    local function hookChar(char)
        for _, c in ipairs(conns) do c:Disconnect() end
        conns = {}
        local hum = char:WaitForChild("Humanoid", 5)
        if not hum then return end
        table.insert(conns, hum.Died:Connect(function()
            local myHRP = Funcs.getHRP()
            local tHRP = char:FindFirstChild("HumanoidRootPart")
            if myHRP and tHRP and (myHRP.Position - tHRP.Position).Magnitude <= 2000 then
                Vars.Stats.TotalKills = Vars.Stats.TotalKills + 1
            end
        end))
    end
    plr.CharacterAdded:Connect(hookChar)
    if plr.Character then hookChar(plr.Character) end
end

Funcs.doHopOnce = function()
    local R = Vars.ReplicatedStorage
    local browser = R:FindFirstChild("__ServerBrowser")
    if not browser then return false end
    local found = false
    for page = 1, 100 do
        if found then break end
        if not Vars.State.Loaded or Vars.State.HopState ~= "hopping" then break end
        local ok, list = pcall(function() return browser:InvokeServer(page) end)
        if ok and type(list) == "table" then
            for serverId, data in pairs(list) do
                if type(data) == "table" and type(data.Bounty) == "number" and data.Bounty >= Vars.State.HopMinBounty then
                    local s = pcall(function() browser:InvokeServer("teleport", serverId) end)
                    if s then
                        found = true
                        break
                    end
                end
            end
        end
        task.wait(0.1)
    end
    return found
end

Funcs.startHopLoop = function()
    if Vars.hopLoopRunning then return end
    Vars.hopLoopRunning = true
    task.spawn(function()
        while Vars.State.Loaded and Vars.State.HopState == "hopping" do
            local ok = Funcs.doHopOnce()
            if ok then
                Vars.State.HopState = "off"
                Vars.State.StartupTime = tick()
                Vars.Stats.LastBounty = 0
                task.wait(3)
            else
                task.wait(1)
            end
        end
        Vars.hopLoopRunning = false
    end)
end

Funcs.getNearestAttackableHRPPos = function()
    local hrp = Funcs.getHRP()
    if not hrp then return nil end
    local best, bestDist = nil, math.huge
    for _, plr in ipairs(Vars.Players:GetPlayers()) do
        if Funcs.isAttackable(plr) then
            local tChar = plr.Character
            local tHRP = tChar and tChar:FindFirstChild("HumanoidRootPart")
            local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
            if tHRP and tHum and tHum.Health > 0 then
                local d = (tHRP.Position - hrp.Position).Magnitude
                if d < bestDist then bestDist = d; best = tHRP.Position end
            end
        end
    end
    return best
end

Funcs.getToolType = function(tool)
    local wt = tool:GetAttribute("WeaponType") or tool:GetAttribute("ItemType")
    if type(wt) == "string" then
        local lw = wt:lower()
        if lw:find("sword") then return "Sword" end
        if lw:find("gun") then return "Gun" end
        if lw:find("melee") or lw:find("fighting") then return "Fighting" end
        if lw:find("fruit") then return "Fruit" end
    end
    if tool:GetAttribute("SwordType") then return "Sword" end
    if tool:GetAttribute("GunType") then return "Gun" end
    if tool:GetAttribute("FruitType") then return "Fruit" end
    if Vars.FightingStyleNames[tool.Name] then return "Fighting" end
    if tool:FindFirstChild("SwordRemote") then return "Sword" end
    if tool:FindFirstChild("GunRemote") then return "Gun" end
    if tool:FindFirstChild("FruitRemote") then return "Fruit" end
    return nil
end

Funcs.findToolByType = function(wantedType)
    local char = Vars.LP.Character
    if char then
        for _, t in ipairs(char:GetChildren()) do
            if t:IsA("Tool") and Funcs.getToolType(t) == wantedType then return t, true end
        end
    end
    local bp = Vars.LP:FindFirstChild("Backpack")
    if not bp then return nil end
    for _, t in ipairs(bp:GetChildren()) do
        if t:IsA("Tool") and Funcs.getToolType(t) == wantedType then return t, false end
    end
    return nil
end

Funcs.equipTool = function(tool)
    local char = Funcs.getChar(); if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid"); if not hum then return false end
    return pcall(function() hum:EquipTool(tool) end)
end

Funcs.fireKey = function(keyName)
    local keyCode = Enum.KeyCode[keyName]
    if not keyCode then return end
    pcall(function()
        Vars.VirtualInputManager:SendKeyEvent(true, keyCode, false, game)
        task.wait(0.03)
        Vars.VirtualInputManager:SendKeyEvent(false, keyCode, false, game)
    end)
end

Funcs.snapFaceToTarget = function()
    local t = Vars.State.Target; if not t or not t.Character then return end
    local head = t.Character:FindFirstChild("Head")
    local hrp = Funcs.getHRP(); if not (head and hrp) then return end
    Funcs.safeSetCFrame(hrp, CFrame.lookAt(hrp.CFrame.Position, head.Position))
end

Funcs.moveMouseToTarget = function()
    local t = Vars.State.Target; if not t or not t.Character then return end
    local head = t.Character:FindFirstChild("Head"); if not head then return end
    local cam = workspace.CurrentCamera; if not cam then return end
    local pos, onScreen = cam:WorldToViewportPoint(head.Position)
    if not onScreen then return end
    pcall(function() Vars.VirtualInputManager:SendMouseMoveEvent(pos.X, pos.Y, game) end)
end

Funcs.chaseLoop = function(plr)
    local hum = Funcs.getHum()
    if hum then hum:ChangeState(Enum.HumanoidStateType.Physics) end
    do
        local hrp0 = Funcs.getHRP()
        if hrp0 and hrp0.Position.Y < 5 then
            Funcs.safeSetCFrame(hrp0, CFrame.new(hrp0.Position.X, Vars.State.MinFlyHeight + 20, hrp0.Position.Z))
        end
    end
    local orbitAngle, orbitActive, smoothedCenter = 0, false, nil
    local lastSetPos, rubberbandHits = nil, 0

    local maxOrbitSpeed = Vars.CONFIG.OrbitSpeedPercent / 10
    local effectiveOrbitSpeed = maxOrbitSpeed

    local orbitDir = (math.random() > 0.5) and 1 or -1
    local nextDirChange = tick() + math.random(2, 5)
    local waitActive, waitUntil = false, 0

    while Vars.State.TPChase and Vars.State.Target == plr and Vars.State.Loaded do
        local hrp = Funcs.getHRP()
        local tChar = plr.Character
        local tHRP = tChar and tChar:FindFirstChild("HumanoidRootPart")
        local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
        if not (hrp and tHRP and tHum) or tHum.Health <= 0 then break end
        local tPos = tHRP.Position
        local myPos = hrp.Position
        local dist = (tPos - myPos).Magnitude

        local currentChaseSpeed = Vars.State.ChaseSpeed
        if dist <= Vars.CONFIG.CloseChaseRange then
            currentChaseSpeed = Vars.State.ChaseSpeed * Vars.CONFIG.CloseChaseMultiplier
        end

        if not waitActive and dist > Vars.State.MaxTargetDistance then
            local nearbyEnemy = false
            for _, other in ipairs(Vars.Players:GetPlayers()) do
                if other ~= Vars.LP and other ~= plr then
                    local oHRP = other.Character and other.Character:FindFirstChild("HumanoidRootPart")
                    local oHum = other.Character and other.Character:FindFirstChildOfClass("Humanoid")
                    if oHRP and oHum and oHum.Health > 0 and (oHRP.Position - myPos).Magnitude <= 1500 then
                        nearbyEnemy = true; break
                    end
                end
            end
            if not nearbyEnemy then waitActive = true; waitUntil = tick() + 3; hrp.Anchored = true
            else Vars.State.Target = nil; break end
        end
        if waitActive then
            if dist <= Vars.State.MaxTargetDistance then
                waitActive = false; hrp.Anchored = false
                Funcs.safeSetCFrame(hrp, CFrame.new(hrp.Position.X, math.max(hrp.Position.Y, Vars.State.MinFlyHeight), hrp.Position.Z))
                orbitActive = false; smoothedCenter = nil
            elseif tick() >= waitUntil then
                waitActive = false; hrp.Anchored = false
                Vars.State.FarBlacklist[plr.UserId] = tick() + 10
                Vars.State.Target = nil; break
            else task.wait(0.05) end
        end
        if not waitActive then
            local targetCenter = tPos + Vector3.new(0, Vars.State.OrbitHeight, 0)
            if targetCenter.Y < Vars.State.MinFlyHeight then
                targetCenter = Vector3.new(targetCenter.X, Vars.State.MinFlyHeight, targetCenter.Z)
            end
            local horizDist = (Vector3.new(tPos.X, myPos.Y, tPos.Z) - myPos).Magnitude
            if not orbitActive and horizDist < Vars.State.OrbitRadius + 10 then
                orbitActive = true
                local rel = myPos - targetCenter
                orbitAngle = math.atan2(rel.Z, rel.X)
                smoothedCenter = targetCenter
            end
            if orbitActive then
                local dt = math.min(task.wait(), 0.05)
                if smoothedCenter and (smoothedCenter - targetCenter).Magnitude > 60 then smoothedCenter = targetCenter end
                if not smoothedCenter then smoothedCenter = targetCenter end
                smoothedCenter = smoothedCenter:Lerp(targetCenter, math.min(1, 15 * dt))
                if smoothedCenter.Y < Vars.State.MinFlyHeight then
                    smoothedCenter = Vector3.new(smoothedCenter.X, Vars.State.MinFlyHeight, smoothedCenter.Z)
                end
                if tick() >= nextDirChange then
                    orbitDir = orbitDir * -1
                    nextDirChange = tick() + math.random(2, 5)
                end
                orbitAngle = orbitAngle + effectiveOrbitSpeed * orbitDir * dt
                local offset = Vector3.new(math.cos(orbitAngle) * Vars.State.OrbitRadius, 0, math.sin(orbitAngle) * Vars.State.OrbitRadius)
                local newPos = smoothedCenter + offset
                if newPos.Y < Vars.State.MinFlyHeight then newPos = Vector3.new(newPos.X, Vars.State.MinFlyHeight, newPos.Z) end
                local moveDelta = (newPos - hrp.Position).Magnitude
                if moveDelta > 8 then newPos = hrp.Position + (newPos - hrp.Position).Unit * 8 end
                Funcs.safeSetCFrame(hrp, CFrame.lookAt(newPos, Vector3.new(tPos.X, newPos.Y, tPos.Z)))
                if lastSetPos then
                    local mismatch = (hrp.Position - lastSetPos).Magnitude
                    if mismatch > 8 then
                        rubberbandHits = rubberbandHits + 1
                        if rubberbandHits >= 3 then effectiveOrbitSpeed = math.max(3, effectiveOrbitSpeed * 0.7); rubberbandHits = 0 end
                    else
                        rubberbandHits = math.max(0, rubberbandHits - 1)
                        effectiveOrbitSpeed = math.min(maxOrbitSpeed, effectiveOrbitSpeed + 0.2)
                    end
                end
                lastSetPos = newPos
            else
                local distToCenter = (targetCenter - myPos).Magnitude
                if distToCenter < 5 then
                    orbitActive = true; smoothedCenter = targetCenter
                    local rel = myPos - targetCenter
                    orbitAngle = math.atan2(rel.Z, rel.X)
                else
                    local dt = math.min(task.wait(), 0.05)
                    local chunkMove = math.min(distToCenter, currentChaseSpeed * dt)
                    local direction = (targetCenter - myPos).Unit
                    local newPos = myPos + direction * chunkMove
                    if newPos.Y < Vars.State.MinFlyHeight then newPos = Vector3.new(newPos.X, Vars.State.MinFlyHeight, newPos.Z) end
                    Funcs.safeSetCFrame(hrp, CFrame.lookAt(newPos, Vector3.new(tPos.X, newPos.Y, tPos.Z)))
                end
            end
        end
    end
    local hrp = Funcs.getHRP()
    if hrp then hrp.Anchored = false end
    if hum then hum:ChangeState(Enum.HumanoidStateType.Running) end
end

Funcs.getEquippedTool = function()
    local char = Funcs.getChar(); if not char then return nil end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Tool") then return child end
    end
    for _, child in ipairs(char:GetDescendants()) do
        if child:IsA("Tool") then return child end
    end
    return nil
end

Funcs.getRange = function()
    local char = Funcs.getChar()
    if char and (char:FindFirstChild("Buddha") or (Funcs.getHRP() and Funcs.getHRP():FindFirstChild("Buddha"))) then
        return Vars.CONFIG.BuddhaFastRange
    end
    return Vars.State.AttackRange
end

Funcs.autoM1 = function()
    local char = Funcs.getChar(); local hrp = Funcs.getHRP()
    if not (char and hrp) then return end
    local tool = Funcs.getEquippedTool(); if not tool then return end
    local range = Funcs.getRange()
    local hitList = {}
    local firstHead = nil
    for _, plr in ipairs(Vars.Players:GetPlayers()) do
        if plr ~= Vars.LP and Funcs.isAttackable(plr) then
            local tChar = plr.Character
            local tHRP = tChar and tChar:FindFirstChild("HumanoidRootPart")
            local tHead = tChar and tChar:FindFirstChild("Head")
            local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
            if tChar and tHRP and tHead and tHum and tHum.Health > 0
                and not tChar:GetAttribute("IsBoat") then
                if (tHRP.Position - hrp.Position).Magnitude <= range then
                    table.insert(hitList, {tChar, tHead})
                    if not firstHead then firstHead = tHead end
                end
            end
        end
    end
    if not firstHead then return end
    if tool:FindFirstChild("LeftClickRemote") then
        local idx = 1
        for _, entry in ipairs(hitList) do
            local tHRP = entry[1]:FindFirstChild("HumanoidRootPart")
            if tHRP then
                local dir = (tHRP.Position - hrp.Position).Unit
                pcall(function() tool.LeftClickRemote:FireServer(dir, idx) end)
                idx = idx + 1
            end
        end
        return
    end
    local modules = Vars.ReplicatedStorage:FindFirstChild("Modules")
    local net = modules and modules:FindFirstChild("Net")
    if not net then return end
    local regAttack = net:FindFirstChild("RE/RegisterAttack")
    local regHit = net:FindFirstChild("RE/RegisterHit")
    if not (regAttack and regHit) then return end
    pcall(function()
        regAttack:FireServer(0.1)
        regHit:FireServer(firstHead, hitList)
    end)
end

Funcs.collectLeftClickRemotes = function()
    local remotes = {}
    local char = Funcs.getChar()
    if char then
        for _, d in ipairs(char:GetDescendants()) do
            if d:IsA("RemoteEvent") and d.Name == "LeftClickRemote" then remotes[d] = true end
        end
    end
    local bp = Vars.LP:FindFirstChild("Backpack")
    if bp then
        for _, d in ipairs(bp:GetDescendants()) do
            if d:IsA("RemoteEvent") and d.Name == "LeftClickRemote" then remotes[d] = true end
        end
    end
    return remotes
end

Funcs.getNearestEnemyHRP = function()
    local hrp = Funcs.getHRP()
    if not hrp then return nil end
    local best, bestDist = nil, math.huge
    for _, plr in ipairs(Vars.Players:GetPlayers()) do
        if plr ~= Vars.LP and Funcs.isAttackable(plr) then
            local tChar = plr.Character
            local tHRP = tChar and tChar:FindFirstChild("HumanoidRootPart")
            local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
            if tHRP and tHum and tHum.Health > 0 and not tChar:GetAttribute("IsBoat") then
                local d = (tHRP.Position - hrp.Position).Magnitude
                if d < bestDist then bestDist = d; best = tHRP end
            end
        end
    end
    return best
end

Funcs.fruitM1Tick = function()
    local char = Funcs.getChar()
    local hrp = Funcs.getHRP()
    if not (char and hrp) then return end
    local remotes = Funcs.collectLeftClickRemotes()
    local targetHRP = Funcs.getNearestEnemyHRP()
    local dir = targetHRP and (targetHRP.Position - hrp.Position).Unit or hrp.CFrame.LookVector
    for remote in pairs(remotes) do
        if not remote.Parent then
            remotes[remote] = nil
        else
            pcall(function() remote:FireServer(dir, 1) end)
        end
    end
end

Funcs.priorityScore = function(plr, myPos)
    local tChar = plr.Character
    local tHRP = tChar and tChar:FindFirstChild("HumanoidRootPart")
    local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
    if not (tHRP and tHum) then return math.huge end
    if Funcs.inKillOnSight(plr) then return -1e9 end
    local d = myPos and (tHRP.Position - myPos).Magnitude or math.huge
    local pr = Vars.CONFIG.TargetPriority
    if pr == "Weakest" then return tHum.Health end
    if pr == "HighestLevel" then return -(Funcs.getLevel(plr) or 0) end
    if pr == "HighestBounty" then return -(Funcs.getBounty(plr) or 0) end
    return d
end

Funcs.rebuildTargetList = function()
    local hrp = Funcs.getHRP()
    local list = {}
    if hrp then
        for uid, expiry in pairs(Vars.State.FarBlacklist) do
            if tick() >= expiry then Vars.State.FarBlacklist[uid] = nil end
        end
        for uid in pairs(Vars.State.SafeZoneSkip) do
            local p = Vars.Players:GetPlayerByUserId(uid)
            if not p or not Funcs.isInSafeZone(p) then Vars.State.SafeZoneSkip[uid] = nil end
        end
        local myPos = hrp.Position
        for _, plr in ipairs(Vars.Players:GetPlayers()) do
            if plr ~= Vars.LP and not Vars.State.FarBlacklist[plr.UserId] and Funcs.isAttackable(plr) then
                local tChar = plr.Character
                local tHRP = tChar and tChar:FindFirstChild("HumanoidRootPart")
                local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
                if tHRP and tHum and tHum.Health > 0 and not tChar:GetAttribute("IsBoat") then
                    local d = (tHRP.Position - myPos).Magnitude
                    if d <= Vars.State.MaxTargetDistance or Funcs.inKillOnSight(plr) then
                        table.insert(list, { Player = plr, Distance = d, Score = Funcs.priorityScore(plr, myPos) })
                    end
                end
            end
        end
        table.sort(list, function(a, b) return a.Score < b.Score end)
    end
    Vars.State.TargetList = list
    if #list == 0 or Vars.State.HopState ~= "off" then
        Vars.State.TargetIndex = 1
        Vars.State.Target = nil
    else
        if Vars.State.TargetIndex > #list then Vars.State.TargetIndex = 1 end
        Vars.State.Target = list[Vars.State.TargetIndex].Player
    end
end

Funcs.anchorCharacter = function()
    local hrp = Funcs.getHRP(); local hum = Funcs.getHum()
    if not hrp then return false end
    if hum then
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Physics) end)
        hum.PlatformStand = true
    end
    hrp.Anchored = true
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero
    return true
end

Funcs.unanchorCharacter = function()
    local hrp = Funcs.getHRP(); local hum = Funcs.getHum()
    if hrp then
        hrp.Anchored = false
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
    end
    if hum then
        hum.PlatformStand = false
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
    end
end

Funcs.bindButtonHover = function(btn, normalColor, hoverColor)
    btn.MouseEnter:Connect(function()
        Vars.TweenService:Create(btn, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = hoverColor
        }):Play()
    end)
    btn.MouseLeave:Connect(function()
        Vars.TweenService:Create(btn, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = normalColor
        }):Play()
    end)
end

Funcs.makeRow = function(index, label, valueInit, parent)
    local y = (index - 1) * 27 + 8
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0, 118, 0, 22)
    lbl.Position = UDim2.new(0, 14, 0, y)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = Vars.currentTheme.TextSecondary
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = parent

    local val = Instance.new("TextLabel")
    val.Size = UDim2.new(1, -142, 0, 22)
    val.Position = UDim2.new(0, 132, 0, y)
    val.BackgroundTransparency = 1
    val.Text = valueInit
    val.TextColor3 = Vars.currentTheme.TextPrimary
    val.Font = Enum.Font.GothamBold
    val.TextSize = 13
    val.TextXAlignment = Enum.TextXAlignment.Left
    val.TextTruncate = Enum.TextTruncate.AtEnd
    val.Parent = parent
    return val
end

Funcs.getStatusText = function()
    if Vars.State.HopState == "waiting" then return "Waiting (InCombat)" end
    if Vars.State.HopState == "hopping" then return "Hopping" end
    if Vars.State.Target then
        if Vars.State.TPChase then return "Chasing" end
        return "Target set"
    end
    return "Idle"
end

Funcs.playLoadingMotion = function()
    if not Vars.loaderFrame then return end
    Vars.loaderFrame.Visible = true
    Vars.loaderFrame.Position = UDim2.new(0.5, 0, 0.5, 16)
    Vars.loaderFrame.BackgroundTransparency = 0.08
    Vars.TweenService:Create(Vars.loaderFrame, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, 0, 0.5, 0)
    }):Play()

    local steps = {
        { pct = 0.15, text = "wait the script config", waitTime = 0.5 },
        { pct = 0.35, text = "Initializing state...", waitTime = 0.8 },
        { pct = 0.72, text = "Hooking combat & target modules...", waitTime = 1 },
        { pct = 1.00, text = "Ready — launching Auto Bounty", waitTime = 1.5 },
    }

    for _, step in ipairs(steps) do
        if Vars.loaderStatusLbl then Vars.loaderStatusLbl.Text = step.text end
        if Vars.loaderBarFill then
            Vars.TweenService:Create(Vars.loaderBarFill, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(step.pct, 0, 1, 0)
            }):Play()
        end
        task.wait(step.waitTime)
    end

    local fadeOut = Vars.TweenService:Create(Vars.loaderFrame, TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
        Position = UDim2.new(0.5, 0, 0.5, -14),
        BackgroundTransparency = 1
    })
    fadeOut:Play()
    fadeOut.Completed:Wait()
    Vars.loaderFrame:Destroy()
    Vars.loaderFrame = nil

    if Vars.main then
        Vars.main.Size = UDim2.new(0, 540, 0, 404)
        Vars.main.Position = UDim2.new(0.5, 0, 0.5, 12)
        Vars.main.Visible = true
        Vars.TweenService:Create(Vars.main, TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }):Play()
    end
end

Funcs.doUnload = function()
    Vars.State.TPChase = false; Vars.State.AutoM1 = false; Vars.State.AutoCombo = false
    Vars.State.CameraLock = false; Vars.State.AutoHop = false; Vars.State.FruitM1 = false
    Vars.State.Unbreakable = false; Vars.State.AimPos = nil
    Vars.State.DeathDodge = false; Vars.State.GunAimbot = false
    Vars.State.HopState = "off"
    if Vars.State.NoClip then Funcs.applyNoClip(false) end
    if Vars.State.WalkWater then Funcs.applyWalkWater(false) end
    for _, c in ipairs(Vars.unbreakableConns) do c:Disconnect() end
    Vars.unbreakableConns = {}
    for _, c in ipairs(Vars.DeathDodgeConns) do pcall(function() c:Disconnect() end) end
    Vars.DeathDodgeConns = {}

    for _, p in ipairs(Vars.Players:GetPlayers()) do Funcs.removeNameESP(p) end

    Vars.State.Loaded = false
    local hrp = Funcs.getHRP(); if hrp then hrp.Anchored = false end
    if Vars.heartbeatConn then Vars.heartbeatConn:Disconnect() end
    pcall(function() Vars.RunService:UnbindFromRenderStep("ABAimLock") end)
    if Vars.ui then Vars.ui:Destroy() end
    getgenv().AB_Lock = false
end

if getgenv().AB_Lock then
    local pg = Vars.LP:FindFirstChild("PlayerGui")
    if pg and pg:FindFirstChild("ABUI") then
        warn("[AB " .. Vars.VERSION .. "] Already running.")
        return
    end
    getgenv().AB_Lock = false
end
getgenv().AB_Lock = true

do
    local pg = Vars.LP:FindFirstChild("PlayerGui")
    if pg then
        for _, v in ipairs(pg:GetChildren()) do
            if v.Name:match("^AB") then pcall(function() v:Destroy() end) end
        end
    end
end

task.spawn(function()
    local allianceUtil = Vars.LP:WaitForChild("AllianceUtil", 5)
    if not allianceUtil then return end

    local function hookRemote(remote, cb)
        if not remote then return end
        if remote:IsA("RemoteEvent") then
            remote.OnClientEvent:Connect(cb)
        else
            remote.Event:Connect(cb)
        end
    end

    local root = allianceUtil:FindFirstChild("Alliances")
    if root then
        for _, child in ipairs(root:GetChildren()) do
            Vars.Alliances[tonumber(child.Name)] = true
        end
    end

    hookRemote(allianceUtil:FindFirstChild("OnAllianceStart"), function(p1, p2)
        if p1 == Vars.LP then Vars.Alliances[p2.UserId] = true end
        if p2 == Vars.LP then Vars.Alliances[p1.UserId] = true end
    end)

    hookRemote(allianceUtil:FindFirstChild("OnAllianceEnd"), function(p1, p2)
        if p1 == Vars.LP then Vars.Alliances[p2.UserId] = nil end
        if p2 == Vars.LP then Vars.Alliances[p1.UserId] = nil end
    end)
end)

Vars.LP.CharacterAdded:Connect(function(char)
    task.wait(1)
    if Vars.State.DeathDodge then Funcs.setupDeathDodge(char) end
end)

if Vars.LP.Character then
    task.spawn(function()
        task.wait(1)
        if Vars.State.DeathDodge then Funcs.setupDeathDodge(Vars.LP.Character) end
    end)
end

task.spawn(function()
    Vars.LP.Idled:Connect(function()
        pcall(function()
            Vars.VirtualUser:CaptureController()
            Vars.VirtualUser:ClickButton2(Vector2.new())
        end)
    end)
    while Vars.State.Loaded and Vars.CONFIG.AntiAFK do
        task.wait(60)
        pcall(function()
            Vars.VirtualUser:CaptureController()
            Vars.VirtualUser:ClickButton2(Vector2.new())
        end)
        pcall(function()
            Vars.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
            task.wait(0.05)
            Vars.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
        end)
    end
end)

Vars.Players.PlayerRemoving:Connect(function(p)
    if p == Vars.LP and Vars.CONFIG.AutoRejoin and Vars.State.Loaded then
        pcall(function() Vars.TeleportService:Teleport(game.PlaceId, Vars.LP, game.JobId) end)
    end
end)

for _, p in ipairs(Vars.Players:GetPlayers()) do Funcs.addNameESP(p) end
Vars.Players.PlayerAdded:Connect(function(p) Funcs.addNameESP(p) end)
Vars.Players.PlayerRemoving:Connect(function(p) Funcs.removeNameESP(p) end)

for _, p in ipairs(Vars.Players:GetPlayers()) do Funcs.hookPlayer(p) end
Vars.Players.PlayerAdded:Connect(Funcs.hookPlayer)

task.spawn(function()
    task.wait(1)
    Vars.Stats.StartBounty = Funcs.getBounty(Vars.LP)
    Vars.Stats.LastBounty = Vars.Stats.StartBounty

    while Vars.State.Loaded do
        task.wait(1)
        local myBounty = Funcs.getBounty(Vars.LP) or 0
        if Vars.Stats.LastBounty == 0 then Vars.Stats.LastBounty = myBounty end

        if tick() - Vars.State.StartupTime < Vars.CONFIG.HopGraceSeconds then
            Vars.Stats.LastBounty = myBounty
            continue
        end

        if myBounty < Vars.Stats.LastBounty then
            local lost = Vars.Stats.LastBounty - myBounty
            Vars.Stats.BountyEarned = math.max(0, Vars.Stats.BountyEarned - lost)
            Vars.Stats.LastBounty = myBounty
            if Vars.State.HopState ~= "hopping" then
                Vars.State.HopState = "hopping"
                Funcs.startHopLoop()
            end
        elseif myBounty > Vars.Stats.LastBounty then
            Vars.Stats.BountyEarned = Vars.Stats.BountyEarned + (myBounty - Vars.Stats.LastBounty)
            Vars.Stats.LastBounty = myBounty
        end
    end
end)

task.spawn(function()
    task.wait(2)
    for _ = 1, 5 do
        if not Vars.State.Loaded then return end
        local done = false
        local mapPart = workspace:FindFirstChild("Map")
        if mapPart then
            for _, name in ipairs({"CircleIsland", "GhostShipInterior"}) do
                local v2 = mapPart:FindFirstChild(name)
                if v2 then
                    for _, d in ipairs(v2:GetDescendants()) do
                        if d.Name == "LavaParts" then d:Destroy(); done = true end
                    end
                end
            end
        end
        if done then return end
        task.wait(2)
    end
end)

task.spawn(function()
    if not Vars.CONFIG.AutoJoinTeam then return end
    task.wait(2)
    for _ = 1, 15 do
        if not Vars.State.Loaded or Vars.LP.Team then return end
        local commF = Funcs.getRemotes()
        if commF then
            pcall(function() commF:InvokeServer("SetTeam", Vars.CONFIG.AutoJoinTeam) end)
            task.wait(0.3)
            if Vars.LP.Team then return end
        end
        task.wait(2)
    end
end)

Vars.RunService.RenderStepped:Connect(function() Vars.fpsCounter = Vars.fpsCounter + 1 end)
task.spawn(function()
    while Vars.State.Loaded do
        task.wait(1)
        Vars.fpsValue = Vars.fpsCounter; Vars.fpsCounter = 0
    end
end)

task.spawn(function()
    task.wait(1)
    Funcs.applyWalkWater(true)
    while Vars.State.Loaded do
        task.wait(5)
        if Vars.State.WalkWater then
            local map = workspace:FindFirstChild("Map")
            local water = map and map:FindFirstChild("WaterBase-Plane")
            if water and water.Size.Y < 100 then
                pcall(function() water.Size = Vector3.new(1000, 112, 1000) end)
            end
        end
    end
end)

task.spawn(function()
    while Vars.State.Loaded do
        local char = Funcs.getChar()
        if char then
            local commF, commE = Funcs.getRemotes()
            if commE then pcall(function() commE:FireServer("Ken", true) end) end
            if commF then
                pcall(function()
                    if not char:HasTag("Buso") then commF:InvokeServer("BuyHaki", "Buso")
                    elseif not char:FindFirstChild("HasBuso") then commF:InvokeServer("Buso") end
                end)
            end

            if commE and Funcs.isEnemyWithinRange(Vars.CONFIG.V3ActivationRange) then
                pcall(function() commE:FireServer("ActivateAbility") end)
            end

            pcall(function()
                local bp = Vars.LP:FindFirstChild("Backpack")
                local aw = bp and bp:FindFirstChild("Awakening")
                local en = char:FindFirstChild("RaceEnergy")
                local tr = char:FindFirstChild("RaceTransformed")
                if aw and en and tr and en.Value >= 1 and not tr.Value then aw.RemoteFunction:InvokeServer({true}) end
            end)
        end
        task.wait(0.5)
    end
end)

task.spawn(function()
    while Vars.State.Loaded do
        task.wait(Vars.CONFIG.AimPosUpdateRate)
        local active = Vars.State.CameraLock or Vars.State.AutoCombo or Vars.State.AutoM1 or Vars.State.GunAimbot
        if not active then Vars.State.AimPos = nil; continue end
        local t = Vars.State.Target
        local tChar = t and t.Character
        local tHead = tChar and tChar:FindFirstChild("Head")
        local tHRP  = tChar and tChar:FindFirstChild("HumanoidRootPart")
        if tHead then Vars.State.AimPos = tHead.Position
        elseif tHRP then Vars.State.AimPos = tHRP.Position
        else Vars.State.AimPos = Funcs.getNearestAttackableHRPPos() end
    end
end)

pcall(function()
    local oldNamecall
    oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
        local aimpos = Vars.State.AimPos
        local method = getnamecallmethod()
        local args = { ... }

        if Vars.State.GunAimbot and aimpos and method == "FireServer" then
            if tostring(self):find("ShootGunEvent") then
                local t = Vars.State.Target
                if t and t.Character then
                    local upperTorso = t.Character:FindFirstChild("UpperTorso") or t.Character:FindFirstChild("HumanoidRootPart")
                    if upperTorso then
                        args[1] = aimpos
                        args[2] = { upperTorso }
                        return oldNamecall(self, Vars.unpack(args))
                    end
                end
            end
        end

        if not aimpos then return oldNamecall(self, ...) end

        if method == "InvokeServer" then
            local a1 = args[1]
            if (a1 == "X" or a1 == "C") and typeof(args[2]) == "Vector3" then
                args[2] = aimpos
                return oldNamecall(self, Vars.unpack(args))
            end
            return oldNamecall(self, ...)
        end
        if method == "FireServer" then
            if typeof(args[1]) == "Vector3" then args[1] = aimpos
            elseif typeof(args[2]) == "Vector3" then args[2] = aimpos
            elseif typeof(args[2]) == "CFrame" then args[2] = CFrame.new(aimpos) end
            return oldNamecall(self, Vars.unpack(args))
        end
        return oldNamecall(self, ...)
    end))
end)

Vars.RunService:BindToRenderStep("ABAimLock", Enum.RenderPriority.Camera.Value + 1, function()
    if not Vars.State.CameraLock then return end
    local t = Vars.State.Target
    if not t or not t.Character then return end
    local head = t.Character:FindFirstChild("Head")
    if not head then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    cam.CFrame = CFrame.lookAt(cam.CFrame.Position, head.Position)
end)

task.spawn(function()
    while Vars.State.Loaded do
        task.wait(0.08)
        local t = Vars.State.Target
        if not t or not t.Character then continue end
        local tHum = t.Character:FindFirstChildOfClass("Humanoid")
        local tHRP = t.Character:FindFirstChild("HumanoidRootPart")
        local hrp = Funcs.getHRP()
        if not (tHum and tHum.Health > 0 and tHRP and hrp) then continue end
        if not Funcs.isAttackable(t) then continue end
        if (tHRP.Position - hrp.Position).Magnitude > Vars.CONFIG.SkillMaxRange then continue end
        local order = Vars.CONFIG.ComboOrder
        local n = #order
        if n == 0 then continue end
        local weaponType = order[Vars.State.ComboIndex]
        local tool, alreadyEquipped = Funcs.findToolByType(weaponType)
        if not tool then Vars.State.ComboIndex = (Vars.State.ComboIndex % n) + 1; continue end
        Vars.State.ComboIndex = (Vars.State.ComboIndex % n) + 1
        Vars.State.CurrentComboWeapon = weaponType
        if weaponType == "Fighting" and (tHRP.Position - hrp.Position).Magnitude > 80 then continue end
        if not alreadyEquipped then
            if not Funcs.equipTool(tool) then continue end
            task.wait(Vars.CONFIG.EquipWait)
        end
        local t2 = Vars.State.Target
        if not t2 or not t2.Character then continue end

        local keysToUse = Vars.CONFIG.SkillKeys[weaponType] or { "Z", "X", "C", "V", "F" }
        local cds = Vars.CONFIG.SkillCooldowns[weaponType] or {}
        for idx, key in ipairs(keysToUse) do
            local cdKey = Vars.SkillNext[weaponType]
            local cd = cds[idx] or 0.5
            local now = tick()
            if cdKey and (cdKey[key] or 0) > now then continue end
            Funcs.snapFaceToTarget(); Funcs.moveMouseToTarget(); Funcs.fireKey(key)
            if cdKey then cdKey[key] = tick() + cd end
            task.wait(Vars.CONFIG.SkillInterval)
        end
    end
end)

task.spawn(function()
    while Vars.State.Loaded do
        task.wait(Vars.CONFIG.FruitM1Interval)
        if not Vars.State.FruitM1 then continue end
        if Vars.State.HopState ~= "off" then continue end
        pcall(Funcs.fruitM1Tick)
    end
end)

Funcs.applyNoClip(true)
Funcs.enableUnbreakable()

task.spawn(function()
    while Vars.State.Loaded do
        task.wait(0.2)
        if not Vars.antiSitRunning and Vars.State.HopState == "off" then
            local char = Funcs.getChar()
            local hum = Funcs.getHum()
            if char and hum and hum.Sit and hum.Health > 0 then
                if Vars.State.Target or Funcs.isBountyLossCombat() or Funcs.isInCombat() then
                    Vars.antiSitRunning = true
                    local savedTP, savedM1, savedCombo, savedFruit = Vars.State.TPChase, Vars.State.AutoM1, Vars.State.AutoCombo, Vars.State.FruitM1
                    Vars.State.TPChase, Vars.State.AutoM1, Vars.State.AutoCombo, Vars.State.FruitM1 = false, false, false, false

                    hum.Jump = true
                    pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
                    task.wait(0.2)
                    hum.Sit = false
                    task.wait(0.5)

                    Vars.State.TPChase, Vars.State.AutoM1, Vars.State.AutoCombo, Vars.State.FruitM1 = savedTP, savedM1, savedCombo, savedFruit
                    Vars.antiSitRunning = false
                end
            end
        end
    end
end)

task.spawn(function()
    while Vars.State.Loaded do
        task.wait(0.2)
        if tick() - Vars.State.StartupTime < Vars.CONFIG.HopGraceSeconds then continue end

        if Vars.State.HopState == "off" and not Vars.State.Target then
            Vars.State.HopState = "waiting"
            Vars.State.HopStartTime = tick()
        end

        if Vars.State.HopState == "waiting" then
            local hrp = Funcs.getHRP()
            local hum = Funcs.getHum()
            if hrp and hum then
                local map = workspace:FindFirstChild("Map")
                local water = map and map:FindFirstChild("WaterBase-Plane")
                local targetY
                if water then
                    targetY = water.Position.Y + (water.Size.Y / 2) + Vars.CONFIG.WaterSurfaceMargin
                else
                    targetY = hrp.Position.Y
                end

                if not hrp.Anchored then
                    pcall(function()
                        hum:ChangeState(Enum.HumanoidStateType.Physics)
                        hum.PlatformStand = true
                    end)
                    hrp.Anchored = true
                end
                hrp.CFrame = CFrame.new(hrp.Position.X, targetY, hrp.Position.Z)
                hrp.AssemblyLinearVelocity = Vector3.zero

                if not Funcs.isInCombat() and not Funcs.isBountyLossCombat() then
                    Vars.State.HopState = "hopping"
                    hrp.Anchored = false
                    pcall(function()
                        hum.PlatformStand = false
                        hum:ChangeState(Enum.HumanoidStateType.Running)
                    end)
                    Funcs.startHopLoop()
                end
            end
        elseif Vars.State.HopState == "hopping" then
            Vars.State.Target = nil
            Vars.State.AimPos = nil
            local hrp = Funcs.getHRP()
            if hrp and hrp.Anchored then
                hrp.Anchored = false
                local hum = Funcs.getHum()
                if hum then
                    hum.PlatformStand = false
                    pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
                end
            end
        end
    end
end)

task.spawn(function()
    while Vars.State.Loaded do
        task.wait(0.1)
        local char = Funcs.getChar()
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local hrp = char and char:FindFirstChild("HumanoidRootPart")

        if hum and hrp and hum.Health > 0 then
            if Vars.State.LastHealth == 0 then
                Vars.State.LastHealth = hum.Health
            elseif hum.Health < Vars.State.LastHealth then
                local closest = nil
                local minD = 200
                for _, plr in ipairs(Vars.Players:GetPlayers()) do
                    if plr ~= Vars.LP and not Funcs.isPvpOff(plr) then
                        local tChar = plr.Character
                        local tHRP = tChar and tChar:FindFirstChild("HumanoidRootPart")
                        local tHum = tChar and tChar:FindFirstChildOfClass("Humanoid")
                        if tHRP and tHum and tHum.Health > 0 then
                            local d = (tHRP.Position - hrp.Position).Magnitude
                            if d <= minD then
                                minD = d
                                closest = plr
                            end
                        end
                    end
                end

                if closest then
                    Vars.State.TimeoutBlacklist[closest.UserId] = nil
                    Vars.State.FarBlacklist[closest.UserId] = nil
                    Vars.State.AllyBlacklist[closest.UserId] = nil
                    Vars.State.SafeZoneSkip[closest.UserId] = nil

                    Vars.State.Target = closest
                    Vars.State.TrackedTarget = closest
                    Vars.State.TrackedSince = tick()

                    Vars.State.HopState = "off"
                end
            end
            Vars.State.LastHealth = hum.Health
        elseif hum and hum.Health <= 0 then
            Vars.State.LastHealth = 0
        end
    end
end)

Vars.heartbeatConn = Vars.RunService.Heartbeat:Connect(function()
    pcall(Funcs.scanAllyMessages)
    if tick() - Vars.lastListRebuild > 1 then
        Vars.lastListRebuild = tick()
        local prevTarget = Vars.State.Target
        Funcs.rebuildTargetList()
        if Vars.State.Target then
            if Vars.State.TrackedTarget ~= Vars.State.Target then
                Vars.State.TrackedTarget = Vars.State.Target
                Vars.State.TrackedSince = tick()
            elseif tick() - Vars.State.TrackedSince > Vars.CONFIG.TargetHoldLimit then
                Vars.State.TimeoutBlacklist[Vars.State.Target.UserId] = true
                Vars.State.Target = nil; Vars.State.TargetIndex = 1; Vars.State.TrackedTarget = nil
            end
        else
            Vars.State.TrackedTarget = nil
        end
        if prevTarget and Vars.State.Target and Vars.CONFIG.TargetPriority == "Nearest" then
            for i, entry in ipairs(Vars.State.TargetList) do
                if entry.Player == prevTarget then
                    Vars.State.TargetIndex = i; Vars.State.Target = prevTarget; break
                end
            end
        end
    end
    if Vars.State.TPChase and not Vars.tpRunning and Vars.State.HopState == "off" then
        local t = Vars.State.Target
        local tHum = t and t.Character and t.Character:FindFirstChildOfClass("Humanoid")
        if t and tHum and tHum.Health > 0 then
            Vars.tpRunning = true
            task.spawn(function() Funcs.chaseLoop(t); Vars.tpRunning = false end)
        end
    end
    if Vars.State.AutoM1 and Vars.State.HopState == "off" then
        local now = tick()
        if now - Vars.lastAttack >= 0.1 then
            pcall(Funcs.autoM1); Vars.lastAttack = now
        end
    end
end)

Vars.ui = Instance.new("ScreenGui")
Vars.ui.Name = "ABUI"
Vars.ui.ResetOnSpawn = false
Vars.ui.Parent = Vars.LP:WaitForChild("PlayerGui")

Vars.loaderFrame = Instance.new("Frame")
Vars.loaderFrame.Size = UDim2.new(0, 320, 0, 128)
Vars.loaderFrame.AnchorPoint = Vector2.new(0.5, 0.5)
Vars.loaderFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
Vars.loaderFrame.BackgroundColor3 = Vars.currentTheme.MainBg
Vars.loaderFrame.BackgroundTransparency = 0.08
Vars.loaderFrame.BorderSizePixel = 0
Vars.loaderFrame.Visible = false
Vars.loaderFrame.ClipsDescendants = true
Vars.loaderFrame.Parent = Vars.ui
Instance.new("UICorner", Vars.loaderFrame).CornerRadius = UDim.new(0, 14)
local loaderStroke = Instance.new("UIStroke", Vars.loaderFrame)
loaderStroke.Color = Vars.currentTheme.Stroke
loaderStroke.Thickness = 1.3

local loaderTopBar = Instance.new("Frame")
loaderTopBar.Size = UDim2.new(1, 0, 0, 3)
loaderTopBar.Position = UDim2.new(0, 0, 0, 0)
loaderTopBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
loaderTopBar.BorderSizePixel = 0
loaderTopBar.Parent = Vars.loaderFrame
local loaderTopGrad = Instance.new("UIGradient", loaderTopBar)
loaderTopGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Vars.currentTheme.Accent),
    ColorSequenceKeypoint.new(1, Vars.currentTheme.AccentAlt)
})

local loaderTitle = Instance.new("TextLabel")
loaderTitle.Size = UDim2.new(1, -32, 0, 22)
loaderTitle.Position = UDim2.new(0, 16, 0, 16)
loaderTitle.BackgroundTransparency = 1
loaderTitle.Text = "AUTO BOUNTY"
loaderTitle.TextColor3 = Vars.currentTheme.TextPrimary
loaderTitle.Font = Enum.Font.GothamBlack
loaderTitle.TextSize = 15
loaderTitle.TextXAlignment = Enum.TextXAlignment.Left
loaderTitle.Parent = Vars.loaderFrame

local loaderAuthor = Instance.new("TextLabel")
loaderAuthor.Size = UDim2.new(0, 100, 0, 22)
loaderAuthor.Position = UDim2.new(1, -116, 0, 16)
loaderAuthor.BackgroundTransparency = 1
loaderAuthor.Text = "by azuru"
loaderAuthor.TextColor3 = Vars.currentTheme.Accent
loaderAuthor.Font = Enum.Font.GothamBold
loaderAuthor.TextSize = 11
loaderAuthor.TextXAlignment = Enum.TextXAlignment.Right
loaderAuthor.Parent = Vars.loaderFrame

Vars.loaderStatusLbl = Instance.new("TextLabel")
Vars.loaderStatusLbl.Size = UDim2.new(1, -32, 0, 18)
Vars.loaderStatusLbl.Position = UDim2.new(0, 16, 0, 46)
Vars.loaderStatusLbl.BackgroundTransparency = 1
Vars.loaderStatusLbl.Text = "Preparing..."
Vars.loaderStatusLbl.TextColor3 = Vars.currentTheme.TextSecondary
Vars.loaderStatusLbl.Font = Enum.Font.GothamMedium
Vars.loaderStatusLbl.TextSize = 11
Vars.loaderStatusLbl.TextXAlignment = Enum.TextXAlignment.Left
Vars.loaderStatusLbl.TextTruncate = Enum.TextTruncate.AtEnd
Vars.loaderStatusLbl.Parent = Vars.loaderFrame

local loaderTrack = Instance.new("Frame")
loaderTrack.Size = UDim2.new(1, -32, 0, 8)
loaderTrack.Position = UDim2.new(0, 16, 0, 74)
loaderTrack.BackgroundColor3 = Vars.currentTheme.CardBg
loaderTrack.BorderSizePixel = 0
loaderTrack.Parent = Vars.loaderFrame
Instance.new("UICorner", loaderTrack).CornerRadius = UDim.new(1, 0)
local trackStroke = Instance.new("UIStroke", loaderTrack)
trackStroke.Color = Vars.currentTheme.SubtleStroke
trackStroke.Thickness = 1

Vars.loaderBarFill = Instance.new("Frame")
Vars.loaderBarFill.Size = UDim2.new(0, 0, 1, 0)
Vars.loaderBarFill.Position = UDim2.new(0, 0, 0, 0)
Vars.loaderBarFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Vars.loaderBarFill.BorderSizePixel = 0
Vars.loaderBarFill.Parent = loaderTrack
Instance.new("UICorner", Vars.loaderBarFill).CornerRadius = UDim.new(1, 0)
local barGrad = Instance.new("UIGradient", Vars.loaderBarFill)
barGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Vars.currentTheme.Accent),
    ColorSequenceKeypoint.new(1, Vars.currentTheme.AccentAlt)
})

local loaderVerLbl = Instance.new("TextLabel")
loaderVerLbl.Size = UDim2.new(1, -32, 0, 16)
loaderVerLbl.Position = UDim2.new(0, 16, 0, 96)
loaderVerLbl.BackgroundTransparency = 1
loaderVerLbl.Text = Vars.VERSION
loaderVerLbl.TextColor3 = Vars.currentTheme.TextSecondary
loaderVerLbl.Font = Enum.Font.GothamMedium
loaderVerLbl.TextSize = 10
loaderVerLbl.TextXAlignment = Enum.TextXAlignment.Right
loaderVerLbl.Parent = Vars.loaderFrame

Vars.main = Instance.new("Frame")
Vars.main.Size = UDim2.new(0, 540, 0, 404)
Vars.main.AnchorPoint = Vector2.new(0.5, 0.5)
Vars.main.Position = UDim2.new(0.5, 0, 0.5, 0)
Vars.main.BackgroundColor3 = Vars.currentTheme.MainBg
Vars.main.BackgroundTransparency = Vars.currentTheme.MainBgTransparency
Vars.main.BorderSizePixel = 0
Vars.main.Active = true
Vars.main.Draggable = true
Vars.main.Visible = false
Vars.main.ClipsDescendants = true
Vars.main.Parent = Vars.ui
Instance.new("UICorner", Vars.main).CornerRadius = UDim.new(0, 16)

Vars.mainGrad = Instance.new("UIGradient", Vars.main)
Vars.mainGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(228, 234, 252)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(205, 214, 244))
})
Vars.mainGrad.Rotation = 125

Vars.stroke = Instance.new("UIStroke", Vars.main)
Vars.stroke.Color = Vars.currentTheme.Stroke
Vars.stroke.Thickness = 1.4

Vars.accentBar = Instance.new("Frame")
Vars.accentBar.Size = UDim2.new(1, 0, 0, 4)
Vars.accentBar.Position = UDim2.new(0, 0, 0, 0)
Vars.accentBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Vars.accentBar.BorderSizePixel = 0
Vars.accentBar.ZIndex = 3
Vars.accentBar.Parent = Vars.main

Vars.accentBarGrad = Instance.new("UIGradient", Vars.accentBar)
Vars.accentBarGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Vars.currentTheme.Accent),
    ColorSequenceKeypoint.new(0.5, Vars.currentTheme.AccentAlt),
    ColorSequenceKeypoint.new(1, Vars.currentTheme.Accent)
})

Vars.titleBar = Instance.new("Frame")
Vars.titleBar.Size = UDim2.new(1, 0, 0, 52)
Vars.titleBar.Position = UDim2.new(0, 0, 0, 4)
Vars.titleBar.BackgroundColor3 = Vars.currentTheme.TitleBarBg
Vars.titleBar.BackgroundTransparency = 0.2
Vars.titleBar.BorderSizePixel = 0
Vars.titleBar.Parent = Vars.main

Vars.titleCover = Instance.new("Frame")
Vars.titleCover.Size = UDim2.new(1, 0, 0, 12)
Vars.titleCover.Position = UDim2.new(0, 0, 1, -12)
Vars.titleCover.BackgroundColor3 = Vars.currentTheme.TitleBarBg
Vars.titleCover.BackgroundTransparency = 0.2
Vars.titleCover.BorderSizePixel = 0
Vars.titleCover.Parent = Vars.titleBar

Vars.titleSep = Instance.new("Frame")
Vars.titleSep.Size = UDim2.new(1, -32, 0, 1)
Vars.titleSep.Position = UDim2.new(0, 16, 1, -1)
Vars.titleSep.BackgroundColor3 = Vars.currentTheme.TitleSep
Vars.titleSep.BorderSizePixel = 0
Vars.titleSep.Parent = Vars.titleBar

Vars.titleText = Instance.new("TextLabel")
Vars.titleText.Size = UDim2.new(0, 142, 0, 22)
Vars.titleText.Position = UDim2.new(0, 18, 0, 8)
Vars.titleText.BackgroundTransparency = 1
Vars.titleText.Text = "AUTO BOUNTY"
Vars.titleText.TextColor3 = Vars.currentTheme.TextPrimary
Vars.titleText.Font = Enum.Font.GothamBlack
Vars.titleText.TextSize = 16
Vars.titleText.TextXAlignment = Enum.TextXAlignment.Left
Vars.titleText.Parent = Vars.titleBar

Vars.subTitleText = Instance.new("TextLabel")
Vars.subTitleText.Size = UDim2.new(0, 142, 0, 14)
Vars.subTitleText.Position = UDim2.new(0, 18, 0, 30)
Vars.subTitleText.BackgroundTransparency = 1
Vars.subTitleText.Text = "by azuru"
Vars.subTitleText.TextColor3 = Vars.currentTheme.Accent
Vars.subTitleText.Font = Enum.Font.GothamBold
Vars.subTitleText.TextSize = 11
Vars.subTitleText.TextXAlignment = Enum.TextXAlignment.Left
Vars.subTitleText.Parent = Vars.titleBar

Vars.seaBadge = Instance.new("TextLabel")
Vars.seaBadge.Size = UDim2.new(0, 96, 0, 24)
Vars.seaBadge.Position = UDim2.new(0, 162, 0.5, -12)
Vars.seaBadge.BackgroundColor3 = Vars.currentTheme.AccentSoft
Vars.seaBadge.Text = Funcs.getSeaName()
Vars.seaBadge.TextColor3 = Vars.currentTheme.Accent
Vars.seaBadge.Font = Enum.Font.GothamBold
Vars.seaBadge.TextSize = 11
Vars.seaBadge.Parent = Vars.titleBar
Instance.new("UICorner", Vars.seaBadge).CornerRadius = UDim.new(1, 0)
local seaStroke = Instance.new("UIStroke", Vars.seaBadge)
seaStroke.Color = Vars.currentTheme.Accent
seaStroke.Transparency = 0.55
seaStroke.Thickness = 1

Vars.playerInfo = Instance.new("Frame")
Vars.playerInfo.Size = UDim2.new(0, 182, 1, -10)
Vars.playerInfo.Position = UDim2.new(1, -264, 0, 5)
Vars.playerInfo.BackgroundTransparency = 1
Vars.playerInfo.Parent = Vars.titleBar

Vars.avatar = Instance.new("ImageLabel")
Vars.avatar.Size = UDim2.new(0, 32, 0, 32)
Vars.avatar.Position = UDim2.new(1, -32, 0.5, -16)
Vars.avatar.BackgroundColor3 = Vars.currentTheme.AccentSoft
Vars.avatar.BackgroundTransparency = 0.2
Vars.avatar.BorderSizePixel = 0
Vars.avatar.Parent = Vars.playerInfo
Instance.new("UICorner", Vars.avatar).CornerRadius = UDim.new(1, 0)
local avatarStroke = Instance.new("UIStroke", Vars.avatar)
avatarStroke.Color = Vars.currentTheme.Accent
avatarStroke.Thickness = 1.4

Vars.textContainer = Instance.new("Frame")
Vars.textContainer.Size = UDim2.new(1, -40, 1, 0)
Vars.textContainer.Position = UDim2.new(0, 0, 0, 0)
Vars.textContainer.BackgroundTransparency = 1
Vars.textContainer.Parent = Vars.playerInfo

Vars.displayNameLbl = Instance.new("TextLabel")
Vars.displayNameLbl.Size = UDim2.new(1, 0, 0.52, 0)
Vars.displayNameLbl.Position = UDim2.new(0, 0, 0, 0)
Vars.displayNameLbl.BackgroundTransparency = 1
Vars.displayNameLbl.Text = Vars.LP.DisplayName
Vars.displayNameLbl.TextColor3 = Vars.currentTheme.TextPrimary
Vars.displayNameLbl.Font = Enum.Font.GothamBold
Vars.displayNameLbl.TextSize = 12
Vars.displayNameLbl.TextXAlignment = Enum.TextXAlignment.Right
Vars.displayNameLbl.TextTruncate = Enum.TextTruncate.AtEnd
Vars.displayNameLbl.Parent = Vars.textContainer

Vars.usernameLbl = Instance.new("TextLabel")
Vars.usernameLbl.Size = UDim2.new(1, 0, 0.48, 0)
Vars.usernameLbl.Position = UDim2.new(0, 0, 0.52, 0)
Vars.usernameLbl.BackgroundTransparency = 1
Vars.usernameLbl.Text = "@" .. Vars.LP.Name
Vars.usernameLbl.TextColor3 = Vars.currentTheme.TextSecondary
Vars.usernameLbl.Font = Enum.Font.Gotham
Vars.usernameLbl.TextSize = 10
Vars.usernameLbl.TextXAlignment = Enum.TextXAlignment.Right
Vars.usernameLbl.TextTruncate = Enum.TextTruncate.AtEnd
Vars.usernameLbl.Parent = Vars.textContainer

task.spawn(function()
    local ok, img = pcall(function()
        return Vars.Players:GetUserThumbnailAsync(Vars.LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
    end)
    if ok and img then Vars.avatar.Image = img end
end)

Vars.minBtn = Instance.new("TextButton")
Vars.minBtn.Size = UDim2.new(0, 30, 0, 30)
Vars.minBtn.Position = UDim2.new(1, -70, 0.5, -15)
Vars.minBtn.BackgroundColor3 = Vars.currentTheme.ButtonBg
Vars.minBtn.Text = "—"
Vars.minBtn.TextColor3 = Vars.currentTheme.ButtonText
Vars.minBtn.Font = Enum.Font.GothamBold
Vars.minBtn.TextSize = 13
Vars.minBtn.Parent = Vars.titleBar
Instance.new("UICorner", Vars.minBtn).CornerRadius = UDim.new(0, 9)
Funcs.bindButtonHover(Vars.minBtn, Vars.currentTheme.ButtonBg, Vars.currentTheme.ButtonHover)

Vars.closeBtn = Instance.new("TextButton")
Vars.closeBtn.Size = UDim2.new(0, 30, 0, 30)
Vars.closeBtn.Position = UDim2.new(1, -35, 0.5, -15)
Vars.closeBtn.BackgroundColor3 = Vars.currentTheme.DangerBg
Vars.closeBtn.Text = "×"
Vars.closeBtn.TextColor3 = Vars.currentTheme.DangerText
Vars.closeBtn.Font = Enum.Font.GothamBold
Vars.closeBtn.TextSize = 15
Vars.closeBtn.Parent = Vars.titleBar
Instance.new("UICorner", Vars.closeBtn).CornerRadius = UDim.new(0, 9)
Funcs.bindButtonHover(Vars.closeBtn, Vars.currentTheme.DangerBg, Vars.currentTheme.DangerHover)

Vars.body = Instance.new("Frame")
Vars.body.Size = UDim2.new(1, -36, 0, 212)
Vars.body.Position = UDim2.new(0, 18, 0, 66)
Vars.body.BackgroundTransparency = 1
Vars.body.Parent = Vars.main

Vars.statsCard = Instance.new("Frame")
Vars.statsCard.Size = UDim2.new(1, -158, 1, 0)
Vars.statsCard.Position = UDim2.new(0, 0, 0, 0)
Vars.statsCard.BackgroundColor3 = Vars.currentTheme.CardBg
Vars.statsCard.BackgroundTransparency = Vars.currentTheme.CardTransparency
Vars.statsCard.BorderSizePixel = 0
Vars.statsCard.Parent = Vars.body
Instance.new("UICorner", Vars.statsCard).CornerRadius = UDim.new(0, 12)
local statsStroke = Instance.new("UIStroke", Vars.statsCard)
statsStroke.Color = Vars.currentTheme.SubtleStroke
statsStroke.Thickness = 1

Vars.lblStatus = Funcs.makeRow(1, "Status", "Idle", Vars.statsCard)
Vars.lblBounty = Funcs.makeRow(2, "Bounty", "0", Vars.statsCard)
Vars.lblPlayers = Funcs.makeRow(3, "Players", "0", Vars.statsCard)
Vars.lblJobId = Funcs.makeRow(4, "JobId", "-", Vars.statsCard)
Vars.lblTarget = Funcs.makeRow(5, "Target", "nil", Vars.statsCard)
Vars.lblEarned = Funcs.makeRow(6, "Earned", "0", Vars.statsCard)
Vars.lblTime = Funcs.makeRow(7, "Elapsed", "0M 0S", Vars.statsCard)

Vars.perfCard = Instance.new("Frame")
Vars.perfCard.Size = UDim2.new(0, 148, 0, 134)
Vars.perfCard.Position = UDim2.new(1, -148, 0, 0)
Vars.perfCard.BackgroundColor3 = Vars.currentTheme.CardBg
Vars.perfCard.BackgroundTransparency = Vars.currentTheme.CardTransparency
Vars.perfCard.BorderSizePixel = 0
Vars.perfCard.Parent = Vars.body
Instance.new("UICorner", Vars.perfCard).CornerRadius = UDim.new(0, 12)
local perfStroke = Instance.new("UIStroke", Vars.perfCard)
perfStroke.Color = Vars.currentTheme.SubtleStroke
perfStroke.Thickness = 1

local perfTitle = Instance.new("TextLabel")
perfTitle.Size = UDim2.new(1, -20, 0, 20)
perfTitle.Position = UDim2.new(0, 12, 0, 8)
perfTitle.BackgroundTransparency = 1
perfTitle.Text = "TELEMETRY"
perfTitle.TextColor3 = Vars.currentTheme.TextSecondary
perfTitle.Font = Enum.Font.GothamBold
perfTitle.TextSize = 10
perfTitle.TextXAlignment = Enum.TextXAlignment.Left
perfTitle.Parent = Vars.perfCard

Vars.fpsDot = Instance.new("TextLabel")
Vars.fpsDot.Size = UDim2.new(0, 16, 0, 22)
Vars.fpsDot.Position = UDim2.new(0, 12, 0, 32)
Vars.fpsDot.BackgroundTransparency = 1
Vars.fpsDot.Text = "●"
Vars.fpsDot.Font = Enum.Font.GothamBold
Vars.fpsDot.TextSize = 14
Vars.fpsDot.TextColor3 = Color3.fromRGB(50, 255, 110)
Vars.fpsDot.TextXAlignment = Enum.TextXAlignment.Left
Vars.fpsDot.Parent = Vars.perfCard

Vars.fpsLabel = Instance.new("TextLabel")
Vars.fpsLabel.Size = UDim2.new(1, -30, 0, 22)
Vars.fpsLabel.Position = UDim2.new(0, 28, 0, 32)
Vars.fpsLabel.BackgroundTransparency = 1
Vars.fpsLabel.Text = "FPS: 00"
Vars.fpsLabel.Font = Enum.Font.GothamBold
Vars.fpsLabel.TextSize = 12
Vars.fpsLabel.TextColor3 = Vars.currentTheme.TextValue
Vars.fpsLabel.TextXAlignment = Enum.TextXAlignment.Left
Vars.fpsLabel.Parent = Vars.perfCard

Vars.pingDot = Instance.new("TextLabel")
Vars.pingDot.Size = UDim2.new(0, 16, 0, 22)
Vars.pingDot.Position = UDim2.new(0, 12, 0, 58)
Vars.pingDot.BackgroundTransparency = 1
Vars.pingDot.Text = "●"
Vars.pingDot.Font = Enum.Font.GothamBold
Vars.pingDot.TextSize = 14
Vars.pingDot.TextColor3 = Color3.fromRGB(50, 255, 110)
Vars.pingDot.TextXAlignment = Enum.TextXAlignment.Left
Vars.pingDot.Parent = Vars.perfCard

Vars.pingLabel = Instance.new("TextLabel")
Vars.pingLabel.Size = UDim2.new(1, -30, 0, 22)
Vars.pingLabel.Position = UDim2.new(0, 28, 0, 58)
Vars.pingLabel.BackgroundTransparency = 1
Vars.pingLabel.Text = "Ping: 00ms"
Vars.pingLabel.Font = Enum.Font.GothamBold
Vars.pingLabel.TextSize = 12
Vars.pingLabel.TextColor3 = Vars.currentTheme.TextValue
Vars.pingLabel.TextXAlignment = Enum.TextXAlignment.Left
Vars.pingLabel.Parent = Vars.perfCard

Vars.statusBadge = Instance.new("TextLabel")
Vars.statusBadge.Size = UDim2.new(1, -20, 0, 28)
Vars.statusBadge.Position = UDim2.new(0, 10, 1, -36)
Vars.statusBadge.BackgroundColor3 = Vars.currentTheme.AccentSoft
Vars.statusBadge.Text = "IDLE"
Vars.statusBadge.TextColor3 = Vars.currentTheme.Accent
Vars.statusBadge.Font = Enum.Font.GothamBlack
Vars.statusBadge.TextSize = 11
Vars.statusBadge.Parent = Vars.perfCard
Instance.new("UICorner", Vars.statusBadge).CornerRadius = UDim.new(0, 8)

Vars.highlightCard = Instance.new("Frame")
Vars.highlightCard.Size = UDim2.new(0, 148, 0, 68)
Vars.highlightCard.Position = UDim2.new(1, -148, 1, -68)
Vars.highlightCard.BackgroundColor3 = Vars.currentTheme.HighlightCardBg
Vars.highlightCard.BackgroundTransparency = Vars.currentTheme.CardTransparency
Vars.highlightCard.BorderSizePixel = 0
Vars.highlightCard.Parent = Vars.body
Instance.new("UICorner", Vars.highlightCard).CornerRadius = UDim.new(0, 12)
local hlStroke = Instance.new("UIStroke", Vars.highlightCard)
hlStroke.Color = Vars.currentTheme.Accent
hlStroke.Transparency = 0.45
hlStroke.Thickness = 1

Vars.highlightTitle = Instance.new("TextLabel")
Vars.highlightTitle.Size = UDim2.new(1, -20, 0, 18)
Vars.highlightTitle.Position = UDim2.new(0, 12, 0, 8)
Vars.highlightTitle.BackgroundTransparency = 1
Vars.highlightTitle.Text = "BOUNTY GAIN"
Vars.highlightTitle.TextColor3 = Vars.currentTheme.Accent
Vars.highlightTitle.Font = Enum.Font.GothamBold
Vars.highlightTitle.TextSize = 10
Vars.highlightTitle.TextXAlignment = Enum.TextXAlignment.Left
Vars.highlightTitle.Parent = Vars.highlightCard

Vars.highlightVal = Instance.new("TextLabel")
Vars.highlightVal.Size = UDim2.new(1, -20, 0, 28)
Vars.highlightVal.Position = UDim2.new(0, 12, 0, 28)
Vars.highlightVal.BackgroundTransparency = 1
Vars.highlightVal.Text = "+0"
Vars.highlightVal.TextColor3 = Vars.currentTheme.TextPrimary
Vars.highlightVal.Font = Enum.Font.GothamBlack
Vars.highlightVal.TextSize = 17
Vars.highlightVal.TextXAlignment = Enum.TextXAlignment.Left
Vars.highlightVal.TextTruncate = Enum.TextTruncate.AtEnd
Vars.highlightVal.Parent = Vars.highlightCard

Vars.divider = Instance.new("Frame")
Vars.divider.Size = UDim2.new(1, -36, 0, 1)
Vars.divider.Position = UDim2.new(0, 18, 0, 288)
Vars.divider.BackgroundColor3 = Vars.currentTheme.Divider
Vars.divider.BorderSizePixel = 0
Vars.divider.Parent = Vars.main

Vars.footer = Instance.new("Frame")
Vars.footer.Size = UDim2.new(1, -36, 0, 84)
Vars.footer.Position = UDim2.new(0, 18, 0, 298)
Vars.footer.BackgroundTransparency = 1
Vars.footer.Parent = Vars.main

Vars.btnSkip = Instance.new("TextButton")
Vars.btnSkip.Size = UDim2.new(0.34, -6, 0, 30)
Vars.btnSkip.Position = UDim2.new(0, 0, 0, 6)
Vars.btnSkip.BackgroundColor3 = Vars.currentTheme.SkipBg
Vars.btnSkip.Text = "Skip Target"
Vars.btnSkip.TextColor3 = Vars.currentTheme.SkipText
Vars.btnSkip.Font = Enum.Font.GothamBold
Vars.btnSkip.TextSize = 11
Vars.btnSkip.Parent = Vars.footer
Instance.new("UICorner", Vars.btnSkip).CornerRadius = UDim.new(0, 8)
local skipStroke = Instance.new("UIStroke", Vars.btnSkip)
skipStroke.Color = Vars.currentTheme.SubtleStroke
skipStroke.Thickness = 1
Funcs.bindButtonHover(Vars.btnSkip, Vars.currentTheme.SkipBg, Vars.currentTheme.SkipHover)
Vars.btnSkip.MouseButton1Click:Connect(function()
    local t = Vars.State.Target
    if t then
        Vars.State.TimeoutBlacklist[t.UserId] = true
        Vars.State.Target = nil
        Vars.State.TargetIndex = 1
        Vars.State.TrackedTarget = nil
        Vars.btnSkip.Text = "Skipped!"
        task.wait(0.5)
        Vars.btnSkip.Text = "Skip Target"
    end
end)

Vars.btnHop = Instance.new("TextButton")
Vars.btnHop.Size = UDim2.new(0.34, -6, 0, 30)
Vars.btnHop.Position = UDim2.new(0.34, 3, 0, 6)
Vars.btnHop.BackgroundColor3 = Vars.currentTheme.ButtonBg
Vars.btnHop.Text = "Server Hop"
Vars.btnHop.TextColor3 = Vars.currentTheme.ButtonText
Vars.btnHop.Font = Enum.Font.GothamBold
Vars.btnHop.TextSize = 11
Vars.btnHop.Parent = Vars.footer
Instance.new("UICorner", Vars.btnHop).CornerRadius = UDim.new(0, 8)
local hopStroke = Instance.new("UIStroke", Vars.btnHop)
hopStroke.Color = Vars.currentTheme.SubtleStroke
hopStroke.Thickness = 1
Funcs.bindButtonHover(Vars.btnHop, Vars.currentTheme.ButtonBg, Vars.currentTheme.ButtonHover)
Vars.btnHop.MouseButton1Click:Connect(function()
    if Funcs.isBountyLossCombat() then
        Vars.btnHop.Text = "Risk!"
        task.wait(1)
        Vars.btnHop.Text = "Server Hop"
        return
    end
    if Vars.State.HopState == "hopping" then return end
    Vars.State.HopState = "hopping"
    Funcs.startHopLoop()
end)

Vars.btnUnload = Instance.new("TextButton")
Vars.btnUnload.Size = UDim2.new(0.32, -4, 0, 30)
Vars.btnUnload.Position = UDim2.new(0.68, 4, 0, 6)
Vars.btnUnload.BackgroundColor3 = Vars.currentTheme.DangerBg
Vars.btnUnload.Text = "Exit Script"
Vars.btnUnload.TextColor3 = Vars.currentTheme.DangerText
Vars.btnUnload.Font = Enum.Font.GothamBold
Vars.btnUnload.TextSize = 11
Vars.btnUnload.Parent = Vars.footer
Instance.new("UICorner", Vars.btnUnload).CornerRadius = UDim.new(0, 8)
local unloadStroke = Instance.new("UIStroke", Vars.btnUnload)
unloadStroke.Color = Vars.currentTheme.DangerText
unloadStroke.Transparency = 0.7
unloadStroke.Thickness = 1
Funcs.bindButtonHover(Vars.btnUnload, Vars.currentTheme.DangerBg, Vars.currentTheme.DangerHover)
Vars.btnUnload.MouseButton1Click:Connect(function() if Funcs.doUnload then Funcs.doUnload() end end)

Vars.authorBadge = Instance.new("TextLabel")
Vars.authorBadge.Size = UDim2.new(0, 180, 0, 20)
Vars.authorBadge.Position = UDim2.new(0, 0, 0, 52)
Vars.authorBadge.BackgroundTransparency = 1
Vars.authorBadge.Text = "made by azuru"
Vars.authorBadge.TextColor3 = Vars.currentTheme.Accent
Vars.authorBadge.Font = Enum.Font.GothamBold
Vars.authorBadge.TextSize = 11
Vars.authorBadge.TextXAlignment = Enum.TextXAlignment.Left
Vars.authorBadge.Parent = Vars.footer

Vars.versionText = Instance.new("TextLabel")
Vars.versionText.Size = UDim2.new(0, 220, 0, 20)
Vars.versionText.Position = UDim2.new(1, -220, 0, 52)
Vars.versionText.BackgroundTransparency = 1
Vars.versionText.Text = Vars.VERSION .. "  •  made by azuru"
Vars.versionText.TextColor3 = Vars.currentTheme.TextSecondary
Vars.versionText.Font = Enum.Font.GothamMedium
Vars.versionText.TextSize = 11
Vars.versionText.TextXAlignment = Enum.TextXAlignment.Right
Vars.versionText.Parent = Vars.footer

Vars.toggleBtn = Instance.new("TextButton")
Vars.toggleBtn.Size = UDim2.new(0, 48, 0, 48)
Vars.toggleBtn.Position = UDim2.new(0, 20, 0, 20)
Vars.toggleBtn.BackgroundColor3 = Vars.currentTheme.ToggleBtnBg
Vars.toggleBtn.BackgroundTransparency = 0.08
Vars.toggleBtn.Text = "azuru"
Vars.toggleBtn.TextSize = 21
Vars.toggleBtn.TextColor3 = Vars.currentTheme.ToggleBtnText
Vars.toggleBtn.Font = Enum.Font.GothamBold
Vars.toggleBtn.Active = true
Vars.toggleBtn.Draggable = true
Vars.toggleBtn.Parent = Vars.ui
Instance.new("UICorner", Vars.toggleBtn).CornerRadius = UDim.new(1, 0)
Vars.toggleStroke = Instance.new("UIStroke", Vars.toggleBtn)
Vars.toggleStroke.Color = Vars.currentTheme.ToggleBtnStroke
Vars.toggleStroke.Thickness = 1.6
Funcs.bindButtonHover(Vars.toggleBtn, Vars.currentTheme.ToggleBtnBg, Vars.currentTheme.ButtonHover)
Vars.toggleBtn.MouseButton1Click:Connect(function()
    Vars.main.Visible = not Vars.main.Visible
end)

Vars.minBtn.MouseButton1Click:Connect(function()
    Vars.minimized = not Vars.minimized
    Vars.body.Visible = not Vars.minimized
    Vars.divider.Visible = not Vars.minimized
    Vars.footer.Visible = not Vars.minimized
    Vars.main.Size = Vars.minimized and UDim2.new(0, 540, 0, 56) or UDim2.new(0, 540, 0, 404)
    Vars.main.Position = Vars.minimized and UDim2.new(0.5, 0, 0.5, -174) or UDim2.new(0.5, 0, 0.5, 0)
end)
Vars.closeBtn.MouseButton1Click:Connect(function() if Funcs.doUnload then Funcs.doUnload() end end)

task.spawn(Funcs.playLoadingMotion)

task.spawn(function()
    while Vars.State.Loaded do
        task.wait(0.2)
        if not Vars.main.Parent then break end
        local bounty = Funcs.getBounty(Vars.LP) or 0
        local statusTxt = Funcs.getStatusText()
        Vars.lblStatus.Text = statusTxt
        Vars.statusBadge.Text = string.upper(statusTxt)
        Vars.lblBounty.Text = Funcs.shortNumber(bounty)
        Vars.lblPlayers.Text = tostring(#Vars.Players:GetPlayers())
        Vars.lblJobId.Text = game.JobId ~= "" and game.JobId or "-"
        Vars.lblTarget.Text = Vars.State.Target and Vars.State.Target.Name or "nil"
        if Vars.Stats.BountyEarned < 0 then Vars.Stats.BountyEarned = 0 end
        Vars.lblEarned.Text = Funcs.commaFormat(Vars.Stats.BountyEarned)
        Vars.highlightVal.Text = "+" .. Funcs.shortNumber(Vars.Stats.BountyEarned)
        Vars.lblTime.Text = Funcs.formatTime(os.time() - Vars.Stats.StartTime)

        local ping = math.floor((Vars.LP:GetNetworkPing() or 0) * 1000 + 0.5)
        Vars.fpsLabel.Text = "FPS: " .. tostring(Vars.fpsValue)
        Vars.pingLabel.Text = "Ping: " .. tostring(ping) .. "ms"

        if Vars.fpsValue <= 25 then
            Vars.fpsDot.TextColor3 = Color3.fromRGB(255, 65, 85)
        elseif Vars.fpsValue <= 50 then
            Vars.fpsDot.TextColor3 = Color3.fromRGB(255, 215, 60)
        else
            Vars.fpsDot.TextColor3 = Color3.fromRGB(50, 255, 110)
        end

        if ping <= 25 then
            Vars.pingDot.TextColor3 = Color3.fromRGB(50, 255, 110)
        elseif ping <= 75 then
            Vars.pingDot.TextColor3 = Color3.fromRGB(255, 215, 60)
        else
            Vars.pingDot.TextColor3 = Color3.fromRGB(255, 65, 85)
        end
    end
end)
