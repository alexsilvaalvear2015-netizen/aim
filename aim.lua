local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local mouse = player:GetMouse()
local camera = workspace.CurrentCamera
local fireEvent = ReplicatedStorage:WaitForChild("FireAtPlayer")

-- CONFIG
local FOV = 200
local cooldown = 0.6
local lastShot = 0
local lockedPlayer = nil

-- GUI
local gui = Instance.new("ScreenGui", player.PlayerGui)

local lockBtn = Instance.new("TextButton", gui)
lockBtn.Size = UDim2.new(0,200,0,50)
lockBtn.Position = UDim2.new(0,20,0,200)
lockBtn.Text = "ACTIVAR LOCK"
lockBtn.BackgroundColor3 = Color3.fromRGB(80,80,80)
lockBtn.TextColor3 = Color3.new(1,1,1)
lockBtn.BorderSizePixel = 0

local fireBtn = Instance.new("TextButton", gui)
fireBtn.Size = UDim2.new(0,200,0,50)
fireBtn.Position = UDim2.new(0,20,0,260)
fireBtn.Text = "DISPARAR"
fireBtn.BackgroundColor3 = Color3.fromRGB(120,0,0)
fireBtn.TextColor3 = Color3.new(1,1,1)
fireBtn.BorderSizePixel = 0

-- FUNCION: jugador más cercano al mouse
local function getClosestPlayer()
	local closest = nil
	local shortest = FOV

	for _, plr in pairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
			local pos = plr.Character.HumanoidRootPart.Position
			local screenPos, visible = camera:WorldToViewportPoint(pos)

			if visible then
				local dist = (Vector2.new(mouse.X, mouse.Y) -
					Vector2.new(screenPos.X, screenPos.Y)).Magnitude
				if dist < shortest then
					shortest = dist
					closest = plr
				end
			end
		end
	end
	return closest
end

-- BOTON LOCK
lockBtn.MouseButton1Click:Connect(function()
	lockedPlayer = getClosestPlayer()
	if lockedPlayer then
		lockBtn.Text = "OBJETIVO: "..lockedPlayer.Name
	else
		lockBtn.Text = "SIN OBJETIVO"
	end
end)

-- BOTON DISPARAR
fireBtn.MouseButton1Click:Connect(function()
	if lockedPlayer and tick() - lastShot >= cooldown then
		lastShot = tick()
		fireEvent:FireServer(lockedPlayer)
	end
end)
