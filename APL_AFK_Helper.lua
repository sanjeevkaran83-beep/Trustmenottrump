--[[
    APEX HUB - Anime Pixel Legends AFK Helper
    Game: https://www.roblox.com/games/127888232241302
    Features:
      - Anti-AFK (stops the 20 minute idle kick)
      - Auto Rejoin on disconnect / kick
      - Auto Click buttons (Retry, Replay, Next, Claim, Continue...)
      - Low Power mode (disables 3D rendering + FPS cap) for cloud phones
      - Remote list (prints game remotes to console, for adding features)
    Works on PC and mobile. Drag the title bar to move. Tap "-" to minimize.
]]

if getgenv and getgenv().APL_HELPER_LOADED then return end
if getgenv then getgenv().APL_HELPER_LOADED = true end

if not game:IsLoaded() then game.Loaded:Wait() end

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService  = game:GetService("TeleportService")
local GuiService       = game:GetService("GuiService")
local ReplicatedStorage= game:GetService("ReplicatedStorage")
local VirtualUser      = game:GetService("VirtualUser")
local CoreGui          = game:GetService("CoreGui")

local LP = Players.LocalPlayer
local PlayerGui = LP:WaitForChild("PlayerGui")
local VIM = pcall(function() return game:GetService("VirtualInputManager") end) and game:GetService("VirtualInputManager") or nil

----------------------------------------------------------------------
-- Settings
----------------------------------------------------------------------
local Settings = {
    AntiAFK    = true,
    AutoRejoin = true,
    AutoClick  = false,
    LowPower   = false,
    ClickDelay = 2,          -- seconds between button scans
    -- Button texts to auto press (lowercase, partial match)
    ClickWords = { "retry", "replay", "play again", "next", "continue", "claim", "collect", "ok", "start" },
    -- Button texts to NEVER press (safety)
    BlockWords = { "buy", "purchase", "robux", "sell", "trade", "delete", "leave", "quit", "exit" },
}

local function notify(text)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "APL Helper", Text = text, Duration = 4,
        })
    end)
end

----------------------------------------------------------------------
-- Anti AFK
----------------------------------------------------------------------
LP.Idled:Connect(function()
    if not Settings.AntiAFK then return end
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end)
end)

-- extra safety: tiny camera nudge every 5 minutes
task.spawn(function()
    while task.wait(300) do
        if Settings.AntiAFK then
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                task.wait(0.2)
                VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            end)
        end
    end
end)

----------------------------------------------------------------------
-- Auto Rejoin
----------------------------------------------------------------------
local rejoining = false
local function rejoin()
    if rejoining or not Settings.AutoRejoin then return end
    rejoining = true
    notify("Disconnected - rejoining in 5s")
    task.wait(5)
    while true do
        pcall(function()
            if #Players:GetPlayers() <= 1 then
                TeleportService:Teleport(game.PlaceId, LP)
            else
                TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP)
            end
        end)
        task.wait(15)
        pcall(function() TeleportService:Teleport(game.PlaceId, LP) end)
        task.wait(15)
    end
end

pcall(function()
    GuiService.ErrorMessageChanged:Connect(function(msg)
        if msg and msg ~= "" then rejoin() end
    end)
end)
pcall(function()
    local overlay = CoreGui:WaitForChild("RobloxPromptGui", 10)
    overlay = overlay and overlay:WaitForChild("promptOverlay", 10)
    if overlay then
        overlay.ChildAdded:Connect(function(child)
            if child.Name == "ErrorPrompt" then rejoin() end
        end)
    end
end)

----------------------------------------------------------------------
-- Auto Click
----------------------------------------------------------------------
local function buttonText(btn)
    local t = ""
    if btn:IsA("TextButton") then t = btn.Text end
    if t == "" then
        for _, d in ipairs(btn:GetDescendants()) do
            if d:IsA("TextLabel") and d.Text ~= "" then t = d.Text break end
        end
    end
    if t == "" then t = btn.Name end
    return string.lower(t)
end

local function isOnScreen(gui)
    if not gui.Visible then return false end
    local p = gui.Parent
    while p and p ~= PlayerGui do
        if p:IsA("GuiObject") and not p.Visible then return false end
        if p:IsA("ScreenGui") and not p.Enabled then return false end
        p = p.Parent
    end
    return gui.AbsoluteSize.X > 2 and gui.AbsoluteSize.Y > 2
end

local function matches(text, list)
    for _, w in ipairs(list) do
        if text == w or string.find(text, w, 1, true) then return true end
    end
    return false
end

local function press(btn)
    -- 1) fire connections if executor supports it
    if getconnections then
        local ok = pcall(function()
            for _, sig in ipairs({ btn.MouseButton1Click, btn.Activated, btn.MouseButton1Down }) do
                for _, c in ipairs(getconnections(sig)) do c:Fire() end
            end
        end)
        if ok then return end
    end
    if firesignal then
        if pcall(firesignal, btn.MouseButton1Click) then return end
    end
    -- 2) fallback: real click at button center
    if VIM then
        local inset = GuiService:GetGuiInset()
        local pos = btn.AbsolutePosition + btn.AbsoluteSize / 2 + inset
        pcall(function()
            VIM:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 1)
            task.wait(0.05)
            VIM:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 1)
        end)
    end
end

local HelperGuiName = "APL_Helper_UI"
task.spawn(function()
    while task.wait(Settings.ClickDelay) do
        if Settings.AutoClick then
            for _, d in ipairs(PlayerGui:GetDescendants()) do
                if (d:IsA("TextButton") or d:IsA("ImageButton"))
                    and not d:FindFirstAncestor(HelperGuiName)
                    and isOnScreen(d) then
                    local txt = buttonText(d)
                    if matches(txt, Settings.ClickWords) and not matches(txt, Settings.BlockWords) then
                        press(d)
                        task.wait(0.3)
                    end
                end
            end
        end
    end
end)

