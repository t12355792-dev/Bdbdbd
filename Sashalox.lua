local hint = Instance.new("TextLabel")
hint.Size = UDim2.new(1, -32, 0, 20)
hint.Position = UDim2.new(0, 16, 1, -24)
hint.BackgroundTransparency = 1
hint.Text = "Tap ... to toggle"
hint.TextColor3 = Color3.fromRGB(150, 150, 160)
hint.Font = Enum.Font.Gotham
hint.TextSize = 12
hint.Parent = frame

-- Toggle
local function toggleMenu()
    frame.Visible = not frame.Visible
end

toggleButton.Activated:Connect(toggleMenu)

closeButton.Activated:Connect(function()
    frame.Visible = false
end)

-- Kill logic
local lastClick = 0
killButton.Activated:Connect(function()
    local now = os.clock()
    if now - lastClick < 0.3 then return end
    lastClick = now

    local character = player.Character
    if character then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid and humanoid.Health > 0 then
            humanoid.Health = 0
        end
    end

    frame.Visible = false
end)

-- PC hotkey M (on mobile simply ignored)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.M then
        toggleMenu()
    end
end)

-- Dragging (mobile touch + PC mouse)
local dragging = false
local dragStart
local startPos

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)