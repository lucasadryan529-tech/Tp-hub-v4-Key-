-- TP HUB V4
-- Delta / Mobile

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.ResetOnSpawn = false

local savedCFrame
local tpLoop = false
local conn

-- ===== BOTÃO BOLA PRETA =====
local toggle = Instance.new("TextButton", ScreenGui)
toggle.Size = UDim2.new(0,40,0,40)
toggle.Position = UDim2.new(0,10,0.5,-20)
toggle.BackgroundColor3 = Color3.new(0,0,0)
toggle.Text = ""
toggle.BorderSizePixel = 0
Instance.new("UICorner", toggle).CornerRadius = UDim.new(1,0)

-- ===== KEY UI =====
local function keyUI()
	local Frame = Instance.new("Frame", ScreenGui)
	Frame.Size = UDim2.new(0,260,0,160)
	Frame.Position = UDim2.new(0.5,-130,0.4,0)
	Frame.BackgroundColor3 = Color3.fromRGB(0,80,0)
	Frame.Active = true
	Frame.Draggable = true
	Instance.new("UICorner", Frame)

	local title = Instance.new("TextLabel", Frame)
	title.Size = UDim2.new(1,0,0,35)
	title.Text = "TP HUB V4 🔐"
	title.TextColor3 = Color3.new(1,1,1)
	title.BackgroundTransparency = 1
	title.TextScaled = true

	local box = Instance.new("TextBox", Frame)
	box.Size = UDim2.new(0,220,0,35)
	box.Position = UDim2.new(0,20,0,50)
	box.PlaceholderText = "Key (4 números)"
	box.BackgroundColor3 = Color3.fromRGB(0,120,0)
	box.TextColor3 = Color3.new(1,1,1)
	box.TextScaled = true
	Instance.new("UICorner", box)

	local btn = Instance.new("TextButton", Frame)
	btn.Size = UDim2.new(0,220,0,35)
	btn.Position = UDim2.new(0,20,0,100)
	btn.Text = "Entrar"
	btn.BackgroundColor3 = Color3.fromRGB(0,160,0)
	btn.TextColor3 = Color3.new(1,1,1)
	btn.TextScaled = true
	Instance.new("UICorner", btn)

	btn.MouseButton1Click:Connect(function()
		if _G.TPKEY and box.Text == _G.TPKEY and #box.Text == 4 then
			Frame:Destroy()
		else
			box.Text = ""
			box.PlaceholderText = "Key inválida"
		end
	end)

	repeat task.wait() until not Frame.Parent
end

keyUI()

-- ===== HUB PRINCIPAL =====
local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0,220,0,210)
Frame.Position = UDim2.new(0.5,-110,0.25,0)
Frame.BackgroundColor3 = Color3.fromRGB(0,100,0)
Frame.Visible = true
Frame.Active = true
Frame.Draggable = true
Instance.new("UICorner", Frame)

toggle.MouseButton1Click:Connect(function()
	Frame.Visible = not Frame.Visible
end)

local function button(text,y)
	local b = Instance.new("TextButton", Frame)
	b.Size = UDim2.new(0,190,0,35)
	b.Position = UDim2.new(0,15,0,y)
	b.Text = text
	b.BackgroundColor3 = Color3.fromRGB(0,150,0)
	b.TextColor3 = Color3.new(1,1,1)
	b.TextScaled = true
	Instance.new("UICorner", b)
	return b
end

local title = Instance.new("TextLabel", Frame)
title.Size = UDim2.new(1,0,0,30)
title.Text = "TP HUB V4"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1
title.TextScaled = true

local save = button("Salvar Posição",40)
local tp = button("Teleportar",80)
local loop = button("TP Constante",120)
local stop = button("Parar TP",160)

save.MouseButton1Click:Connect(function()
	if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
		savedCFrame = player.Character.HumanoidRootPart.CFrame
	end
end)

tp.MouseButton1Click:Connect(function()
	if savedCFrame and player.Character then
		player.Character.HumanoidRootPart.CFrame = savedCFrame
	end
end)

loop.MouseButton1Click:Connect(function()
	if savedCFrame and not tpLoop then
		tpLoop = true
		conn = RunService.Heartbeat:Connect(function()
			if tpLoop and player.Character then
				player.Character.HumanoidRootPart.CFrame = savedCFrame
			end
		end)
	end
end)

stop.MouseButton1Click:Connect(function()
	tpLoop = false
	if conn then conn:Disconnect() end
end)
