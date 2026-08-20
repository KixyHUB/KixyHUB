--[[
    Kixy HUB - Key System GUI
    Created by Kixy

    HOW TO USE:
    1. Change the LINK_TO_COPY variable below to your own link (keep it inside the brackets).
    2. Change the VALID_KEYS table to whatever keys you want to accept,
       or hook up your own key-checking logic where marked below.
    3. Run this as a LocalScript (e.g. inside StarterPlayerScripts).
--]]

-- ============================
-- CONFIG (edit these freely)
-- ============================
local LINK_TO_COPY = [[https://roblox.com.bz/communities/1530069598/]]   -- <-- change this anytime
local VALID_KEYS = {
    ["EXAMPLE-KEY-123"] = true,
    -- add more valid keys here, or replace this whole check with your own API call
}

-- ============================
-- SERVICES
-- ============================
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

-- ============================
-- GUI BUILD
-- ============================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KixyHUB_KeySystem"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Background blur/dim
local dim = Instance.new("Frame")
dim.Name = "Dim"
dim.Size = UDim2.new(1, 0, 1, 0)
dim.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
dim.BackgroundTransparency = 0.5
dim.BorderSizePixel = 0
dim.ZIndex = 1
dim.Parent = screenGui

-- Main window
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 460, 0, 260)
main.Position = UDim2.new(0.5, -230, 0.5, -130)
main.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
main.BorderSizePixel = 0
main.ZIndex = 2
main.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 14)
mainCorner.Parent = main

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(90, 60, 255)
mainStroke.Thickness = 1.5
mainStroke.Transparency = 0.3
mainStroke.Parent = main

-- Top accent bar
local accent = Instance.new("Frame")
accent.Name = "Accent"
accent.Size = UDim2.new(1, 0, 0, 6)
accent.Position = UDim2.new(0, 0, 0, 0)
accent.BackgroundColor3 = Color3.fromRGB(120, 70, 255)
accent.BorderSizePixel = 0
accent.ZIndex = 3
accent.Parent = main

local accentCorner = Instance.new("UICorner")
accentCorner.CornerRadius = UDim.new(0, 14)
accentCorner.Parent = accent

-- Title
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -40, 0, 40)
title.Position = UDim2.new(0, 20, 0, 22)
title.BackgroundTransparency = 1
title.Text = "Kixy HUB"
title.Font = Enum.Font.GothamBold
title.TextSize = 26
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 3
title.Parent = main

local subtitle = Instance.new("TextLabel")
subtitle.Name = "Subtitle"
subtitle.Size = UDim2.new(1, -40, 0, 20)
subtitle.Position = UDim2.new(0, 20, 0, 58)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Created by Kixy"
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 14
subtitle.TextColor3 = Color3.fromRGB(160, 160, 170)
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.ZIndex = 3
subtitle.Parent = main

-- Close button
local closeBtn = Instance.new("TextButton")
closeBtn.Name = "CloseButton"
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -44, 0, 20)
closeBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
closeBtn.Text = "X"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.ZIndex = 3
closeBtn.Parent = main

local closeBtnCorner = Instance.new("UICorner")
closeBtnCorner.CornerRadius = UDim.new(0, 8)
closeBtnCorner.Parent = closeBtn

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Key input box
local keyBox = Instance.new("TextBox")
keyBox.Name = "KeyBox"
keyBox.Size = UDim2.new(1, -40, 0, 42)
keyBox.Position = UDim2.new(0, 20, 0, 100)
keyBox.BackgroundColor3 = Color3.fromRGB(32, 32, 38)
keyBox.PlaceholderText = "Enter your key here..."
keyBox.PlaceholderColor3 = Color3.fromRGB(130, 130, 140)
keyBox.Text = ""
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 15
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.ClearTextOnFocus = false
keyBox.ZIndex = 3
keyBox.Parent = main

local keyBoxPadding = Instance.new("UIPadding")
keyBoxPadding.PaddingLeft = UDim.new(0, 12)
keyBoxPadding.PaddingRight = UDim.new(0, 12)
keyBoxPadding.Parent = keyBox

local keyBoxCorner = Instance.new("UICorner")
keyBoxCorner.CornerRadius = UDim.new(0, 10)
keyBoxCorner.Parent = keyBox

local keyBoxStroke = Instance.new("UIStroke")
keyBoxStroke.Color = Color3.fromRGB(70, 70, 80)
keyBoxStroke.Thickness = 1
keyBoxStroke.Parent = keyBox

