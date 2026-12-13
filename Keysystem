local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

-- === НАСТРОЙКИ ===
local ApiOrLinkId = "026d2087-da35-4cb1-8fed-8582af3da535"
local GetKeyLink = "https://work.ink" -- Замени на полную короткую ссылку для получения ключа
local KeyFileName = "Hub_SavedKey.txt"

-- Функция запуска твоего основного Hub-скрипта
local function LoadMainHub()
    print("Ключ подтвержден! Загрузка хаба...")
    -- ВСТАВЬ СЮДА КОД ТВОЕГО ХАБА (например: loadstring(game:HttpGet("..."))())
end

-- === ПРОВЕРКА КЛЮЧА ЧЕРЕЗ WORK.INK API ===
local function VerifyKey(key)
    if not key or key == "" then return false end
    key = key:gsub("%s+", "")
    
    local url = "https://work.ink" .. key
    local success, response = pcall(function()
        return game:HttpGet(url)
    end)

    if success and response then
        local decodeSuccess, data = pcall(function()
            return HttpService:JSONDecode(response)
        end)
        
        if decodeSuccess and type(data) == "table" and data.valid == true then
            -- Если это ID ссылки (linkId), сверяем его, чтобы не подходили ключи от других хабов
            if data.info and data.info.linkId and tostring(data.info.linkId) ~= ApiOrLinkId then
                return false
            end
            return true
        end
    end
    return false
end

-- === АВТОПРОВЕРКА СОХРАНЕННОГО КЛЮЧА ===
if isfile and readfile and isfile(KeyFileName) then
    local savedKey = readfile(KeyFileName)
    if VerifyKey(savedKey) then
        LoadMainHub()
        return
    end
end

-- === СОЗДАНИЕ ИНТЕРФЕЙСА ===
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MinimalWorkInkKeySystem"
ScreenGui.ResetOnSpawn = false
pcall(function() ScreenGui.Parent = CoreGui end)
if not ScreenGui.Parent then
    ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 350, 0, 230)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -115)
MainFrame.BackgroundColor3 = Color3.fromRGB(16, 16, 18)
MainFrame.BackgroundTransparency = 0.08
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 6)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(45, 45, 50)
MainStroke.Thickness = 1
MainStroke.Parent = MainFrame

-- Кнопка закрытия X
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -32, 0, 4)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(140, 155, 175)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.Parent = MainFrame
CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Заголовок "Key System"
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Position = UDim2.new(0, 0, 0, 14)
Title.BackgroundTransparency = 1
Title.Text = "Key System"
Title.TextColor3 = Color3.fromRGB(240, 240, 240)
Title.Font = Enum.Font.GothamMedium
Title.TextSize = 20
Title.Parent = MainFrame

-- Подзаголовок "Enter Key To Access The Script"
local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -20, 0, 20)
Subtitle.Position = UDim2.new(0, 10, 0, 52)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "Enter Key To Access The Script"
Subtitle.TextColor3 = Color3.fromRGB(185, 185, 190)
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextSize = 13
Subtitle.Parent = MainFrame

-- Поле ввода "Enter Key..."
local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0.84, 0, 0, 48)
KeyBox.Position = UDim2.new(0.08, 0, 0, 92)
KeyBox.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
KeyBox.BackgroundTransparency = 0.2
KeyBox.TextColor3 = Color3.fromRGB(235, 235, 235)
KeyBox.PlaceholderColor3 = Color3.fromRGB(160, 160, 165)
KeyBox.PlaceholderText = "Enter Key..."
KeyBox.Text = ""
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextSize = 16
KeyBox.ClearTextOnFocus = false
KeyBox.Parent = MainFrame

local BoxCorner = Instance.new("UICorner")
BoxCorner.CornerRadius = UDim.new(0, 4)
BoxCorner.Parent = KeyBox

-- Левая кнопка "Get Key"
local GetKeyBtn = Instance.new("TextButton")
GetKeyBtn.Size = UDim2.new(0.39, 0, 0, 38)
GetKeyBtn.Position = UDim2.new(0.08, 0, 0, 164)
GetKeyBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
GetKeyBtn.BackgroundTransparency = 0.2
GetKeyBtn.TextColor3 = Color3.fromRGB(210, 210, 215)
GetKeyBtn.Text = "Get Key"
GetKeyBtn.Font = Enum.Font.Gotham
GetKeyBtn.TextSize = 15
GetKeyBtn.Parent = MainFrame

local GetKeyCorner = Instance.new("UICorner")
GetKeyCorner.CornerRadius = UDim.new(0, 4)
GetKeyCorner.Parent = GetKeyBtn

-- Правая кнопка "Check Key"
local CheckBtn = Instance.new("TextButton")
CheckBtn.Size = UDim2.new(0.39, 0, 0, 38)
CheckBtn.Position = UDim2.new(0.53, 0, 0, 164)
CheckBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
CheckBtn.BackgroundTransparency = 0.2
CheckBtn.TextColor3 = Color3.fromRGB(210, 210, 215)
CheckBtn.Text = "Check Key"
CheckBtn.Font = Enum.Font.Gotham
CheckBtn.TextSize = 15
CheckBtn.Parent = MainFrame

local CheckCorner = Instance.new("UICorner")
CheckCorner.CornerRadius = UDim.new(0, 4)
CheckCorner.Parent = CheckBtn

-- === ЛОГИКА КНОПОК ===
GetKeyBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(GetKeyLink)
        GetKeyBtn.Text = "Copied!"
        task.wait(1.5)
        GetKeyBtn.Text = "Get Key"
    else
        Subtitle.Text = GetKeyLink
    end
end)

local isChecking = false
CheckBtn.MouseButton1Click:Connect(function()
    if isChecking then return end
    isChecking = true
    
    CheckBtn.Text = "Checking..."
    local enteredKey = KeyBox.Text
    
    task.spawn(function()
        if VerifyKey(enteredKey) then
            CheckBtn.Text = "Valid!"
            CheckBtn.TextColor3 = Color3.fromRGB(110, 230, 110)
            
            if writefile then
                writefile(KeyFileName, enteredKey:gsub("%s+", ""))
            end
            
            task.wait(0.6)
            ScreenGui:Destroy()
            LoadMainHub()
        else
            CheckBtn.Text = "Invalid Key"
            CheckBtn.TextColor3 = Color3.fromRGB(235, 95, 95)
            task.wait(1.5)
            CheckBtn.Text = "Check Key"
            CheckBtn.TextColor3 = Color3.fromRGB(210, 210, 215)
            isChecking = false
        end
    end)
end)
