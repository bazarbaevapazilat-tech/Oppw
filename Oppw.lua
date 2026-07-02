-- [[ OPPO FIND X9 ULTRA — COLOROS 16 (MOBILE SAFE EDITION) ]]
-- [[ Полностью очищенный код для мобильных экзекьюторов ]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")
local camera = workspace.CurrentCamera

local BASE_FOV = 70
local MAX_ZOOM = 120
local LENS_MODULES = {1, 2.5, 5, 10, 60, 120}

-- Отправляем уведомление об успешном запуске
pcall(function()
	StarterGui:SetCore("SendNotification", {
		Title = "ColorOS 16",
		Text = "Интерфейс OPPO успешно загружен!",
		Duration = 3
	})
end)

-- Безопасная инжекция только в PlayerGui
local player = Players.LocalPlayer
local targetCore = player:WaitForChild("PlayerGui")

for _, oldUi in pairs(targetCore:GetChildren()) do
	if oldUi.Name == "OppoVirtualPhoneGui" then oldUi:Destroy() end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "OppoVirtualPhoneGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = targetCore

-- [1] КНОПКА ОТКРЫТИЯ ТЕЛЕФОНА
local PhoneToggleButton = Instance.new("TextButton")
PhoneToggleButton.Size = UDim2.new(0, 50, 0, 50)
PhoneToggleButton.Position = UDim2.new(0.02, 0, 0.5, -25)
PhoneToggleButton.BackgroundColor3 = Color3.fromRGB(20, 21, 24)
PhoneToggleButton.Text = "OPPO"
PhoneToggleButton.Font = Enum.Font.GothamBold
PhoneToggleButton.TextColor3 = Color3.fromRGB(255, 140, 0)
PhoneToggleButton.TextSize = 12
PhoneToggleButton.Parent = ScreenGui
Instance.new("UICorner", PhoneToggleButton).CornerRadius = UDim.new(0, 12)
local BtnStroke = Instance.new("UIStroke")
BtnStroke.Color = Color3.fromRGB(255, 140, 0)
BtnStroke.Thickness = 2
BtnStroke.Parent = PhoneToggleButton

-- [2] КОРПУС СМАРТФОНА
local PhoneFrame = Instance.new("Frame")
PhoneFrame.Size = UDim2.new(0, 290, 0, 580)
PhoneFrame.AnchorPoint = Vector2.new(1, 0.5)
PhoneFrame.Position = UDim2.new(1.5, 0, 0.5, 0) -- Спрятан за экраном при старте
PhoneFrame.BackgroundColor3 = Color3.fromRGB(10, 11, 14)
PhoneFrame.BorderSizePixel = 0
PhoneFrame.ClipsDescendants = true
PhoneFrame.Parent = ScreenGui

Instance.new("UICorner", PhoneFrame).CornerRadius = UDim.new(0, 36)
local PhoneStroke = Instance.new("UIStroke")
PhoneStroke.Color = Color3.fromRGB(45, 48, 52)
PhoneStroke.Thickness = 4
PhoneStroke.Parent = PhoneFrame

local Wallpaper = Instance.new("Frame")
Wallpaper.Size = UDim2.new(1, 0, 1, 0)
Wallpaper.BorderSizePixel = 0
Wallpaper.Parent = PhoneFrame

local UIGradient = Instance.new("UIGradient")
UIGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(14, 25, 46)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(24, 18, 36)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 13, 16))
})
UIGradient.Rotation = 45
UIGradient.Parent = Wallpaper

-- [3] РАБОЧИЙ СТОЛ И ИКОНКИ (БЕЗ ОШИБОК)
local HomeScreen = Instance.new("Frame")
HomeScreen.Size = UDim2.new(1, 0, 1, -60)
HomeScreen.Position = UDim2.new(0, 0, 0, 30)
HomeScreen.BackgroundTransparency = 1
HomeScreen.Parent = PhoneFrame

local WidgetTime = Instance.new("TextLabel")
WidgetTime.Size = UDim2.new(1, 0, 0, 60)
WidgetTime.Position = UDim2.new(0, 0, 0, 20)
WidgetTime.BackgroundTransparency = 1
WidgetTime.Text = "COLOR OS"
WidgetTime.Font = Enum.Font.GothamBold
WidgetTime.TextSize = 28
WidgetTime.TextColor3 = Color3.fromRGB(255, 255, 255)
WidgetTime.Transparency = 0.3
WidgetTime.Parent = HomeScreen

local AppGrid = Instance.new("Frame")
AppGrid.Size = UDim2.new(1, -40, 0, 300)
AppGrid.Position = UDim2.new(0, 20, 0, 100)
AppGrid.BackgroundTransparency = 1
AppGrid.Parent = HomeScreen

local UIGridLayout = Instance.new("UIGridLayout")
UIGridLayout.CellSize = UDim2.new(0, 55, 0, 75)
UIGridLayout.CellPadding = UDim2.new(0, 10, 0, 15)
UIGridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIGridLayout.Parent = AppGrid