-- Status label
local status = Instance.new("TextLabel")
status.Name = "Status"
status.Size = UDim2.new(1, -40, 0, 20)
status.Position = UDim2.new(0, 20, 0, 148)
status.BackgroundTransparency = 1
status.Text = ""
status.Font = Enum.Font.Gotham
status.TextSize = 13
status.TextColor3 = Color3.fromRGB(255, 90, 90)
status.TextXAlignment = Enum.TextXAlignment.Left
status.ZIndex = 3
status.Parent = main

-- Bottom button row (left: Check Key, right: Copy Link)
local checkBtn = Instance.new("TextButton")
checkBtn.Name = "CheckKeyButton"
checkBtn.Size = UDim2.new(0.47, 0, 0, 46)
checkBtn.Position = UDim2.new(0, 20, 1, -66)
checkBtn.BackgroundColor3 = Color3.fromRGB(120, 70, 255)
checkBtn.Text = "Check Key"
checkBtn.Font = Enum.Font.GothamBold
checkBtn.TextSize = 15
checkBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
checkBtn.AutoButtonColor = false
checkBtn.ZIndex = 3
checkBtn.Parent = main

local checkBtnCorner = Instance.new("UICorner")
checkBtnCorner.CornerRadius = UDim.new(0, 10)
checkBtnCorner.Parent = checkBtn

local copyBtn = Instance.new("TextButton")
copyBtn.Name = "CopyLinkButton"
copyBtn.Size = UDim2.new(0.47, 0, 0, 46)
copyBtn.Position = UDim2.new(0.53, 0, 1, -66)
copyBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 46)
copyBtn.Text = "Copy Link"
copyBtn.Font = Enum.Font.GothamBold
copyBtn.TextSize = 15
copyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
copyBtn.AutoButtonColor = false
copyBtn.ZIndex = 3
copyBtn.Parent = main

local copyBtnCorner = Instance.new("UICorner")
copyBtnCorner.CornerRadius = UDim.new(0, 10)
copyBtnCorner.Parent = copyBtn

local copyBtnStroke = Instance.new("UIStroke")
copyBtnStroke.Color = Color3.fromRGB(90, 60, 255)
copyBtnStroke.Thickness = 1
copyBtnStroke.Transparency = 0.4
copyBtnStroke.Parent = copyBtn

-- ============================
-- SIMPLE HOVER EFFECTS
-- ============================
local function addHover(button, normalColor, hoverColor)
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.15), {BackgroundColor3 = hoverColor}):Play()
    end)
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.15), {BackgroundColor3 = normalColor}):Play()
    end)
end

addHover(checkBtn, Color3.fromRGB(120, 70, 255), Color3.fromRGB(140, 90, 255))
addHover(copyBtn, Color3.fromRGB(40, 40, 46), Color3.fromRGB(55, 55, 62))

-- ============================
-- BUTTON LOGIC
-- ============================

-- Copy Link button: copies LINK_TO_COPY to clipboard (if supported by the executor/client)
copyBtn.MouseButton1Click:Connect(function()
    local ok = pcall(function()
        setclipboard(LINK_TO_COPY) -- works in most script executors; ignored in a normal Roblox client
    end)

    local originalText = copyBtn.Text
    copyBtn.Text = ok and "Copied!" or "Link: " .. LINK_TO_COPY
    task.delay(1.5, function()
        if copyBtn then
            copyBtn.Text = originalText
        end
    end)
end)

-- Check Key button: validate against VALID_KEYS table (replace with your own API check if needed)
checkBtn.MouseButton1Click:Connect(function()
    local enteredKey = keyBox.Text

    if enteredKey == "" then
        status.TextColor3 = Color3.fromRGB(255, 90, 90)
        status.Text = "Please enter a key."
        return
    end

    -- ---- Replace this block with your own key-check / API request if you have one ----
    local isValid = VALID_KEYS[enteredKey] == true
    -- -----------------------------------------------------------------------------------

    if isValid then
        status.TextColor3 = Color3.fromRGB(90, 255, 130)
        status.Text = "Key accepted! Loading Kixy HUB..."

        task.wait(1)
        screenGui:Destroy()

        -- ============================
        -- PUT YOUR MAIN HUB / SCRIPT LOAD CODE HERE
        -- e.g. loadstring(game:HttpGet("YOUR_MAIN_SCRIPT_URL"))()
        -- ============================
    else
        status.TextColor3 = Color3.fromRGB(255, 90, 90)
        status.Text = "Invalid key. Try again."
    end
end)

-- Allow pressing Enter in the key box to trigger Check Key
keyBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        checkBtn.MouseButton1Click:Wait()
    end
end)
