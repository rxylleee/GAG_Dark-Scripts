-- GAG_dark-scripts GUI v1.0
-- Features: Pet Spawner, Auto-Farm, Egg Detector, Fast Age Pets, Mutation Viewer
-- Keyless / No Fly / No Speed

local player = game.Players.LocalPlayer
local rs = game:GetService("ReplicatedStorage")
local char = player.Character or player.CharacterAdded:Wait()

local ui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
ui.Name = "GAG_dark_UI"
ui.ResetOnSpawn = false

local frame = Instance.new("Frame", ui)
frame.Size = UDim2.new(0, 300, 0, 420)
frame.Position = UDim2.new(0.7, 0, 0.25, 0)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BorderSizePixel = 0

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "GAG_dark-scripts"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
title.Font = Enum.Font.GothamBold
title.TextSize = 18

local function createButton(name, order, callback)
	local btn = Instance.new("TextButton", frame)
	btn.Size = UDim2.new(1, -20, 0, 36)
	btn.Position = UDim2.new(0, 10, 0, 50 + (order * 40))
	btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
	btn.TextColor3 = Color3.new(1,1,1)
	btn.Font = Enum.Font.Gotham
	btn.Text = name
	btn.TextSize = 14
	btn.MouseButton1Click:Connect(callback)
	return btn
end

-- Pet List
local petList = {
	"Dragonfly","Butterfly","Disco Bee","T‑Rex","Blood Hedgehog","Kitsune","Raccoon",
	"Raiju","Spinosaurus","Corrupted Kitsune","Triceratops","Pterodactyl","Capybara",
	"Mole","Mimic Octopus","Queen Bee","Tanchozuru","Moth","Brontosaurus","Ostrich",
	"Seal","Macaw","Fox","Owl","Bear","Bee","Snail","Monkey","Turtle","Crab","Seagull","Panda"
}

-- Pet Spawner GUI
local petDropdown = Instance.new("TextLabel", frame)
petDropdown.Size = UDim2.new(1, -20, 0, 30)
petDropdown.Position = UDim2.new(0, 10, 0, 300)
petDropdown.BackgroundColor3 = Color3.fromRGB(35,35,35)
petDropdown.TextColor3 = Color3.new(1,1,1)
petDropdown.Text = "Selected Pet: None"
petDropdown.Font = Enum.Font.Gotham
petDropdown.TextSize = 14
petDropdown.Name = "PetSelect"

local petMenu = Instance.new("ScrollingFrame", frame)
petMenu.Size = UDim2.new(1, -20, 0, 80)
petMenu.Position = UDim2.new(0, 10, 0, 340)
petMenu.CanvasSize = UDim2.new(0,0,0,#petList*30)
petMenu.ScrollBarThickness = 6
petMenu.BackgroundColor3 = Color3.fromRGB(30,30,30)

for _, petName in ipairs(petList) do
	local btn = Instance.new("TextButton", petMenu)
	btn.Size = UDim2.new(1, 0, 0, 26)
	btn.Text = petName
	btn.BackgroundColor3 = Color3.fromRGB(45,45,45)
	btn.TextColor3 = Color3.new(1,1,1)
	btn.Font = Enum.Font.Gotham
	btn.TextSize = 13
	btn.MouseButton1Click:Connect(function()
		petDropdown.Text = "Selected Pet: "..petName
		petDropdown.Name = petName
	end)
end

-- Spawn Selected Pet
createButton("Spawn Selected Pet", 0, function()
	local petName = petDropdown.Name
	local template = rs:FindFirstChild(petName)
	if template then
		local clone = template:Clone()
		clone.Parent = workspace
		clone:SetPrimaryPartCFrame(char.HumanoidRootPart.CFrame * CFrame.new(3,0,0))
	else
		game.StarterGui:SetCore("SendNotification", {
			Title="Pet Spawner",
			Text="Pet not found in ReplicatedStorage",
			Duration=3
		})
	end
end)

-- Auto-Farm
createButton("🌾 Auto-Farm", 1, function()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("ProximityPrompt") and obj.Name == "Harvest" then
			fireproximityprompt(obj)
		end
	end
end)

-- Egg Detector
createButton("🥚 Egg Detector", 2, function()
	for _, egg in ipairs(workspace:GetDescendants()) do
		if egg:IsA("Model") and egg:FindFirstChild("Egg") then
			print("[Egg Detected] →", egg.Name)
		end
	end
end)

-- Fast Age
createButton("⏩ Age Pets Fast", 3, function()
	for _, pet in ipairs(workspace:GetChildren()) do
		if pet:FindFirstChild("Age") then
			pet.Age.Value = "Adult"
		end
	end
end)

-- Mutation Viewer
createButton("🧬 View Mutations", 4, function()
	for _, pet in ipairs(workspace:GetDescendants()) do
		if pet:IsA("Model") and pet:FindFirstChild("Mutation") then
			print("[Mutation] →", pet.Name, "→", pet.Mutation.Value)
		end
	end
end)

-- Close Button
createButton("❌ Close", 5, function()
	ui:Destroy()
end)