-- Исправленная функция создания иконок
local function createAppIcon(name, symbol, bgCol)
	local AppContainer = Instance.new("Frame")
	AppContainer.BackgroundTransparency = 1
	
	local IconBtn = Instance.new("TextButton")
	IconBtn.Size = UDim2.new(0, 52, 0, 52)
	IconBtn.BackgroundColor3 = bgCol
	IconBtn.Text = symbol
	IconBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	IconBtn.TextSize = 24
	IconBtn.Parent = AppContainer
	Instance.new("UICorner", IconBtn).CornerRadius = UDim.new(0, 14)
	
	local AppLabel = Instance.new("TextLabel")
	AppLabel.Size = UDim2.new(1, 0, 0, 18)
	AppLabel.Position = UDim2.new(0, 0, 1, 2)
	AppLabel.BackgroundTransparency = 1
	AppLabel.Text = name
	AppLabel.Font = Enum.Font.GothamMedium
	AppLabel.TextSize = 10
	AppLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
	AppLabel.Parent = AppContainer
	
	AppContainer.Parent = AppGrid
	return IconBtn
end

local CameraAppIcon = createAppIcon("Camera", "O", Color3.fromRGB(25, 26, 30))
local SettingsAppIcon = createAppIcon("Settings", "=", Color3.fromRGB(40, 50, 65))

-- [4] ПРИЛОЖЕНИЕ КАМЕРЫ (СЛАЙДЕР И КНОПКИ)
local CameraAppFrame = Instance.new("Frame")
CameraAppFrame.Size = UDim2.new(1, 0, 1, -30)
CameraAppFrame.Position = UDim2.new(0, 0, 0, 30)
CameraAppFrame.BackgroundColor3 = Color3.fromRGB(12, 13, 15)
CameraAppFrame.Visible = false
CameraAppFrame.Parent = PhoneFrame

local Viewfinder = Instance.new("Frame")
Viewfinder.Size = UDim2.new(1, 0, 0, 320)
Viewfinder.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Viewfinder.BackgroundTransparency = 0.6
Viewfinder.BorderSizePixel = 0
Viewfinder.Parent = CameraAppFrame

local ControlsContainer = Instance.new("Frame")
ControlsContainer.Size = UDim2.new(1, 0, 1, -320)
ControlsContainer.Position = UDim2.new(0, 0, 0, 320)
ControlsContainer.BackgroundColor3 = Color3.fromRGB(15, 16, 18)
ControlsContainer.BorderSizePixel = 0
ControlsContainer.Parent = CameraAppFrame

local Indicator = Instance.new("TextLabel")
Indicator.Size = UDim2.new(1, 0, 0, 30)
Indicator.Position = UDim2.new(0, 0, 0, 12)
Indicator.BackgroundTransparency = 1
Indicator.Text = "1.0x"
Indicator.Font = Enum.Font.GothamBold
Indicator.TextColor3 = Color3.fromRGB(255, 140, 0)
Indicator.TextSize = 26
Indicator.Parent = ControlsContainer

local SliderTrack = Instance.new("Frame")
SliderTrack.Size = UDim2.new(1, -50, 0, 6)
SliderTrack.Position = UDim2.new(0.5, -120, 0, 52)
SliderTrack.BackgroundColor3 = Color3.fromRGB(35, 37, 42)
SliderTrack.BorderSizePixel = 0
SliderTrack.Parent = ControlsContainer
Instance.new("UICorner", SliderTrack).CornerRadius = UDim.new(1, 0)

local SliderFill = Instance.new("Frame")
SliderFill.Size = UDim2.new(0, 0, 1, 0)
SliderFill.BackgroundColor3 = Color3.fromRGB(255, 140, 0)
SliderFill.BorderSizePixel = 0
SliderFill.Parent = SliderTrack
Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(1, 0)

local CenterDot = Instance.new("Frame")
CenterDot.Size = UDim2.new(0, 20, 0, 20)
CenterDot.Position = UDim2.new(0, -10, 0.5, -10)
CenterDot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
CenterDot.BorderSizePixel = 0
CenterDot.Parent = SliderTrack
Instance.new("UICorner", CenterDot).CornerRadius = UDim.new(1, 0)

local Hitbox = Instance.new("TextButton")
Hitbox.Size = UDim2.new(1, 40, 0, 40)
Hitbox.Position = UDim2.new(0, -20, 0.5, -20)
Hitbox.BackgroundTransparency = 1
Hitbox.Text = ""
Hitbox.Parent = SliderTrack

local LensContainer = Instance.new("Frame")
LensContainer.Size = UDim2.new(1, -20, 0, 30)
LensContainer.Position = UDim2.new(0, 10, 0, 85)
LensContainer.BackgroundTransparency = 1
LensContainer.Parent = ControlsContainer

