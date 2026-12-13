local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- ==========================================
-- НАСТРОЙКИ
-- ==========================================
local WORKINK_LINK = "https://work.ink/3eIT/f3fa51b7-741f-4429-a2ec-742bf704dc48"
local SAVE_FILE_NAME = "workink_saved_key.txt" -- Файл для автосохранения ключа

local function MAIN_SCRIPT()
    -- СЮДА ВСТАВЬТЕ ВАШ ОСНОВНОЙ СКРИПТ
    print("Доступ разрешен! Основной скрипт успешно запущен.")
end
-- ==========================================

-- Универсальная функция HTTP-запросов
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

-- Проверка ключа через официальный API Work.ink v2
local function verifyKey(token)
    if not token or token == "" then return false end
    
    -- Очистка от пробелов и переносов строк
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

-- Проверка сохраненного ключа при запуске (если эксплойт поддерживает файлы)
if isfile and readfile and isfile(SAVE_FILE_NAME) then
    local savedKey = readfile(SAVE_FILE_NAME)
    if verifyKey(savedKey) then
        MAIN_SCRIPT()
        return
    end
end

-- Создание графического интерфейса (GUI)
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
Frame.Draggable = true -- Окно можно перетаскивать мышкой
Frame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundTransparency = 1
Title.Text = "Система ключей | Work.ink"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 17
Title.Parent = Frame

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0.86, 0, 0, 38)
KeyBox.Position = UDim2.new(0.07, 0, 0.28, 0)
KeyBox.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.PlaceholderText = "Вставьте полученный ключ..."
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
CheckBtn.Text = "Проверить"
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
GetKeyBtn.Text = "Получить ключ"
GetKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
GetKeyBtn.Font = Enum.Font.GothamBold
GetKeyBtn.TextSize = 14
GetKeyBtn.Parent = Frame

local GetCorner = Instance.new("UICorner")
GetCorner.CornerRadius = UDim.new(0, 6)
GetCorner.Parent = GetKeyBtn

-- Копирование вашей ссылки в буфер обмена
GetKeyBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(WORKINK_LINK)
        GetKeyBtn.Text = "Скопировано!"
        task.wait(2)
        GetKeyBtn.Text = "Получить ключ"
    else
        KeyBox.Text = WORKINK_LINK
    end
end)

-- Проверка введенного ключа
CheckBtn.MouseButton1Click:Connect(function()
    local enteredKey = KeyBox.Text
    CheckBtn.Text = "Проверка..."
    
    if verifyKey(enteredKey) then
        CheckBtn.Text = "Успешно!"
        CheckBtn.BackgroundColor3 = Color3.fromRGB(39, 174, 96)
        
        -- Сохраняем рабочий ключ в файл
        if writefile then
            writefile(SAVE_FILE_NAME, enteredKey:gsub("%s+", ""))
        end
        
        task.wait(0.8)
        ScreenGui:Destroy()
        MAIN_SCRIPT()
    else
        CheckBtn.Text = "Неверный ключ"
        CheckBtn.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
        task.wait(2)
        CheckBtn.Text = "Проверить"
        CheckBtn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
    end
end)
