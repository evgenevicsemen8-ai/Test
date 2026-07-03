local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "MoonMenu"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Главное меню (уменьшено по вертикали)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 240, 0, 310) -- Было 390, стало 310
frame.Position = UDim2.new(0.35, 0, 0.25, 0)
frame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
frame.BorderSizePixel = 0
frame.Active = true
frame.Parent = gui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 10)
frameCorner.Parent = frame

-- Заголовок "Vero X"
local title = Instance.new("TextLabel")
title.Size = UDim2.new(0, 150, 0, 30) -- Уменьшено с 40
title.Position = UDim2.new(0, 10, 0, 5)
title.Text = "Vero X"
title.TextScaled = true
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

-- Кнопка закрытия
local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 25, 0, 25) -- Уменьшено с 30
close.Position = UDim2.new(1, -30, 0, 5)
close.Text = "✖"
close.TextScaled = true
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
close.Parent = frame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 6)
closeCorner.Parent = close

-- Кнопка открытия (квадратик)
local open = Instance.new("TextButton")
open.Size = UDim2.new(0, 55, 0, 55)
open.Position = UDim2.new(0.02, 0, 0.5, 0)
open.Text = "🌙"
open.TextScaled = true
open.TextColor3 = Color3.new(1, 1, 1)
open.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
open.Visible = false
open.Active = true
open.Parent = gui

local openCorner = Instance.new("UICorner")
openCorner.CornerRadius = UDim.new(0, 8)
openCorner.Parent = open

-- РЯД 1: FLY + NOCLIP
local flyButton = Instance.new("TextButton")
flyButton.Size = UDim2.new(0, 100, 0, 30)
flyButton.Position = UDim2.new(0, 10, 0, 45) -- Поднято с 60
flyButton.Text = "FLY"
flyButton.TextScaled = true
flyButton.TextColor3 = Color3.new(1, 1, 1)
flyButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
flyButton.Parent = frame

local flyButtonCorner = Instance.new("UICorner")
flyButtonCorner.CornerRadius = UDim.new(0, 6)
flyButtonCorner.Parent = flyButton

local noclipButton = Instance.new("TextButton")
noclipButton.Size = UDim2.new(0, 100, 0, 30)
noclipButton.Position = UDim2.new(0, 120, 0, 45)
noclipButton.Text = "NOCLIP"
noclipButton.TextScaled = true
noclipButton.TextColor3 = Color3.new(1, 1, 1)
noclipButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
noclipButton.Parent = frame

local noclipButtonCorner = Instance.new("UICorner")
noclipButtonCorner.CornerRadius = UDim.new(0, 6)
noclipButtonCorner.Parent = noclipButton

-- РЯД 2: SPEED + ESP
local speedButton = Instance.new("TextButton")
speedButton.Size = UDim2.new(0, 100, 0, 30)
speedButton.Position = UDim2.new(0, 10, 0, 82) -- Поднято с 105
speedButton.Text = "SPEED"
speedButton.TextScaled = true
speedButton.TextColor3 = Color3.new(1, 1, 1)
speedButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
speedButton.Parent = frame

local speedButtonCorner = Instance.new("UICorner")
speedButtonCorner.CornerRadius = UDim.new(0, 6)
speedButtonCorner.Parent = speedButton

local espButton = Instance.new("TextButton")
espButton.Size = UDim2.new(0, 100, 0, 30)
espButton.Position = UDim2.new(0, 120, 0, 82)
espButton.Text = "ESP"
espButton.TextScaled = true
espButton.TextColor3 = Color3.new(1, 1, 1)
espButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
espButton.Parent = frame

local espButtonCorner = Instance.new("UICorner")
espButtonCorner.CornerRadius = UDim.new(0, 6)
espButtonCorner.Parent = espButton

-- РЯД 3: JUMP + INVIS
local jumpButton = Instance.new("TextButton")
jumpButton.Size = UDim2.new(0, 100, 0, 30)
jumpButton.Position = UDim2.new(0, 10, 0, 119) -- Поднято с 150
jumpButton.Text = "JUMP"
jumpButton.TextScaled = true
jumpButton.TextColor3 = Color3.new(1, 1, 1)
jumpButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
jumpButton.Parent = frame

local jumpButtonCorner = Instance.new("UICorner")
jumpButtonCorner.CornerRadius = UDim.new(0, 6)
jumpButtonCorner.Parent = jumpButton

local invisButton = Instance.new("TextButton")
invisButton.Size = UDim2.new(0, 100, 0, 30)
invisButton.Position = UDim2.new(0, 120, 0, 119)
invisButton.Text = "INVIS"
invisButton.TextScaled = true
invisButton.TextColor3 = Color3.new(1, 1, 1)
invisButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
invisButton.Parent = frame

