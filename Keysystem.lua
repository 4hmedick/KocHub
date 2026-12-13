local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- ==========================================
-- SETTINGS
-- ==========================================
local WORKINK_LINK = "https://work.ink/3eIT/f3fa51b7-741f-4429-a2ec-742bf704dc48"
local SAVE_FILE_NAME = "workink_saved_key.txt" -- File for auto-saving the key

local function MAIN_SCRIPT()
    -- PASTE YOUR MAIN SCRIPT HERE
    print("Access granted! Main script successfully launched.")
end
-- ==========================================

-- Universal HTTP request function
local function httpGet(url)
    local req = (syn and syn.request) or (http and http.request) or http_request or request
    if req then
        local response = req({
            Url = url,
            Method = "GET"
        })
        return response and response.Body
    else
        return game:HttpGet(url)
    end
end

-- Key verification via official Work.ink v2 API
local function verifyKey(token)
    if not token or token == "" then return false end
    
    -- Remove whitespace and newlines
    token = token:gsub("%s+", "")
    
    local url = "https://work.ink/_api/v2/token/isValid/" .. token
    local success, result = pcall(function()
        return httpGet(url)
    end)

    if success and result then
        local decodeOk, data = pcall(function()
            return HttpService:JSONDecode(result)
        end)
        
        if decodeOk and data and data.valid == true then
            return true
        end
    end
    
    return false
end

-- Check saved key on startup (if executor supports file system)
if isfile and readfile and isfile(SAVE_FILE_NAME) then
    local savedKey = readfile(SAVE_FILE_NAME)
    if verifyKey(savedKey) then
        MAIN_SCRIPT()
        return
    end
end

-- Create Graphical User Interface (GUI)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "WorkInkKeySystem"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 340, 0, 190)
Frame.Position = UDim2.new(0.5, -170, 0.5, -95)
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true -- Window can be dragged with the mouse
Frame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 0, 45)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Key System | Work.ink"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 17
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Frame

-- Close Button (X)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -36, 0, 8)
CloseBtn.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.Parent = Frame

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0.86, 0, 0, 38)
KeyBox.Position = UDim2.new(0.07, 0, 0.28, 0)
KeyBox.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.PlaceholderText = "Paste your key here..."
KeyBox.Text = ""
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextSize = 14
KeyBox.ClearTextOnFocus = false
KeyBox.Parent = Frame

local BoxCorner = Instance.new("UICorner")
BoxCorner.CornerRadius = UDim.new(0, 6)
BoxCorner.Parent = KeyBox

local CheckBtn = Instance.new("TextButton")
CheckBtn.Size = UDim2.new(0.41, 0, 0, 38)
CheckBtn.Position = UDim2.new(0.07, 0, 0.62, 0)
CheckBtn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
CheckBtn.Text = "Verify"
CheckBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CheckBtn.Font = Enum.Font.GothamBold
CheckBtn.TextSize = 14
CheckBtn.Parent = Frame

local CheckCorner = Instance.new("UICorner")
CheckCorner.CornerRadius = UDim.new(0, 6)
CheckCorner.Parent = CheckBtn

local GetKeyBtn = Instance.new("TextButton")
GetKeyBtn.Size = UDim2.new(0.41, 0, 0, 38)
GetKeyBtn.Position = UDim2.new(0.52, 0, 0.62, 0)
GetKeyBtn.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
GetKeyBtn.Text = "Get Key"
GetKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
GetKeyBtn.Font = Enum.Font.GothamBold
GetKeyBtn.TextSize = 14
GetKeyBtn.Parent = Frame

local GetCorner = Instance.new("UICorner")
GetCorner.CornerRadius = UDim.new(0, 6)
GetCorner.Parent = GetKeyBtn

-- Confirmation Overlay & Dialog
local ConfirmOverlay = Instance.new("Frame")
ConfirmOverlay.Size = UDim2.new(1, 0, 1, 0)
ConfirmOverlay.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
ConfirmOverlay.BackgroundTransparency = 0.2
ConfirmOverlay.Visible = false
ConfirmOverlay.ZIndex = 5
ConfirmOverlay.Parent = Frame

