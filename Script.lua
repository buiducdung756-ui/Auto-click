-- ==========================================
-- 1. THÔNG BÁO KHỞI TẠO
-- ==========================================
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "Auto Clicker Pro";
    Text = "Khởi tạo bởi: ducdung";
    Icon = "rbxassetid://4483345998";
    Duration = 5;
})

-- ==========================================
-- 2. KHAI BÁO DỊCH VỤ
-- ==========================================
local UIS = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- ==========================================
-- 3. GIAO DIỆN CHÍNH (CÂN ĐỐI + FIX ẢNH)
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DungAutoClicker_Final_Fix"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

local clicking = false
local locked = false
local cps = 10

-- BẢNG CHÍNH (Nền ảnh con chuột)
local MainPanel = Instance.new("ImageLabel")
MainPanel.Size = UDim2.new(0, 160, 0, 230)
MainPanel.Position = UDim2.new(0.5, -80, 0.5, -115)
MainPanel.BackgroundColor3 = Color3.fromRGB(20, 20, 20) -- Nền tối hỗ trợ ảnh
-- Sử dụng định dạng rbxassetid chuẩn để tải ảnh nhanh hơn
MainPanel.Image = "rbxassetid://132711681900135" 
MainPanel.ImageTransparency = 0.2
MainPanel.ScaleType = Enum.ScaleType.Stretch
MainPanel.Active = true
MainPanel.Parent = ScreenGui
Instance.new("UICorner", MainPanel).CornerRadius = UDim.new(0, 12)

-- VIỀN XANH
local MainStroke = Instance.new("UIStroke", MainPanel)
MainStroke.Thickness = 2.5
MainStroke.Color = Color3.fromRGB(0, 200, 255)

-- TIÊU ĐỀ
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Text = "AUTO CLICKER"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.BackgroundTransparency = 1
Title.Parent = MainPanel

-- NÚT CLICK TRÒN
local ClickBtn = Instance.new("TextButton")
ClickBtn.Size = UDim2.new(0, 70, 0, 70)
ClickBtn.Position = UDim2.new(0.5, -35, 0.15, 5)
ClickBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
ClickBtn.Text = "OFF"
ClickBtn.TextColor3 = Color3.new(1, 1, 1)
ClickBtn.Font = Enum.Font.GothamBold
ClickBtn.Parent = MainPanel
Instance.new("UICorner", ClickBtn).CornerRadius = UDim.new(1, 0)

-- NÚT KHÓA/MỞ KHÓA VỊ TRÍ
local LockBtn = Instance.new("TextButton")
LockBtn.Size = UDim2.new(0, 120, 0, 22)
LockBtn.Position = UDim2.new(0.5, -60, 0.52, 0)
LockBtn.Text = "Mở Khóa Di Chuyển"
LockBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
LockBtn.BackgroundTransparency = 0.3
LockBtn.TextColor3 = Color3.new(1, 1, 1)
LockBtn.Font = Enum.Font.Gotham
LockBtn.TextSize = 10
LockBtn.Parent = MainPanel
Instance.new("UICorner", LockBtn)

-- THANH TRƯỢT CPS
local SliderFrame = Instance.new("Frame", MainPanel)
SliderFrame.Size = UDim2.new(0, 120, 0, 6)
SliderFrame.Position = UDim2.new(0.5, -60, 0.75, 0)
SliderFrame.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
Instance.new("UICorner", SliderFrame)

local SliderBtn = Instance.new("TextButton", SliderFrame)
SliderBtn.Size = UDim2.new(0, 18, 0, 18)
SliderBtn.Position = UDim2.new(0.1, -9, -1, 0)
SliderBtn.BackgroundColor3 = Color3.new(1, 1, 1)
SliderBtn.Text = ""
Instance.new("UICorner", SliderBtn).CornerRadius = UDim.new(1, 0)

local CPSLabel = Instance.new("TextLabel", SliderFrame)
CPSLabel.Size = UDim2.new(1, 0, 0, 20)
CPSLabel.Position = UDim2.new(0, 0, -2, 0)
CPSLabel.Text = "10 CPS"
CPSLabel.TextColor3 = Color3.new(1, 1, 1)
CPSLabel.Font = Enum.Font.GothamBold
CPSLabel.BackgroundTransparency = 1

-- CHỮ BY:DUCDUNG CẦU VỒNG
local Credits = Instance.new("TextLabel")
Credits.Size = UDim2.new(1, 0, 0, 25)
Credits.Position = UDim2.new(0, 0, 1, -25)
Credits.Text = "by:ducdung"
Credits.BackgroundTransparency = 1
Credits.Font = Enum.Font.GothamBold
Credits.TextSize = 14
Credits.Parent = MainPanel

-- ==========================================
-- 4. LOGIC XỬ LÝ (Full Features)
-- ==========================================

-- Di chuyển bảng & Khóa
local dragging, dragStart, startPos
MainPanel.InputBegan:Connect(function(input)
    if not locked and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1) then
        dragging = true
        dragStart = input.Position
        startPos = MainPanel.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - dragStart
        MainPanel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

LockBtn.MouseButton1Click:Connect(function()
    locked = not locked
    LockBtn.Text = locked and "Đã Khóa Vị Trí" or "Mở Khóa Di Chuyển"
    LockBtn.BackgroundColor3 = locked and Color3.fromRGB(150, 0, 0) or Color3.fromRGB(50, 50, 50)
end)

-- Hiệu ứng cầu vồng
task.spawn(function()
    local hue = 0
    while task.wait() do
        hue = hue + 1/255
        if hue > 1 then hue = 0 end
        Credits.TextColor3 = Color3.fromHSV(hue, 0.8, 1)
    end
end)

-- Auto Click Core
ClickBtn.MouseButton1Click:Connect(function()
    clicking = not clicking
    ClickBtn.Text = clicking and "ON" or "OFF"
    ClickBtn.BackgroundColor3 = clicking and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(255, 60, 60)
end)

task.spawn(function()
    while true do
        if clicking then
            VirtualUser:CaptureController()
            VirtualUser:ClickButton1(Vector2.new(0, 0))
            task.wait(1/cps)
        else
            task.wait(0.1)
        end
    end
end)

-- Slider CPS Logic
local draggingSlider = false
SliderBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingSlider = true
    end
end)

UIS.InputChanged:Connect(function(input)
    if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local pos = math.clamp((input.Position.X - SliderFrame.AbsolutePosition.X) / SliderFrame.AbsoluteSize.X, 0, 1)
        SliderBtn.Position = UDim2.new(pos, -9, -1, 0)
        cps = math.floor(pos * 99) + 1
        CPSLabel.Text = cps .. " CPS"
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingSlider = false
    end
end)

-- Anti-AFK
LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new(0,0))
end)