local invisButtonCorner = Instance.new("UICorner")
invisButtonCorner.CornerRadius = UDim.new(0, 6)
invisButtonCorner.Parent = invisButton

-- РЯД 4: ANIM R6 + INFINITE
local animButton = Instance.new("TextButton")
animButton.Size = UDim2.new(0, 100, 0, 30)
animButton.Position = UDim2.new(0, 10, 0, 156) -- Поднято с 195
animButton.Text = "ANIM R6"
animButton.TextScaled = true
animButton.TextColor3 = Color3.new(1, 1, 1)
animButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
animButton.Parent = frame

local animButtonCorner = Instance.new("UICorner")
animButtonCorner.CornerRadius = UDim.new(0, 6)
animButtonCorner.Parent = animButton

local infiniteButton = Instance.new("TextButton")
infiniteButton.Size = UDim2.new(0, 100, 0, 30)
infiniteButton.Position = UDim2.new(0, 120, 0, 156)
infiniteButton.Text = "INFINITE"
infiniteButton.TextScaled = true
infiniteButton.TextColor3 = Color3.new(1, 1, 1)
infiniteButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
infiniteButton.Parent = frame

local infiniteButtonCorner = Instance.new("UICorner")
infiniteButtonCorner.CornerRadius = UDim.new(0, 6)
infiniteButtonCorner.Parent = infiniteButton

-- Переменные для SPEED
local speedEnabled = false
local originalWalkSpeed = 16

-- Переменные для JUMP
local jumpEnabled = false
local originalJumpPower = 50

-- Переменные для NOCLIP
local noclipEnabled = false
local noclipConnection = nil

-- Переменные для ESP
local espEnabled = false
local espConnections = {}
local espHighlights = {}

-- Переменные для INVIS
local invisEnabled = false
local invisConnection = nil

-- Функция для установки скорости
local function setSpeed(enabled)
	local character = player.Character
	if not character then return end
	
	local humanoid = character:FindFirstChild("Humanoid")
	if not humanoid then return end
	
	if enabled then
		originalWalkSpeed = humanoid.WalkSpeed
		humanoid.WalkSpeed = 50
		speedButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
		speedButton.Text = "SPEED ✓"
	else
		humanoid.WalkSpeed = originalWalkSpeed
		speedButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
		speedButton.Text = "SPEED"
	end
end

-- Функция для установки прыжка
local function setJump(enabled)
	local character = player.Character
	if not character then return end
	
	local humanoid = character:FindFirstChild("Humanoid")
	if not humanoid then return end
	
	if enabled then
		originalJumpPower = humanoid.JumpPower
		humanoid.JumpPower = 110
		jumpButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
		jumpButton.Text = "JUMP ✓"
	else
		humanoid.JumpPower = originalJumpPower
		jumpButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
		jumpButton.Text = "JUMP"
	end
end

-- Функция для NOCLIP
local function setNoclip(enabled)
	if enabled then
		noclipEnabled = true
		noclipButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
		noclipButton.Text = "NOCLIP ✓"
		
		noclipConnection = RunService.Stepped:Connect(function()
			local character = player.Character
			if character then
				for _, part in ipairs(character:GetDescendants()) do
					if part:IsA("BasePart") then
						part.CanCollide = false
					end
				end
			end
		end)
	else
		noclipEnabled = false
		noclipButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
		noclipButton.Text = "NOCLIP"
		
		if noclipConnection then
			noclipConnection:Disconnect()
			noclipConnection = nil
		end
		
		local character = player.Character
		if character then
			for _, part in ipairs(character:GetDescendants()) do
				if part:IsA("BasePart") then
					part.CanCollide = true
				end
			end
		end
	end
end

