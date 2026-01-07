-- ===================================================================
-- SWALLOWSZ V2 - MIRIP REDZ HUB ASLI 2026
-- Dark theme | Neon glow | Tab horizontal | Toggle round | Button bold
-- Slider clean | Notification REDZ style | Draggable smooth
-- Bilingual ID/EN | Jalan di semua executor | No key system
-- ===================================================================

local SwallowSZ = {}

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Ukuran GUI mirip REDZ (kecil rapi)
local WindowSizeX = 650
local WindowSizeY = 500

-- Bilingual (default ID)
local Lang = {
    ID = {
        Title = "SWALLOWSZ V2",
        Subtitle = "Mirip REDZ Hub - Gacor 2026",
        Close = "X",
        Loaded = "SwallowSZ V2 Loaded!",
        Welcome = "UI mirip REDZ Hub asli bro! Gacor abis!",
        TabFarm = "Farm",
        TabCombat = "Combat",
        TabPlayer = "Player",
        TabTeleport = "Teleport",
        TabMisc = "Misc",
        ToggleOn = "ON",
        ToggleOff = "OFF"
    },
    EN = {
        Title = "SWALLOWSZ V2",
        Subtitle = "Like REDZ Hub - OP 2026",
        Close = "X",
        Loaded = "SwallowSZ V2 Loaded!",
        Welcome = "UI like original REDZ Hub bro! Super OP!",
        TabFarm = "Farm",
        TabCombat = "Combat",
        TabPlayer = "Player",
        TabTeleport = "Teleport",
        TabMisc = "Misc",
        ToggleOn = "ON",
        ToggleOff = "OFF"
    }
}

