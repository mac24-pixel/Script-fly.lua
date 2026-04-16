local player = game.Players.LocalPlayer
local flying = false
local speed = 80

local RunService = game:GetService("RunService")

-- GUI (NO se reinicia)
local gui = Instance.new("ScreenGui")
gui.Name = "MacTopFly"
gui.ResetOnSpawn = false -- 🔥 IMPORTANTE
gui.Parent = player:WaitForChild("PlayerGui")

-- FRAME
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,220,0,180)
frame.Position = UDim2.new(0.5,-110,0.5,-90)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.Active = true
frame.Draggable = true

-- TITULO
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(0.8,0,0.15,0)
title.Position = UDim2.new(0,5,0,0)
title.Text = "⚡ ! Mac Top"
title.TextColor3 = Color3.fromRGB(255,0,0)
title.BackgroundTransparency = 1
title.TextScaled = true

-- BOTON CERRAR
local closeBtn = Instance.new("TextButton", frame)
closeBtn.Size = UDim2.new(0.2,0,0.15,0)
closeBtn.Position = UDim2.new(0.8,0,0,0)
closeBtn.Text = "X"
closeBtn.BackgroundColor3 = Color3.fromRGB(255,0,0)
closeBtn.TextColor3 = Color3.new(1,1,1)

closeBtn.MouseButton1Click:Connect(function()
	frame.Visible = false
end)

-- BOTON FLY
local flyBtn = Instance.new("TextButton", frame)
flyBtn.Size = UDim2.new(1,-20,0.25,0)
flyBtn.Position = UDim2.new(0,10,0.18,0)
flyBtn.Text = "FLY OFF"
flyBtn.BackgroundColor3 = Color3.fromRGB(255,0,0)
flyBtn.TextColor3 = Color3.new(1,1,1)

-- TEXTO VELOCIDAD
local speedText = Instance.new("TextLabel", frame)
speedText.Size = UDim2.new(1,0,0.15,0)
speedText.Position = UDim2.new(0,0,0.45,0)
speedText.Text = "Speed: "..speed
speedText.TextColor3 = Color3.new(1,1,1)
speedText.BackgroundTransparency = 1

-- BOTONES VELOCIDAD
local minus = Instance.new("TextButton", frame)
minus.Size = UDim2.new(0.3,0,0.15,0)
minus.Position = UDim2.new(0.05,0,0.65,0)
minus.Text = "-10"

local mid = Instance.new("TextLabel", frame)
mid.Size = UDim2.new(0.3,0,0.15,0)
mid.Position = UDim2.new(0.35,0,0.65,0)
mid.Text = speed
mid.BackgroundTransparency = 1
mid.TextColor3 = Color3.new(1,1,1)

local plus = Instance.new("TextButton", frame)
plus.Size = UDim2.new(0.3,0,0.15,0)
plus.Position = UDim2.new(0.65,0,0.65,0)
plus.Text = "+10"

-- BOTONES SUBIR/BAJAR
local upBtn = Instance.new("TextButton", frame)
upBtn.Size = UDim2.new(0.4,0,0.15,0)
upBtn.Position = UDim2.new(0.05,0,0.82,0)
upBtn.Text = "⬆️"

local downBtn = Instance.new("TextButton", frame)
downBtn.Size = UDim2.new(0.4,0,0.15,0)
downBtn.Position = UDim2.new(0.55,0,0.82,0)
downBtn.Text = "⬇️"

local goingUp = false
local goingDown = false

upBtn.MouseButton1Down:Connect(function() goingUp = true end)
upBtn.MouseButton1Up:Connect(function() goingUp = false end)

downBtn.MouseButton1Down:Connect(function() goingDown = true end)
downBtn.MouseButton1Up:Connect(function() goingDown = false end)

-- SISTEMA FLY
local attachment
local linearVelocity

local function startFly(char)
	local hrp = char:WaitForChild("HumanoidRootPart")
	
	attachment = Instance.new("Attachment", hrp)
	
	linearVelocity = Instance.new("LinearVelocity")
	linearVelocity.Attachment0 = attachment
	linearVelocity.MaxForce = math.huge
	linearVelocity.VectorVelocity = Vector3.new(0,0,0)
	linearVelocity.Parent = hrp
end

local function stopFly()
	if linearVelocity then linearVelocity:Destroy() end
	if attachment then attachment:Destroy() end
end

flyBtn.MouseButton1Click:Connect(function()
	flying = not flying
	
	if flying then
		flyBtn.Text = "FLY ON"
		flyBtn.BackgroundColor3 = Color3.fromRGB(0,255,0)
		
		local char = player.Character or player.CharacterAdded:Wait()
		startFly(char)
	else
		flyBtn.Text = "FLY OFF"
		flyBtn.BackgroundColor3 = Color3.fromRGB(255,0,0)
		
		stopFly()
	end
end)

-- 🔥 CUANDO RESPAWNEA (NO SE CIERRA)
player.CharacterAdded:Connect(function(char)
	if flying then
		task.wait(1)
		startFly(char)
	end
end)

-- VELOCIDAD
minus.MouseButton1Click:Connect(function()
	speed -= 10
	speedText.Text = "Speed: "..speed
	mid.Text = speed
end)

plus.MouseButton1Click:Connect(function()
	speed += 10
	speedText.Text = "Speed: "..speed
	mid.Text = speed
end)

-- MOVIMIENTO
RunService.RenderStepped:Connect(function()
	if flying and linearVelocity then
		local char = player.Character
		if not char then return end
		
		local humanoid = char:FindFirstChild("Humanoid")
		if not humanoid then return end
		
		local moveDir = humanoid.MoveDirection
		
		local y = 0
		if goingUp then y = speed end
		if goingDown then y = -speed end
		
		linearVelocity.VectorVelocity = Vector3.new(
			moveDir.X * speed,
			y,
			moveDir.Z * speed
		)
	end
end)
