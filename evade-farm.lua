-- 🎮 EVADE AUTO FARM - SIMPLE VERSION
print("🤖 EVADE AUTO FARM LOADED!")

local player = game.Players.LocalPlayer

-- Tạo GUI
local gui = Instance.new("ScreenGui")
gui.Parent = player.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 250, 0, 120)
frame.Position = UDim2.new(0, 10, 0, 10)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.Parent = gui

local button = Instance.new("TextButton")
button.Text = "BẬT AUTO FARM 🚀"
button.Size = UDim2.new(0.9, 0, 0, 40)
button.Position = UDim2.new(0.05, 0, 0.1, 0)
button.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
button.TextColor3 = Color3.white
button.Parent = frame

local status = Instance.new("TextLabel")
status.Text = "Status: OFF | Orbs: 0"
status.Size = UDim2.new(0.9, 0, 0, 30)
status.Position = UDim2.new(0.05, 0, 0.6, 0)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.white
status.Parent = frame

-- Auto Farm
local enabled = false
local orbCount = 0

button.MouseButton1Click:Connect(function()
    enabled = not enabled
    if enabled then
        button.Text = "TẮT AUTO FARM 🛑"
        button.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        status.Text = "Status: FARMING... | Orbs: " .. orbCount
        status.TextColor3 = Color3.fromRGB(0, 255, 0)
    else
        button.Text = "BẬT AUTO FARM 🚀"
        button.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        status.Text = "Status: OFF | Orbs: " .. orbCount
        status.TextColor3 = Color3.white
    end
end)

-- Main loop
game:GetService("RunService").Heartbeat:Connect(function()
    if enabled and player.Character then
        local char = player.Character
        local root = char.HumanoidRootPart
        
        -- Tìm và collect orbs
        for _, obj in pairs(workspace:GetChildren()) do
            if obj:IsA("Part") and (string.find(obj.Name:lower(), "orb") or string.find(obj.Name:lower(), "coin")) then
                local distance = (root.Position - obj.Position).Magnitude
                if distance < 20 then
                    root.CFrame = obj.CFrame
                    orbCount = orbCount + 1
                    status.Text = "Status: FARMING... | Orbs: " .. orbCount
                    break
                end
            end
        end
        
        -- Auto jump to avoid obstacles
        if math.random(1, 25) == 1 then
            char.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- Notification
game:GetService("StarterGui"):SetCore("SendNotification",{
    Title = "EVADE AUTO FARM",
    Text = "Đã tải thành công! Click nút để bắt đầu.",
    Duration = 5
})

print("✅ Script ready! Click the button to start farming!")