function SwallowSZ:CreateWindow(Config)
    Config = Config or {}
    local language = Config.Language or "ID"
    local Text = Lang[language] or Lang.ID

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "SwallowSZRedzStyle"
    ScreenGui.Parent = PlayerGui
    ScreenGui.ResetOnSpawn = false

    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, WindowSizeX, 0, WindowSizeY)
    MainFrame.Position = UDim2.new(0.5, -WindowSizeX/2, 0.5, -WindowSizeY/2)
    MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 30)
    MainFrame.BackgroundTransparency = 0.05
    MainFrame.Parent = ScreenGui

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 12)
    Corner.Parent = MainFrame

    -- Glow REDZ style (double layer)
    local GlowOuter = Instance.new("ImageLabel")
    GlowOuter.Parent = MainFrame
    GlowOuter.BackgroundTransparency = 1
    GlowOuter.Position = UDim2.new(0, -50, 0, -50)
    GlowOuter.Size = UDim2.new(1, 100, 1, 100)
    GlowOuter.Image = "rbxassetid://4996891970"
    GlowOuter.ImageColor3 = Color3.fromRGB(0, 200, 255)
    GlowOuter.ImageTransparency = 0.5

    local GlowInner = Instance.new("ImageLabel")
    GlowInner.Parent = MainFrame
    GlowInner.BackgroundTransparency = 1
    GlowInner.Position = UDim2.new(0, -20, 0, -20)
    GlowInner.Size = UDim2.new(1, 40, 1, 40)
    GlowInner.Image = "rbxassetid://4996891970"
    GlowInner.ImageColor3 = Color3.fromRGB(0, 220, 255)
    GlowInner.ImageTransparency = 0.7

    -- Title REDZ style
    local Title = Instance.new("TextLabel")
    Title.Parent = MainFrame
    Title.Text = Text.Title
    Title.Position = UDim2.new(0, 20, 0, 15)
    Title.Size = UDim2.new(0, 400, 0, 40)
    Title.BackgroundTransparency = 1
    Title.TextColor3 = Color3.new(1,1,1)
    Title.Font = Enum.Font.GothamBlack
    Title.TextSize = 28
    Title.TextXAlignment = Enum.TextXAlignment.Left

    local Sub = Instance.new("TextLabel")
    Sub.Parent = MainFrame
    Sub.Text = Text.Subtitle
    Sub.Position = UDim2.new(0, 20, 0, 55)
    Sub.Size = UDim2.new(0, 400, 0, 25)
    Sub.BackgroundTransparency = 1
    Sub.TextColor3 = Color3.fromRGB(0, 220, 255)
    Sub.TextSize = 16
    Sub.TextXAlignment = Enum.TextXAlignment.Left

    local Close = Instance.new("TextButton")
    Close.Parent = MainFrame
    Close.Size = UDim2.new(0, 40, 0, 40)
    Close.Position = UDim2.new(1, -50, 0, 10)
    Close.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
    Close.Text = Text.Close
    Close.TextColor3 = Color3.new(1,1,1)
    Close.TextSize = 28
    local CC = Instance.new("UICorner", Close)
    CC.CornerRadius = UDim.new(0, 10)
    Close.MouseButton1Click:Connect(function()
        ScreenGui:Destroy()
    end)

    -- Tab Container REDZ style
    local TabContainer = Instance.new("Frame")
    TabContainer.Parent = MainFrame
    TabContainer.Size = UDim2.new(1, -40, 0, 60)
    TabContainer.Position = UDim2.new(0, 20, 0, 90)
    TabContainer.BackgroundTransparency = 1

    local TabLayout = Instance.new("UIListLayout")
    TabLayout.Parent = TabContainer
    TabLayout.FillDirection = Enum.FillDirection.Horizontal
    TabLayout.Padding = UDim.new(0, 10)

    -- Content REDZ style
    local Content = Instance.new("ScrollingFrame")
    Content.Parent = MainFrame
    Content.Position = UDim2.new(0, 20, 0, 160)
    Content.Size = UDim2.new(1, -40, 1, -180)
    Content.BackgroundTransparency = 1
    Content.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Content.ScrollBarThickness = 5
    Content.ScrollBarImageColor3 = Color3.fromRGB(0, 220, 255)

    local ContentLayout = Instance.new("UIListLayout")
    ContentLayout.Parent = Content
    ContentLayout.Padding = UDim2.new(0, 12)

    -- Draggable REDZ style
    local dragging = false
    local dragStart, startPos
    MainFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = MainFrame.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)

    local currentTab = nil

    function SwallowSZ:CreateTab(name)
        local TabBtn = Instance.new("TextButton")
        TabBtn.Parent = TabContainer
        TabBtn.Size = UDim2.new(0, 140, 1, 0)
        TabBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
        TabBtn.Text = name
        TabBtn.TextColor3 = Color3.new(1,1,1)
        TabBtn.TextSize = 16
        TabBtn.Font = Enum.Font.GothamSemibold
        local TC = Instance.new("UICorner", TabBtn)
        TC.CornerRadius = UDim.new(0, 8)

        local TabContent = Instance.new("Frame")
        TabContent.Parent = Content
        TabContent.Size = UDim2.new(1, 0, 0, 0)
        TabContent.BackgroundTransparency = 1
        TabContent.Visible = false

        local TabL = Instance.new("UIListLayout")
        TabL.Parent = TabContent
        TabL.Padding = UDim2.new(0, 12)

        TabBtn.MouseButton1Click:Connect(function()
            if currentTab then currentTab.Visible = false end
            TabContent.Visible = true
            currentTab = TabContent
            for _, b in pairs(TabContainer:GetChildren()) do
                if b:IsA("TextButton") then
                    TweenService:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(20, 20, 40)}):Play()
                end
            end
            TweenService:Create(TabBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(0, 180, 255)}):Play()
        end)

        local Elements = {}

        -- Toggle REDZ style (round)
        function Elements:Toggle(name, default, callback)
            local frame = Instance.new("Frame")
            frame.Parent = TabContent
            frame.Size = UDim2.new(1, 0, 0, 50)
            frame.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
            local fc = Instance.new("UICorner", frame)
            fc.CornerRadius = UDim.new(0, 8)

            local label = Instance.new("TextLabel")
            label.Parent = frame
            label.Text = name
            label.Size = UDim2.new(0.7, 0, 1, 0)
            label.Position = UDim2.new(0, 15, 0, 0)
            label.BackgroundTransparency = 1
            label.TextColor3 = Color3.new(1,1,1)
            label.TextSize = 16
            label.TextXAlignment = Enum.TextXAlignment.Left

            local switch = Instance.new("TextButton")
            switch.Parent = frame
            switch.Size = UDim2.new(0, 60, 0, 30)
            switch.Position = UDim2.new(1, -80, 0.5, -15)
            switch.BackgroundColor3 = default and Color3.fromRGB(0, 220, 255) or Color3.fromRGB(60, 60, 80)
            switch.Text = default and Text.ToggleOn or Text.ToggleOff
            switch.TextColor3 = Color3.new(1,1,1)
            local sc = Instance.new("UICorner", switch)
            sc.CornerRadius = UDim.new(1, 0)

            local state = default or false
            switch.MouseButton1Click:Connect(function()
                state = not state
                TweenService:Create(switch, TweenInfo.new(0.2), {BackgroundColor3 = state and Color3.fromRGB(0, 220, 255) or Color3.fromRGB(60, 60, 80)}):Play()
                switch.Text = state and Text.ToggleOn or Text.ToggleOff
                if callback then callback(state) end
            end)
        end

        -- Button REDZ style (bold)
        function Elements:Button(name, callback)
            local btn = Instance.new("TextButton")
            btn.Parent = TabContent
            btn.Size = UDim2.new(1, 0, 0, 50)
            btn.BackgroundColor3 = Color3.fromRGB(0, 180, 255)
            btn.Text = name
            btn.TextColor3 = Color3.new(0,0,0)
            btn.TextSize = 16
            btn.Font = Enum.Font.GothamBold
            local bc = Instance.new("UICorner", btn)
            bc.CornerRadius = UDim.new(0, 8)

            btn.MouseButton1Click:Connect(callback or function() end)
        end

        -- Slider REDZ style (clean)
        function Elements:Slider(name, min, max, default, callback)
            local frame = Instance.new("Frame")
            frame.Parent = TabContent
            frame.Size = UDim2.new(1, 0, 0, 70)
            frame.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
            local fc = Instance.new("UICorner", frame)
            fc.CornerRadius = UDim.new(0, 8)

            local label = Instance.new("TextLabel")
            label.Parent = frame
            label.Text = name .. ": " .. default
            label.Position = UDim2.new(0, 15, 0, 8)
            label.Size = UDim2.new(1, -30, 0, 30)
            label.BackgroundTransparency = 1
            label.TextColor3 = Color3.new(1,1,1)
            label.TextSize = 15
            label.TextXAlignment = Enum.TextXAlignment.Left

            local bar = Instance.new("Frame")
            bar.Parent = frame
            bar.Position = UDim2.new(0, 15, 1, -30)
            bar.Size = UDim2.new(1, -30, 0, 18)
            bar.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
            local bc = Instance.new("UICorner", bar)
            bc.CornerRadius = UDim.new(0, 9)

            local fill = Instance.new("Frame")
            fill.Parent = bar
            fill.Size = UDim2.new((default - min)/(max - min), 0, 1, 0)
            fill.BackgroundColor3 = Color3.fromRGB(0, 220, 255)
            local fc2 = Instance.new("UICorner", fill)
            fc2.CornerRadius = UDim.new(0, 9)

            local knob = Instance.new("TextButton")
            knob.Parent = fill
            knob.Size = UDim2.new(0, 28, 0, 28)
            knob.Position = UDim2.new(1, -14, 0, -5)
            knob.BackgroundColor3 = Color3.new(1,1,1)
            knob.Text = ""
            local kc = Instance.new("UICorner", knob)
            kc.CornerRadius = UDim.new(1, 0)

            local dragging = false
            knob.MouseButton1Down:Connect(function()
                dragging = true
            end)
            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    dragging = false
                end
            end)
            RunService.RenderStepped:Connect(function()
                if dragging then
                    local mouse = Player:GetMouse()
                    local percent = math.clamp((mouse.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
                    local value = math.floor(min + (max - min) * percent)
                    fill.Size = UDim2.new(percent, 0, 1, 0)
                    label.Text = name .. ": " .. value
                    if callback then callback(value) end
                end
            end)

            if callback then callback(default) end
        end

        return Elements
    end

    -- Open animation REDZ style
    MainFrame.Size = UDim2.new(0,0,0,0)
    TweenService:Create(MainFrame, TweenInfo.new(0.8, Enum.EasingStyle.Back), {Size = UDim2.new(0, WindowSizeX, 0, WindowSizeY)}):Play()

    -- Auto open first tab
    task.wait(0.8)
    if TabContainer:FindFirstChildWhichIsA("TextButton") then
        TabContainer:FindFirstChildWhichIsA("TextButton"):MouseButton1Click()
    end

    -- Notify REDZ style (bottom right)
    task.spawn(function()
        task.wait(1)
        SwallowSZ:Notify(Text.Loaded, Text.Welcome, 6)
    end)

    return SwallowSZ
end

function SwallowSZ:Notify(title, content, duration)
    duration = duration or 5
    local notif = Instance.new("Frame")
    notif.Size = UDim2.new(0, 320, 0, 100)
    notif.Position = UDim2.new(1, -340, 1, -120)
    notif.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
    notif.Parent = PlayerGui
    local nc = Instance.new("UICorner", notif)
    nc.CornerRadius = UDim.new(0, 10)

    local ntitle = Instance.new("TextLabel")
    ntitle.Parent = notif
    ntitle.Text = title
    ntitle.Size = UDim2.new(1, 0, 0, 40)
    ntitle.BackgroundTransparency = 1
    ntitle.TextColor3 = Color3.fromRGB(0, 220, 255)
    ntitle.Font = Enum.Font.GothamBold
    ntitle.TextSize = 20

    local ncontent = Instance.new("TextLabel")
    ncontent.Parent = notif
    ncontent.Position = UDim2.new(0, 10, 0, 40)
    ncontent.Size = UDim2.new(1, -20, 1, -50)
    ncontent.BackgroundTransparency = 1
    ncontent.Text = content
    ncontent.TextColor3 = Color3.new(1,1,1)
    ncontent.TextWrapped = true
    ncontent.TextSize = 15

    TweenService:Create(notif, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {Position = UDim2.new(1, -340, 1, -120)}):Play()
    task.wait(duration)
    TweenService:Create(notif, TweenInfo.new(0.5), {Position = UDim2.new(1, 20, 1, -120)}):Play()
    task.wait(0.5)
    notif:Destroy()
end

return SwallowSZ    Close.MouseButton1Click:Connect(function()
        ScreenGui:Destroy()
    end)

    local TabContainer = Instance.new("Frame")
    TabContainer.Parent = MainFrame
    TabContainer.Size = UDim2.new(1, -50, 0, 55)
    TabContainer.Position = UDim2.new(0, 25, 0, 100)
    TabContainer.BackgroundTransparency = 1

    local TabLayout = Instance.new("UIListLayout")
    TabLayout.Parent = TabContainer
    TabLayout.FillDirection = Enum.FillDirection.Horizontal
    TabLayout.Padding = UDim2.new(0, 12)

    local Content = Instance.new("ScrollingFrame")
    Content.Parent = MainFrame
    Content.Position = UDim2.new(0, 25, 0, 165)
    Content.Size = UDim2.new(1, -50, 1, -190)
    Content.BackgroundTransparency = 1
    Content.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Content.ScrollBarThickness = 6
    Content.ScrollBarImageColor3 = Color3.fromRGB(0, 220, 255)

    local ContentLayout = Instance.new("UIListLayout")
    ContentLayout.Parent = Content
    ContentLayout.Padding = UDim2.new(0, 12)

    -- Draggable universal
    local dragging = false
    local dragStart, startPos
    MainFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = MainFrame.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)

    local currentTab = nil

    function SwallowSZ:CreateTab(name)
        local TabBtn = Instance.new("TextButton")
        TabBtn.Parent = TabContainer
        TabBtn.Size = UDim2.new(0, 130, 1, 0)
        TabBtn.BackgroundColor3 = Color3.fromRGB(15, 35, 90)
        TabBtn.Text = name
        TabBtn.TextColor3 = Color3.new(1,1,1)
        TabBtn.TextSize = 16
        local TC = Instance.new("UICorner", TabBtn)
        TC.CornerRadius = UDim.new(0, 10)

        local TabContent = Instance.new("Frame")
        TabContent.Parent = Content
        TabContent.Size = UDim2.new(1, 0, 0, 0)
        TabContent.BackgroundTransparency = 1
        TabContent.Visible = false

        local TabL = Instance.new("UIListLayout")
        TabL.Parent = TabContent
        TabL.Padding = UDim2.new(0, 10)

        TabBtn.MouseButton1Click:Connect(function()
            if currentTab then currentTab.Visible = false end
            TabContent.Visible = true
            currentTab = TabContent
            for _, b in pairs(TabContainer:GetChildren()) do
                if b:IsA("TextButton") then
                    TweenService:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(15, 35, 90)}):Play()
                end
            end
            TweenService:Create(TabBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(0, 180, 255)}):Play()
        end)

        local Elements = {}

        function Elements:Toggle(name, default, callback)
            local frame = Instance.new("Frame")
            frame.Parent = TabContent
            frame.Size = UDim2.new(1, 0, 0, 48)
            frame.BackgroundColor3 = Color3.fromRGB(15, 35, 90)
            local fc = Instance.new("UICorner", frame)
            fc.CornerRadius = UDim.new(0, 10)

            local label = Instance.new("TextLabel")
            label.Parent = frame
            label.Text = name
            label.Size = UDim2.new(0.75, 0, 1, 0)
            label.Position = UDim2.new(0, 15, 0, 0)
            label.BackgroundTransparency = 1
            label.TextColor3 = Color3.new(1,1,1)
            label.TextSize = 16
            label.TextXAlignment = Enum.TextXAlignment.Left

            local switch = Instance.new("TextButton")
            switch.Parent = frame
            switch.Size = UDim2.new(0, 60, 0, 30)
            switch.Position = UDim2.new(1, -75, 0.5, -15)
            switch.BackgroundColor3 = default and Color3.fromRGB(0, 220, 255) or Color3.fromRGB(255, 80, 80)
            switch.Text = default and Text.ToggleOn or Text.ToggleOff
            switch.TextColor3 = Color3.new(1,1,1)
            local sc = Instance.new("UICorner", switch)
            sc.CornerRadius = UDim.new(0, 15)

            local state = default or false
            switch.MouseButton1Click:Connect(function()
                state = not state
                TweenService:Create(switch, TweenInfo.new(0.2), {BackgroundColor3 = state and Color3.fromRGB(0, 220, 255) or Color3.fromRGB(255, 80, 80)}):Play()
                switch.Text = state and Text.ToggleOn or Text.ToggleOff
                if callback then callback(state) end
            end)
        end

        function Elements:Button(name, callback)
            local btn = Instance.new("TextButton")
            btn.Parent = TabContent
            btn.Size = UDim2.new(1, 0, 0, 48)
            btn.BackgroundColor3 = Color3.fromRGB(0, 180, 255)
            btn.Text = name
            btn.TextColor3 = Color3.new(0,0,0)
            btn.TextSize = 16
            local bc = Instance.new("UICorner", btn)
            bc.CornerRadius = UDim.new(0, 10)

            btn.MouseButton1Click:Connect(callback or function() end)
        end

        function Elements:Slider(name, min, max, default, callback)
            local frame = Instance.new("Frame")
            frame.Parent = TabContent
            frame.Size = UDim2.new(1, 0, 0, 70)
            frame.BackgroundColor3 = Color3.fromRGB(15, 35, 90)
            local fc = Instance.new("UICorner", frame)
            fc.CornerRadius = UDim.new(0, 10)

            local label = Instance.new("TextLabel")
            label.Parent = frame
            label.Text = name .. ": " .. default
            label.Position = UDim2.new(0, 15, 0, 8)
            label.Size = UDim2.new(1, -30, 0, 30)
            label.BackgroundTransparency = 1
            label.TextColor3 = Color3.new(1,1,1)
            label.TextSize = 15
            label.TextXAlignment = Enum.TextXAlignment.Left

            local bar = Instance.new("Frame")
            bar.Parent = frame
            bar.Position = UDim2.new(0, 15, 1, -30)
            bar.Size = UDim2.new(1, -30, 0, 18)
            bar.BackgroundColor3 = Color3.fromRGB(30, 30, 60)
            local bc = Instance.new("UICorner", bar)
            bc.CornerRadius = UDim.new(0, 9)

            local fill = Instance.new("Frame")
            fill.Parent = bar
            fill.Size = UDim2.new((default - min)/(max - min), 0, 1, 0)
            fill.BackgroundColor3 = Color3.fromRGB(0, 220, 255)
            local fc2 = Instance.new("UICorner", fill)
            fc2.CornerRadius = UDim.new(0, 9)

            local knob = Instance.new("TextButton")
            knob.Parent = fill
            knob.Size = UDim2.new(0, 28, 0, 28)
            knob.Position = UDim2.new(1, -14, 0, -5)
            knob.BackgroundColor3 = Color3.new(1,1,1)
            knob.Text = ""
            local kc = Instance.new("UICorner", knob)
            kc.CornerRadius = UDim.new(1, 0)

            local dragging = false
            knob.MouseButton1Down:Connect(function()
                dragging = true
            end)
            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    dragging = false
                end
            end)
            RunService.RenderStepped:Connect(function()
                if dragging then
                    local mouse = Player:GetMouse()
                    local percent = math.clamp((mouse.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
                    local value = math.floor(min + (max - min) * percent)
                    fill.Size = UDim2.new(percent, 0, 1, 0)
                    label.Text = name .. ": " .. value
                    if callback then callback(value) end
                end
            end)

            if callback then callback(default) end
        end

        return Elements
    end

    -- Open animation
    MainFrame.Size = UDim2.new(0,0,0,0)
    TweenService:Create(MainFrame, TweenInfo.new(0.7, Enum.EasingStyle.Back), {Size = UDim2.new(0, WindowSizeX, 0, WindowSizeY)}):Play()

    -- Auto open first tab
    task.wait(0.7)
    if TabContainer:FindFirstChildWhichIsA("TextButton") then
        TabContainer:FindFirstChildWhichIsA("TextButton"):MouseButton1Click()
    end

    -- Notify
    task.spawn(function()
        task.wait(1)
        SwallowSZ:Notify(Text.Loaded, Text.Welcome, 6)
    end)

    return SwallowSZ
end

function SwallowSZ:Notify(title, content, duration)
    duration = duration or 5
    local notif = Instance.new("Frame")
    notif.Size = UDim2.new(0, 300, 0, 100)
    notif.Position = UDim2.new(1, 20, 1, -120)
    notif.BackgroundColor3 = Color3.fromRGB(15, 35, 90)
    notif.Parent = PlayerGui
    local nc = Instance.new("UICorner", notif)
    nc.CornerRadius = UDim.new(0, 12)

    local ntitle = Instance.new("TextLabel")
    ntitle.Parent = notif
    ntitle.Text = title
    ntitle.Size = UDim2.new(1, 0, 0, 40)
    ntitle.BackgroundTransparency = 1
    ntitle.TextColor3 = Color3.fromRGB(0, 220, 255)
    ntitle.Font = Enum.Font.GothamBold
    ntitle.TextSize = 20

    local ncontent = Instance.new("TextLabel")
    ncontent.Parent = notif
    ncontent.Position = UDim2.new(0, 10, 0, 40)
    ncontent.Size = UDim2.new(1, -20, 1, -50)
    ncontent.BackgroundTransparency = 1
    ncontent.Text = content
    ncontent.TextColor3 = Color3.new(1,1,1)
    ncontent.TextWrapped = true
    ncontent.TextSize = 15

    TweenService:Create(notif, TweenInfo.new(0.5), {Position = UDim2.new(1, -320, 1, -120)}):Play()
    task.wait(duration)
    TweenService:Create(notif, TweenInfo.new(0.5), {Position = UDim2.new(1, 20, 1, -120)}):Play()
    task.wait(0.5)
    notif:Destroy()
end

return SwallowSZ
