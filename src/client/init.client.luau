local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local screenGui = playerGui:WaitForChild("ScreenGui")
local outerFrame = screenGui:WaitForChild("Frame")
local innerFrame = outerFrame:WaitForChild("Frame")
local imageButton = innerFrame:WaitForChild("ImageButton")

local uiScale = imageButton:FindFirstChildOfClass("UIScale")
if not uiScale then
	uiScale = Instance.new("UIScale")
	uiScale.Scale = 1
	uiScale.Parent = imageButton
end

local hoverScale = 1.07
local clickScale = 0.93

local tweenIn = TweenService:Create(uiScale, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
	Scale = hoverScale,
})
local tweenOut = TweenService:Create(uiScale, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
	Scale = 1,
})
local tweenClick = TweenService:Create(uiScale, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
	Scale = clickScale,
})
local tweenBackToHover = TweenService:Create(uiScale, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
	Scale = hoverScale,
})

imageButton.MouseEnter:Connect(function()
	tweenOut:Cancel()
	tweenClick:Cancel()
	tweenIn:Play()
end)

imageButton.MouseLeave:Connect(function()
	tweenIn:Cancel()
	tweenClick:Cancel()
	tweenBackToHover:Cancel()
	tweenOut:Play()
end)

imageButton.MouseButton1Down:Connect(function()
	tweenIn:Cancel()
	tweenOut:Cancel()
	tweenBackToHover:Cancel()
	tweenClick:Play()
end)

imageButton.MouseButton1Up:Connect(function()
	if imageButton:IsDescendantOf(playerGui) then
		tweenClick:Cancel()
		tweenBackToHover:Play()
	end
end)