----------------------------------------------------------------------
-- Low Power
----------------------------------------------------------------------
local function setLowPower(on)
    pcall(function() RunService:Set3dRenderingEnabled(not on) end)
    if setfpscap then pcall(setfpscap, on and 15 or 60) end
end

----------------------------------------------------------------------
-- Remote list
----------------------------------------------------------------------
local function listRemotes()
    local count = 0
    print("===== APL Remotes =====")
    for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
        if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") or d:IsA("UnreliableRemoteEvent") then
            count += 1
            print(d.ClassName .. "  " .. d:GetFullName())
        end
    end
    print("===== " .. count .. " remotes =====")
    notify(count .. " remotes printed to console (F9)")
end

----------------------------------------------------------------------
-- UI
----------------------------------------------------------------------
local parentGui = (gethui and gethui()) or CoreGui
pcall(function() local old = parentGui:FindFirstChild(HelperGuiName) if old then old:Destroy() end end)

local Screen = Instance.new("ScreenGui")
Screen.Name = HelperGuiName
Screen.ResetOnSpawn = false
Screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
if syn and syn.protect_gui then pcall(syn.protect_gui, Screen) end
if not pcall(function() Screen.Parent = parentGui end) then Screen.Parent = PlayerGui end

local GOLD  = Color3.fromRGB(214, 170, 96)
local BG    = Color3.fromRGB(24, 24, 26)
local BG2   = Color3.fromRGB(34, 34, 38)
local TEXT  = Color3.fromRGB(237, 237, 235)
local GREEN = Color3.fromRGB(80, 170, 95)
local RED   = Color3.fromRGB(90, 90, 96)

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(240, 300)
Main.Position = UDim2.new(0, 20, 0.5, -150)
Main.BackgroundColor3 = BG
Main.BorderSizePixel = 0
Main.Parent = Screen
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", Main) stroke.Color = GOLD stroke.Thickness = 1.5

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 0, 34)
Title.Position = UDim2.fromOffset(12, 0)
Title.BackgroundTransparency = 1
Title.Text = "APEX HUB  |  APL"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.TextColor3 = GOLD
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Main

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.fromOffset(28, 24)
MinBtn.Position = UDim2.new(1, -34, 0, 5)
MinBtn.BackgroundColor3 = BG2
MinBtn.Text = "-"
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 18
MinBtn.TextColor3 = TEXT
MinBtn.Parent = Main
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

local Body = Instance.new("Frame")
Body.Size = UDim2.new(1, -20, 1, -44)
Body.Position = UDim2.fromOffset(10, 38)
Body.BackgroundTransparency = 1
Body.Parent = Main
local layout = Instance.new("UIListLayout", Body)
layout.Padding = UDim.new(0, 6)
layout.SortOrder = Enum.SortOrder.LayoutOrder

local order = 0
local function makeToggle(label, key, onChange)
    order += 1
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 34)
    b.BackgroundColor3 = BG2
    b.AutoButtonColor = false
    b.Text = ""
    b.LayoutOrder = order
    b.Parent = Body
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -60, 1, 0)
    l.Position = UDim2.fromOffset(10, 0)
    l.BackgroundTransparency = 1
    l.Text = label
    l.Font = Enum.Font.Gotham
    l.TextSize = 14
    l.TextColor3 = TEXT
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = b

    local pill = Instance.new("Frame")
    pill.Size = UDim2.fromOffset(40, 20)
    pill.Position = UDim2.new(1, -50, 0.5, -10)
    pill.Parent = b
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)
    local dot = Instance.new("Frame")
    dot.Size = UDim2.fromOffset(16, 16)
    dot.BackgroundColor3 = TEXT
    dot.Parent = pill
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local function refresh()
        local on = Settings[key]
        pill.BackgroundColor3 = on and GREEN or RED
        dot.Position = on and UDim2.fromOffset(22, 2) or UDim2.fromOffset(2, 2)
    end
    refresh()
    b.MouseButton1Click:Connect(function()
        Settings[key] = not Settings[key]
        refresh()
        if onChange then onChange(Settings[key]) end
        notify(label .. (Settings[key] and " ON" or " OFF"))
    end)
end

local function makeButton(label, fn)
    order += 1
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 34)
    b.BackgroundColor3 = GOLD
    b.Text = label
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.TextColor3 = BG
    b.LayoutOrder = order
    b.Parent = Body
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    b.MouseButton1Click:Connect(fn)
end

makeToggle("Anti AFK", "AntiAFK")
makeToggle("Auto Rejoin", "AutoRejoin")
makeToggle("Auto Click (Retry/Next)", "AutoClick")
makeToggle("Low Power Mode", "LowPower", setLowPower)
makeButton("Print Remotes (F9)", listRemotes)
makeButton("Rejoin Now", function()
    pcall(function() TeleportService:Teleport(game.PlaceId, LP) end)
end)

-- minimize
local minimized = false
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    Body.Visible = not minimized
    Main.Size = minimized and UDim2.fromOffset(240, 34) or UDim2.fromOffset(240, 300)
    MinBtn.Text = minimized and "+" or "-"
end)

-- drag (mouse + touch)
do
    local dragging, startPos, startInput
    Title.Active = true
    Title.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging, startInput, startPos = true, input.Position, Main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - startInput
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
                                      startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

if game.PlaceId ~= 127888232241302 then
    notify("Loaded (not in main APL place - generic mode)")
else
    notify("Loaded for Anime Pixel Legends")
end
