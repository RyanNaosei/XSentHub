--==================================================
-- XSent Hub v3.0
-- UI preta + laterais rainbow (lento)
--==================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

--================= GUI =================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XSentHub"
ScreenGui.Parent = game.CoreGui

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.fromScale(0.4, 0.5)
Main.Position = UDim2.fromScale(0.3, 0.25)
Main.BackgroundColor3 = Color3.fromRGB(10,10,10)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true

--================= Rainbow laterais =================
local Left = Instance.new("Frame", Main)
Left.Size = UDim2.fromScale(0.02,1)
Left.BackgroundColor3 = Color3.fromRGB(255,0,0)
Left.BorderSizePixel = 0

local Right = Left:Clone()
Right.Parent = Main
Right.Position = UDim2.fromScale(0.98,0)

task.spawn(function()
	local hue = 0
	while task.wait(0.05) do -- rainbow lento
		hue = (hue + 0.002) % 1
		local c = Color3.fromHSV(hue,1,1)
		Left.BackgroundColor3 = c
		Right.BackgroundColor3 = c
	end
end)

--================= Título =================
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.fromScale(1,0.1)
Title.BackgroundTransparency = 1
Title.Text = "XSent Hub"
Title.TextColor3 = Color3.fromRGB(200,0,255)
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true

--================= Click Sound =================
local Click = Instance.new("Sound", Main)
Click.SoundId = "rbxassetid://12221967"
Click.Volume = 0.2 -- bem baixo

local function playClick()
	Click:Play()
end

--================= Botão base =================
local function createButton(text, y, callback)
	local b = Instance.new("TextButton", Main)
	b.Size = UDim2.fromScale(0.8,0.08)
	b.Position = UDim2.fromScale(0.1,y)
	b.BackgroundColor3 = Color3.fromRGB(25,25,25)
	b.Text = text
	b.TextColor3 = Color3.new(1,1,1)
	b.Font = Enum.Font.Gotham
	b.TextScaled = true
	b.BorderSizePixel = 0
	b.MouseButton1Click:Connect(function()
		playClick()
		pcall(callback)
	end)
	return b
end

--================= FUNÇÕES =================

-- Infinite Yield
createButton("Infinite Yield",0.15,function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
end)

-- Kill Player
createButton("Kill Player",0.25,function()
	for _,plr in pairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Humanoid") then
			plr.Character.Humanoid.Health = 0
		end
	end
end)

-- Kick All (visual/local)
createButton("Kick All (Local)",0.35,function()
	for _,plr in pairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			plr:Kick("XSent Hub")
		end
	end
end)

-- View Player
createButton("View Player",0.45,function()
	for _,plr in pairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Humanoid") then
			workspace.CurrentCamera.CameraSubject = plr.Character.Humanoid
			break
		end
	end
end)

-- TP/Goto
createButton("Goto Player",0.55,function()
	for _,plr in pairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
			LocalPlayer.Character.HumanoidRootPart.CFrame =
				plr.Character.HumanoidRootPart.CFrame * CFrame.new(0,0,2)
			break
		end
	end
end)

-- Créditos
local Credits = Instance.new("TextLabel", Main)
Credits.Size = UDim2.fromScale(1,0.07)
Credits.Position = UDim2.fromScale(0,0.93)
Credits.BackgroundTransparency = 1
Credits.Text = "Credits: XSent"
Credits.TextColor3 = Color3.fromRGB(150,150,150)
Credits.Font = Enum.Font.Gotham
Credits.TextScaled = true

print("XSent Hub v3.0 carregado com sucesso")
--================= FLOAT ICON =================
local TweenService = game:GetService("TweenService")

local IconGui = Instance.new("ScreenGui")
IconGui.Name = "XSentIcon"
IconGui.Parent = game.CoreGui

local Icon = Instance.new("ImageButton", IconGui)
Icon.Size = UDim2.fromScale(0.08, 0.14)
Icon.Position = UDim2.fromScale(0.05, 0.4)
Icon.BackgroundColor3 = Color3.fromRGB(15,15,15)
Icon.BorderSizePixel = 0
Icon.AutoButtonColor = false
Icon.Draggable = true
Icon.Active = true
Icon.Image = "" -- pode colocar imagem depois se quiser

-- Borda arredondada
local UICorner = Instance.new("UICorner", Icon)
UICorner.CornerRadius = UDim.new(1,0)

-- Texto do ícone
local IconText = Instance.new("TextLabel", Icon)
IconText.Size = UDim2.fromScale(1,1)
IconText.BackgroundTransparency = 1
IconText.Text = "XS"
IconText.Font = Enum.Font.GothamBold
IconText.TextScaled = true
IconText.TextColor3 = Color3.fromRGB(200,0,255)

--================= ANIMAÇÃO =================
local open = true
Main.Visible = true

local openTween = TweenService:Create(
	Main,
	TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
	{Size = UDim2.fromScale(0.4,0.5)}
)

local closeTween = TweenService:Create(
	Main,
	TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
	{Size = UDim2.fromScale(0,0)}
)

Icon.MouseButton1Click:Connect(function()
	playClick()
	if open then
		closeTween:Play()
		task.wait(0.2)
		Main.Visible = false
	else
		Main.Visible = true
		openTween:Play()
	end
	open = not open
end)

--================= PULSE ANIMATION (ICON) =================
task.spawn(function()
	while task.wait(1.2) do
		TweenService:Create(
			Icon,
			TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
			{Size = UDim2.fromScale(0.085,0.15)}
		):Play()
		task.wait(0.6)
		TweenService:Create(
			Icon,
			TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
			{Size = UDim2.fromScale(0.08,0.14)}
		):Play()
	end
end)
