-- LocalScript in StarterGui
local player = game.Players.LocalPlayer

-- Create GUI
local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local leaveButton = Instance.new("TextButton")
leaveButton.Size = UDim2.new(0, 80, 0, 80) -- Mobile finger size
leaveButton.Position = UDim2.new(1, -90, 1, -90) -- bottom-right
leaveButton.Text = "🚪"
leaveButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
leaveButton.TextScaled = true
leaveButton.TextColor3 = Color3.fromRGB(255, 255, 255)
leaveButton.Parent = screenGui

-- Make it draggable
local dragging = false
local dragStart, startPos
local UIS = game:GetService("UserInputService")

local function update(input)
	if dragging then
		local delta = input.Position - dragStart
		leaveButton.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end

leaveButton.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = leaveButton.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

UIS.TouchMoved:Connect(update)

-- Leave when tapped
leaveButton.MouseButton1Click:Connect(function()
	player:Kick("You have left the game.")
end)
