local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")

local originalDescription = Humanoid:GetAppliedDescription()

local function setScale(multiplier)
	local desc = Humanoid:GetAppliedDescription()
	desc.HeightScale = multiplier
	desc.WidthScale = multiplier
	desc.DepthScale = multiplier
	desc.HeadScale = multiplier
	Humanoid:ApplyDescription(desc)
end

local screenGui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
screenGui.ResetOnSpawn = false

local frame = Instance.new("Frame", screenGui)
frame.Size = UDim2.new(0, 250, 0, 250)
frame.Position = UDim2.new(0.35, 0, 0.1, 0)
frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
frame.Active = true
frame.Draggable = true
frame.BorderSizePixel = 0

local mainTitle = Instance.new("TextLabel", frame)
mainTitle.Size = UDim2.new(1, 0, 0, 40)
mainTitle.BackgroundTransparency = 1
mainTitle.Text = "KING BERLIAN 👑"
mainTitle.TextColor3 = Color3.fromRGB(0, 170, 255)
mainTitle.Font = Enum.Font.SourceSansBold
mainTitle.TextSize = 28
mainTitle.TextStrokeTransparency = 0.2
mainTitle.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)

local subTitle = Instance.new("TextLabel", frame)
subTitle.Size = UDim2.new(1, 0, 0, 30)
subTitle.Position = UDim2.new(0, 0, 0, 40)
subTitle.BackgroundTransparency = 1
subTitle.Text = "👹 Giant Scale Panel"
subTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
subTitle.Font = Enum.Font.SourceSansBold
subTitle.TextSize = 20

local function createButton(text, posY, multiplier)
	local btn = Instance.new("TextButton", frame)
	btn.Size = UDim2.new(1, -20, 0, 30)
	btn.Position = UDim2.new(0, 10, 0, posY)
	btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.SourceSansBold
	btn.TextSize = 18
	btn.MouseButton1Click:Connect(function()
		if multiplier then
			setScale(multiplier)
		else
			Humanoid:ApplyDescription(originalDescription)
		end
	end)
end

createButton("Normal (1x)", 80, nil)
createButton("x2", 115, 2)
createButton("x5", 150, 5)
createButton("x10", 185, 10)
createButton("x20", 220, 20)
