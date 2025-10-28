-- evade-auto-farm.lua
print("🤖 EVADE AUTO FARM LOADED!")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- Hiển thị thông báo
game:GetService("StarterGui"):SetCore("SendNotification",{
    Title = "EVADE FARM",
    Text = "Script by " .. player.Name,
    Duration = 5
})

-- Tạo GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AutoFarmGUI"
screenGui.Parent = player.PlayerGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 250, 0, 120)
mainFrame.Position = UDim2.new(0, 10, 0, 10)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.Parent = screenGui

-- Tiêu đề
local title = Instance.new("TextLabel")
title.Text = "EVADE AUTO FARM"
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Parent = mainFrame

-- Nút điều khiển
local toggleBtn = Instance.new("TextButton")
toggleBtn.Text = "BẬT AUTO FARM"
toggleBtn.Size = UDim2.new(0.9, 0, 0, 40)
toggleBtn.Position = UDim2.new(0.05, 0, 0.3, 0)
toggleBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
toggleBtn.TextColor3 = Color3.white
toggleBtn.Parent = mainFrame

-- Trạng thái
local statusLabel = Instance.new("TextLabel")
statusLabel.Text = "Status: OFF"
statusLabel.Size = UDim2.new(0.9, 0, 0, 25)
statusLabel.Position = UDim2.new(0.05, 0, 0.75, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
statusLabel.Parent = mainFrame

-- Biến điều khiển
local autoFarmEnabled = false
local orbsCollected = 0

-- Auto Farm Logic
local function autoFarm()
    if not autoFarmEnabled then return end
    
    local character = player.Character
    if not character then return end
    
    local humanoid = character:FindFirstChild("Humanoid")
    local rootPart = character:FindFirstChild("HumanoidRootPart")
    
    if humanoid and rootPart then
        -- Tìm orbs
        for _, obj in pairs(workspace:GetChildren()) do
            if obj:IsA("Part") and obj.Name:lower():find("orb") then
                local distance = (rootPart.Position - obj.Position).Magnitude
                if distance < 15 then
                    -- Di chuyển đến orb
                    rootPart.CFrame = obj.CFrame
                    orbsCollected = orbsCollected + 1
                    statusLabel.Text = "Orbs: " .. orbsCollected
                    break
                end
            end
        end
        
        -- Tránh vật cản
        if math.random(1, 30) == 1 then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end

-- Xử lý nút bấm
toggleBtn.MouseButton1Click:Connect(function()
    autoFarmEnabled = not autoFarmEnabled
    
    if autoFarmEnabled then
        toggleBtn.Text = "TẮT AUTO FARM"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
        statusLabel.Text = "Status: ĐANG FARM..."
        statusLabel.TextColor3 = Color3.fromRGB(50, 255, 50)
    else
        toggleBtn.Text = "BẬT AUTO FARM"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
        statusLabel.Text = "Status: OFF"
        statusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    end
end)

-- Chạy auto farm
RunService.Heartbeat:Connect(autoFarm)

print("✅ Evade Auto Farm ready! Press the button to start.")
