-- ==========================================
-- CHANBOMAYDE FRAMEWORK (GRAVITY STYLE)
-- Author: fdf455263-glitch
-- ==========================================

local Config = {
    Name    = "chanbomayde",
    Version = "1.0.0",
    Author  = "fdf455263-glitch",
    Key     = "chanbataone", 
    Theme   = "Ocean",       
}

local function log(msg)
    print("[" .. Config.Name .. "] " .. tostring(msg))
end

local function checkKey(input)
    if input == Config.Key then
        log("✅ Key hop le! Chao mung den voi " .. Config.Name)
        return true
    else
        log("❌ Key khong hop le!")
        return false
    end
end

local function createUI()
    local ok, Rayfield = pcall(function()
        return loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
    end)

    if not ok or not Rayfield then
        log("❌ Khong the tai Rayfield UI. Vui long kiem tra mang.")
        return
    end

    _G.chanbomaydeWindow = Rayfield:CreateWindow({
        Name = Config.Name .. " v" .. Config.Version,
        LoadingTitle = "Dang tai " .. Config.Name .. "...",
        LoadingSubtitle = "by " .. Config.Author,
        Theme = Config.Theme,
        ConfigurationSaving = { Enabled = false },
        KeySystem = false,
    })

    -- TAB KEY
    local KeyTab = _G.chanbomaydeWindow:CreateTab("🔑 Key", nil)
    KeyTab:CreateSection("Xac thuc")
    KeyTab:CreateLabel("Nhap key de su dung script.")
    
    local keyInput = ""
    KeyTab:CreateInput({
        Name = "Nhap Key",
        PlaceholderText = "Nhap key tai day...",
        RemoveTextAfterFocusLost = false,
        Callback = function(text) keyInput = text end,
    })
    KeyTab:CreateButton({
        Name = "Xac nhan",
        Callback = function()
            if checkKey(keyInput) then
                KeyTab:CreateLabel("✅ Ok luôn con trai!")
            else
                KeyTab:CreateLabel("❌ ĐM THK NGU")
            end
        end,
    })

    -- TAB MAIN
    local MainTab = _G.chanbomaydeWindow:CreateTab("🏠 Trang chinh", nil)
    MainTab:CreateSection("Thong tin")
    MainTab:CreateLabel("Phien ban: " .. Config.Version)
    MainTab:CreateLabel("Tac gia: " .. Config.Author)

    MainTab:CreateSection("Chuc nang")
    MainTab:CreateButton({
        Name = "In log kiem tra",
        Callback = function() log("Nut kiem tra hoat dong!") end,
    })

    -- TAB KIRITO
    local SkinTab = _G.chanbomaydeWindow:CreateTab("⚔️ Kirito", nil)
    SkinTab:CreateSection("Nhan vat Anime")
    SkinTab:CreateParagraph({ Title = "Kirito (SAO)", Content = "Black Swordsman" })
    SkinTab:CreateImage({
        Image = "rbxassetid://13096621289", 
        ScaleType = Enum.ScaleType.Fit,
        Height = 200, 
    })
end
-- ==========================================
-- LOGO HOA ANH ĐÀO (BẢN FIX LỖI MOBILE)
-- ==========================================
local function createLogo()
    local player = game:GetService("Players").LocalPlayer
    local playerGui = player:WaitForChild("PlayerGui")
    local UserInputService = game:GetService("UserInputService")

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "chanbomaydeLogo"
    screenGui.ResetOnSpawn = false
    screenGui.DisplayOrder = 999999 -- Đảm bảo luôn nằm trên cùng
    screenGui.IgnoreGuiInset = true
    screenGui.Parent = playerGui

    local logoButton = Instance.new("TextButton")
    logoButton.Size = UDim2.new(0, 55, 0, 55)
    logoButton.Position = UDim2.new(0, 20, 0, 80) -- Dời xuống một chút để không đè nút Roblox
    logoButton.BackgroundColor3 = Color3.fromRGB(255, 182, 193)
    logoButton.BackgroundTransparency = 0.2
    logoButton.Text = "C"
    logoButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    logoButton.TextSize = 35
    logoButton.Font = Enum.Font.GothamBold
    logoButton.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = logoButton

    local flower = Instance.new("TextLabel")
    flower.Size = UDim2.new(1, 0, 1, 0)
    flower.BackgroundTransparency = 1
    flower.Text = "🌸"
    flower.TextSize = 40
    flower.TextTransparency = 0.4
    flower.Parent = logoButton

    -- Logic Kéo Thả (Fix cho mobile)
    local dragging = false
    local dragStart
    local startPos

    logoButton.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = logoButton.Position
            
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            logoButton.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    -- Logic Bấm Ẩn/Hiện Menu
    logoButton.MouseButton1Click:Connect(function()
        if _G.chanbomaydeWindow then
            _G.chanbomaydeWindow:Toggle()
        end
    end)
    
    print("[chanbomayde] Logo da duoc tao thanh cong!")
end

    -- Logic Bấm để Ẩn/Hiện Menu (Toggle)
    local isMenuOpen = true
    logoButton.MouseButton1Click:Connect(function()
        isMenuOpen = not isMenuOpen
        if _G.chanbomaydeWindow then
            _G.chanbomaydeWindow:Toggle()
        end
        
        -- Đổi màu để biết menu đang bật hay tắt
        if isMenuOpen then
            logoButton.BackgroundColor3 = Color3.fromRGB(255, 182, 193) -- Hồng phấn (Menu Bật)
        else
            logoButton.BackgroundColor3 = Color3.fromRGB(255, 105, 180) -- Hồng đậm (Menu Tắt)
        end
    end)
end

local function main()
    log("Khoi dong " .. Config.Name .. "...")

    createUI()
    createLogo()
end

task.spawn(main)
