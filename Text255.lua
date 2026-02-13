-- ======================
-- NAME ESP + HIGHLIGHT (TOGGLE)
-- ======================

if _G.NAME_ESP then
	_G.NAME_ESP = false
	print("NAME ESP: OFF")

	-- limpiar todo
	if _G.NAME_ESP_DATA then
		for player, highlight in pairs(_G.NAME_ESP_DATA) do
			if highlight then
				highlight:Destroy()
			end
		end
	end

	return
end

_G.NAME_ESP = true
_G.NAME_ESP_DATA = {}
print("NAME ESP: ON")

-- ======================
-- SERVICIOS
-- ======================
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local ESPs = _G.NAME_ESP_DATA

-- ======================
-- CREAR ESP
-- ======================
local function createESP(player)
	if not _G.NAME_ESP then return end
	if player == LocalPlayer then return end
	
	local function setupCharacter(character)
		if not _G.NAME_ESP then return end
		
		if ESPs[player] then
			ESPs[player]:Destroy()
			ESPs[player] = nil
		end
		
		local humanoidRoot = character:WaitForChild("HumanoidRootPart", 5)
		if not humanoidRoot then return end
		
		local highlight = Instance.new("Highlight")
		highlight.Adornee = character
		highlight.FillColor = Color3.fromRGB(255,255,255)
		highlight.OutlineColor = Color3.fromRGB(255,255,255)
		highlight.FillTransparency = 0.4
		highlight.OutlineTransparency = 0
		highlight.Parent = workspace
		
		local billboard = Instance.new("BillboardGui")
		billboard.Adornee = humanoidRoot
		billboard.Size = UDim2.new(0,150,0,40)
		billboard.StudsOffset = Vector3.new(0,3,0)
		billboard.AlwaysOnTop = true
		billboard.Parent = highlight
		
		local text = Instance.new("TextLabel")
		text.Size = UDim2.new(1,0,1,0)
		text.BackgroundTransparency = 1
		text.Text = player.DisplayName
		text.TextColor3 = Color3.fromRGB(255,255,255)
		text.TextStrokeTransparency = 0
		text.TextStrokeColor3 = Color3.new(0,0,0)
		text.TextScaled = true
		text.Font = Enum.Font.GothamBold
		text.Parent = billboard
		
		ESPs[player] = highlight
		
		character.AncestryChanged:Connect(function(_, parent)
			if not parent then
				if ESPs[player] then
					ESPs[player]:Destroy()
					ESPs[player] = nil
				end
			end
		end)
	end
	
	if player.Character then
		setupCharacter(player.Character)
	end
	
	player.CharacterAdded:Connect(function(char)
		task.wait(0.3)
		setupCharacter(char)
	end)
end

-- ======================
-- INIT
-- ======================
for _, player in ipairs(Players:GetPlayers()) do
	createESP(player)
end

Players.PlayerAdded:Connect(function(player)
	if _G.NAME_ESP then
		createESP(player)
	end
end)

Players.PlayerRemoving:Connect(function(player)
	if ESPs[player] then
		ESPs[player]:Destroy()
		ESPs[player] = nil
	end
end)