local OverlayCorner = Instance.new("UICorner")
OverlayCorner.CornerRadius = UDim.new(0, 8)
OverlayCorner.Parent = ConfirmOverlay

local ConfirmBox = Instance.new("Frame")
ConfirmBox.Size = UDim2.new(0.84, 0, 0, 120)
ConfirmBox.Position = UDim2.new(0.08, 0, 0.5, -60)
ConfirmBox.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
ConfirmBox.ZIndex = 6
ConfirmBox.Parent = ConfirmOverlay

local ConfirmBoxCorner = Instance.new("UICorner")
ConfirmBoxCorner.CornerRadius = UDim.new(0, 8)
ConfirmBoxCorner.Parent = ConfirmBox

local ConfirmText = Instance.new("TextLabel")
ConfirmText.Size = UDim2.new(1, -20, 0, 55)
ConfirmText.Position = UDim2.new(0, 10, 0, 8)
ConfirmText.BackgroundTransparency = 1
ConfirmText.Text = "Are you sure you want to close?"
ConfirmText.TextColor3 = Color3.fromRGB(255, 255, 255)
ConfirmText.Font = Enum.Font.GothamBold
ConfirmText.TextSize = 14
ConfirmText.TextWrapped = true
ConfirmText.ZIndex = 7
ConfirmText.Parent = ConfirmBox

local YesBtn = Instance.new("TextButton")
YesBtn.Size = UDim2.new(0.42, 0, 0, 34)
YesBtn.Position = UDim2.new(0.06, 0, 0, 72)
YesBtn.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
YesBtn.Text = "Yes"
YesBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
YesBtn.Font = Enum.Font.GothamBold
YesBtn.TextSize = 14
YesBtn.ZIndex = 7
YesBtn.Parent = ConfirmBox

local YesCorner = Instance.new("UICorner")
YesCorner.CornerRadius = UDim.new(0, 6)
YesCorner.Parent = YesBtn

local NoBtn = Instance.new("TextButton")
NoBtn.Size = UDim2.new(0.42, 0, 0, 34)
NoBtn.Position = UDim2.new(0.52, 0, 0, 72)
NoBtn.BackgroundColor3 = Color3.fromRGB(90, 90, 100)
NoBtn.Text = "No"
NoBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
NoBtn.Font = Enum.Font.GothamBold
NoBtn.TextSize = 14
NoBtn.ZIndex = 7
NoBtn.Parent = ConfirmBox

local NoCorner = Instance.new("UICorner")
NoCorner.CornerRadius = UDim.new(0, 6)
NoCorner.Parent = NoBtn

-- Close & Confirmation Events
CloseBtn.MouseButton1Click:Connect(function()
    ConfirmOverlay.Visible = true
end)

YesBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

NoBtn.MouseButton1Click:Connect(function()
    ConfirmOverlay.Visible = false
end)

-- Copy your link to clipboard
GetKeyBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(WORKINK_LINK)
        GetKeyBtn.Text = "Copied!"
        task.wait(2)
        GetKeyBtn.Text = "Get Key"
    else
        KeyBox.Text = WORKINK_LINK
    end
end)

-- Verify entered key
CheckBtn.MouseButton1Click:Connect(function()
    local enteredKey = KeyBox.Text
    CheckBtn.Text = "Checking..."
    
    if verifyKey(enteredKey) then
        CheckBtn.Text = "Success!"
        CheckBtn.BackgroundColor3 = Color3.fromRGB(39, 174, 96)
        
        -- Save working key to file
        if writefile then
            writefile(SAVE_FILE_NAME, enteredKey:gsub("%s+", ""))
        end
        
        task.wait(0.8)
        ScreenGui:Destroy()
        MAIN_SCRIPT()
    else
        CheckBtn.Text = "Invalid Key"
        CheckBtn.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
        task.wait(2)
        CheckBtn.Text = "Verify"
        CheckBtn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
    end
end)