-- Функция для ESP
local function setESP(enabled)
	if enabled then
		espEnabled = true
		espButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
		espButton.Text = "ESP ✓"
		
		local function updateESP()
			for _, highlight in pairs(espHighlights) do
				highlight:Destroy()
			end
			espHighlights = {}
			
			for _, otherPlayer in ipairs(Players:GetPlayers()) do
				if otherPlayer ~= player and otherPlayer.Character then
					local character = otherPlayer.Character
					local rootPart = character:FindFirstChild("HumanoidRootPart")
					
					if rootPart then
						local highlight = Instance.new("Highlight")
						highlight.Parent = character
						highlight.FillColor = Color3.fromRGB(255, 0, 0)
						highlight.FillTransparency = 0.5
						highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
						highlight.OutlineTransparency = 0
						highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						highlight.Adornee = character
						
						table.insert(espHighlights, highlight)
					end
				end
			end
		end
		
		updateESP()
		
		local playerAddedConn = Players.PlayerAdded:Connect(updateESP)
		local playerRemovingConn = Players.PlayerRemoving:Connect(updateESP)
		local characterAddedConn = {}
		
		for _, otherPlayer in ipairs(Players:GetPlayers()) do
			if otherPlayer ~= player then
				local conn = otherPlayer.CharacterAdded:Connect(updateESP)
				table.insert(characterAddedConn, conn)
			end
		end
		
		espConnections = {
			playerAddedConn,
			playerRemovingConn,
			characterAddedConn
		}
		
	else
		espEnabled = false
		espButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
		espButton.Text = "ESP"
		
		for _, conn in ipairs(espConnections) do
			if type(conn) == "table" then
				for _, c in ipairs(conn) do
					c:Disconnect()
				end
			else
				conn:Disconnect()
			end
		end
		espConnections = {}
		
		for _, highlight in pairs(espHighlights) do
			highlight:Destroy()
		end
		espHighlights = {}
	end
end

-- Функция для INVIS
local function setInvis(enabled)
	if enabled then
		invisEnabled = true
		invisButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
		invisButton.Text = "INVIS ✓"
		
		loadstring(game:HttpGet('https://pastebin.com/raw/3Rnd9rHf'))()
		
		invisConnection = RunService.Stepped:Connect(function()
		end)
	else
		invisEnabled = false
		invisButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
		invisButton.Text = "INVIS"
		
		if invisConnection then
			invisConnection:Disconnect()
			invisConnection = nil
		end
		
		local character = player.Character
		if character then
			for _, part in ipairs(character:GetDescendants()) do
				if part:IsA("BasePart") then
					part.Transparency = 0
				end
			end
		end
	end
end

-- Отслеживание смены персонажа
player.CharacterAdded:Connect(function(character)
	character:WaitForChild("Humanoid")
	
	if speedEnabled then
		local humanoid = character:FindFirstChild("Humanoid")
		if humanoid then
			originalWalkSpeed = 16
			humanoid.WalkSpeed = 50
		end
	end
	
	if jumpEnabled then
		local humanoid = character:FindFirstChild("Humanoid")
		if humanoid then
			originalJumpPower = 50
			humanoid.JumpPower = 110
		end
	end
	
	if noclipEnabled then
		task.wait(0.1)
		local character = player.Character
		if character then
			for _, part in ipairs(character:GetDescendants()) do
				if part:IsA("BasePart") then
					part.CanCollide = false
				end
			end
		end
	end
	
	if invisEnabled then
		task.wait(0.1)
		loadstring(game:HttpGet('https://pastebin.com/raw/3Rnd9rHf'))()
	end
end)

-- Нажатие на кнопку SPEED
speedButton.MouseButton1Click:Connect(function()
	speedEnabled = not speedEnabled
	setSpeed(speedEnabled)
end)

-- Нажатие на кнопку JUMP
jumpButton.MouseButton1Click:Connect(function()
	jumpEnabled = not jumpEnabled
	setJump(jumpEnabled)
end)

-- Нажатие на кнопку NOCLIP
noclipButton.MouseButton1Click:Connect(function()
	setNoclip(not noclipEnabled)
end)

-- Нажатие на кнопку ESP
espButton.MouseButton1Click:Connect(function()
	setESP(not espEnabled)
end)

-- Нажатие на кнопку INVIS
invisButton.MouseButton1Click:Connect(function()
	setInvis(not invisEnabled)
end)

-- Нажатие на кнопку ANIM R6
animButton.MouseButton1Click:Connect(function()
	loadstring(game:HttpGet(('https://pastebin.com/raw/1p6xnBNf'),true))()
end)

-- Нажатие на кнопку INFINITE
infiniteButton.MouseButton1Click:Connect(function()
	loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
end)

-- Закрытие меню
close.MouseButton1Click:Connect(function()
	frame.Visible = false
	open.Visible = true
end)

-- Открытие меню
open.MouseButton1Click:Connect(function()
	frame.Visible = true
	open.Visible = false
end)

-- Активация флай скрипта
flyButton.MouseButton1Click:Connect(function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.txt"))()
end)

-- Функция перетаскивания
local function makeDraggable(object)
	local dragging = false
	local dragInput
	local dragStart
	local startPos

	object.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch then

			dragging = true
			dragStart = input.Position
			startPos = object.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	object.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement
			or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)

	UIS.InputChanged:Connect(function(input)
		if dragging and input == dragInput then
			local delta = input.Position - dragStart

			object.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

makeDraggable(frame)
makeDraggable(open)
