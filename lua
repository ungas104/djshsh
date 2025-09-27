-- LocalScript (place inside StarterPlayerScripts or StarterGui)

local LOADING_TIME = 240 -- total time in seconds (4 minutes)
local FREEZE_AT_PERCENT = 99 -- freeze progress at this percent
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- GUI setup
local loadingGui = Instance.new("ScreenGui")
loadingGui.Name = "FakeLoadingScreen"
loadingGui.ResetOnSpawn = false
loadingGui.IgnoreGuiInset = true
loadingGui.Parent = playerGui

-- Background
local background = Instance.new("Frame")
background.Size = UDim2.new(1, 0, 1, 0)
background.BackgroundColor3 = Color3.new(0, 0, 0)
background.BorderSizePixel = 0
background.Parent = loadingGui

-- "Loading please wait" text
local loadingText = Instance.new("TextLabel")
loadingText.Size = UDim2.new(1, 0, 0.2, 0)
loadingText.Position = UDim2.new(0, 0, 0.3, 0)
loadingText.BackgroundTransparency = 1
loadingText.Text = "loading please wait"
loadingText.TextColor3 = Color3.new(1, 1, 1)
loadingText.TextScaled = true
loadingText.Font = Enum.Font.SourceSansBold
loadingText.Parent = background

-- Percentage counter
local percentText = Instance.new("TextLabel")
percentText.Size = UDim2.new(1, 0, 0.1, 0)
percentText.Position = UDim2.new(0, 0, 0.45, 0)
percentText.BackgroundTransparency = 1
percentText.Text = "0%"
percentText.TextColor3 = Color3.new(1, 1, 1)
percentText.TextScaled = true
percentText.Font = Enum.Font.SourceSans
percentText.Parent = background

-- Loading bar background
local barBackground = Instance.new("Frame")
barBackground.Size = UDim2.new(0.6, 0, 0.05, 0)
barBackground.Position = UDim2.new(0.2, 0, 0.6, 0)
barBackground.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
barBackground.BorderSizePixel = 0
barBackground.Parent = background

-- Loading bar fill
local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.Position = UDim2.new(0, 0, 0, 0)
barFill.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
barFill.BorderSizePixel = 0
barFill.Parent = barBackground

-- Input blocker
local blockInput = Instance.new("TextButton")
blockInput.Size = UDim2.new(1, 0, 1, 0)
blockInput.Position = UDim2.new(0, 0, 0, 0)
blockInput.BackgroundTransparency = 1
blockInput.Text = ""
blockInput.AutoButtonColor = false
blockInput.Parent = background

-- Animation
local RunService = game:GetService("RunService")
local startTime = tick()
local connection

connection = RunService.RenderStepped:Connect(function()
	local elapsed = tick() - startTime
	local progress = math.clamp(elapsed / LOADING_TIME, 0, 1)

	-- Calculate percent
	local targetPercent = math.floor(progress * 100)

	-- If past the freeze point, hold it at 99%
	if targetPercent >= FREEZE_AT_PERCENT then
		targetPercent = FREEZE_AT_PERCENT
		progress = FREEZE_AT_PERCENT / 100
	end

	-- Update GUI
	percentText.Text = targetPercent .. "%"
	barFill.Size = UDim2.new(progress, 0, 1, 0)

	-- After full time, remove GUI
	if elapsed >= LOADING_TIME then
		connection:Disconnect()
		loadingGui:Destroy()
	end
end)