local UIList = Instance.new("UIListLayout")
UIList.FillDirection = Enum.FillDirection.Horizontal
UIList.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIList.VerticalAlignment = Enum.VerticalAlignment.Center
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Padding = UDim.new(0, 6)
UIList.Parent = LensContainer

-- [5] НАВИГАЦИОННАЯ ПОЛОСА
local HomeBarContainer = Instance.new("Frame")
HomeBarContainer.Size = UDim2.new(1, 0, 0, 25)
HomeBarContainer.Position = UDim2.new(0, 0, 1, -25)
HomeBarContainer.BackgroundTransparency = 1
HomeBarContainer.ZIndex = 10
HomeBarContainer.Parent = PhoneFrame

local HomeBarLine = Instance.new("TextButton")
HomeBarLine.Size = UDim2.new(0, 110, 0, 5)
HomeBarLine.Position = UDim2.new(0.5, -55, 0.5, -2)
HomeBarLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
HomeBarLine.BackgroundTransparency = 0.3
HomeBarLine.Text = ""
HomeBarLine.Parent = HomeBarContainer
Instance.new("UICorner", HomeBarLine).CornerRadius = UDim.new(1, 0)

-- [6] ЛОГИКА И АНИМАЦИИ
local isDragging = false
local rawPercentage = 0
local smoothPercentage = 0
local phoneOpened = false -- Изначально закрыт

local function getPercentageFromZoom(zoomValue)
	return (zoomValue - 1) / (MAX_ZOOM - 1)
end

for idx, zoomVal in ipairs(LENS_MODULES) do
	local LensBtn = Instance.new("TextButton")
	LensBtn.Size = UDim2.new(0, 38, 0, 24)
	LensBtn.BackgroundColor3 = Color3.fromRGB(30, 32, 38)
	LensBtn.Text = tostring(zoomVal) .. "x"
	LensBtn.Font = Enum.Font.GothamBold
	LensBtn.TextSize = 10
	LensBtn.TextColor3 = Color3.fromRGB(230, 230, 230)
	LensBtn.LayoutOrder = idx
	LensBtn.Parent = LensContainer
	Instance.new("UICorner", LensBtn).CornerRadius = UDim.new(0, 6)
	
	LensBtn.MouseButton1Click:Connect(function()
		rawPercentage = getPercentageFromZoom(zoomVal)
		LensBtn.BackgroundColor3 = Color3.fromRGB(255, 140, 0)
		TweenService:Create(LensBtn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(30, 32, 38)}):Play()
	end)
end

CameraAppIcon.MouseButton1Click:Connect(function()
	HomeScreen.Visible = false
	CameraAppFrame.Visible = true
end)

HomeBarLine.MouseButton1Click:Connect(function()
	CameraAppFrame.Visible = false
	HomeScreen.Visible = true
	rawPercentage = 0
end)

PhoneToggleButton.MouseButton1Click:Connect(function()
	phoneOpened = not phoneOpened
	local targetPos = phoneOpened and UDim2.new(0.95, 0, 0.5, 0) or UDim2.new(1.5, 0, 0.5, 0)
	TweenService:Create(PhoneFrame, TweenInfo.new(0.4, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {Position = targetPos}):Play()
end)

Hitbox.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		isDragging = true
		TweenService:Create(CenterDot, TweenInfo.new(0.15), {Size = UDim2.new(0, 26, 0, 26)}):Play()
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		isDragging = false
		TweenService:Create(CenterDot, TweenInfo.new(0.15), {Size = UDim2.new(0, 20, 0, 20)}):Play()
	end
end)

RunService.RenderStepped:Connect(function(deltaTime)
	if not ScreenGui.Parent then return end

	if isDragging then
		local inputs = UserInputService:GetMouseLocation()
		local trackOrigin = SliderTrack.AbsolutePosition.X
		local trackWidth = SliderTrack.AbsoluteSize.X
		rawPercentage = math.clamp((inputs.X - trackOrigin) / trackWidth, 0, 1)
	end

	local lerpFactor = math.clamp(12 * deltaTime, 0.01, 0.15)
	smoothPercentage = smoothPercentage + (rawPercentage - smoothPercentage) * lerpFactor

	SliderFill.Size = UDim2.new(smoothPercentage, 0, 1, 0)
	CenterDot.Position = UDim2.new(smoothPercentage, -10, 0.5, -10)

	local currentZoom = 1 + (smoothPercentage * (MAX_ZOOM - 1))
	Indicator.Text = string.format("%.1fx", currentZoom)

	if camera and CameraAppFrame.Visible then
		if camera.CameraType == Enum.CameraType.Scriptable then
			camera.CameraType = Enum.CameraType.Custom
		end
		
		local targetFov = BASE_FOV / (1 + (smoothPercentage * 85))
		local cameraSmoothing = 0.05 + (0.1 * (1 - smoothPercentage))
		camera.FieldOfView = camera.FieldOfView + (targetFov - camera.FieldOfView) * cameraSmoothing
	end
end)
