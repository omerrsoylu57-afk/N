-- Servisler
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Player = Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()

-- GUI Kurulumu
local ScreenGui = Instance.new("ScreenGui", Player:WaitForChild("PlayerGui"))
ScreenGui.Name = "AtolyeHub"

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Name = "Container"
MainFrame.Size = UDim2.new(0, 300, 0, 400)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -200)
MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)

-- Başlık
local TitleLabel = Instance.new("TextLabel", MainFrame)
TitleLabel.Name = "Title"
TitleLabel.Text = "ATÖLYE HUB"
TitleLabel.Size = UDim2.new(1, 0, 0, 50)
TitleLabel.BackgroundTransparency = 1
TitleLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.TextSize = 22

-- Buton Oluşturucu
local function createBtn(name, pos, color, callback)
	local btn = Instance.new("TextButton", MainFrame)
	btn.Name = name
	btn.Text = name
	btn.Size = UDim2.new(0.85, 0, 0, 50)
	btn.Position = pos
	btn.BackgroundColor3 = color
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.SourceSansBold
	btn.TextSize = 18
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
	btn.MouseButton1Click:Connect(callback)
	return btn
end

-- Butonları Yerleştir
createBtn("Oto-Kazma Başlat", UDim2.new(0.075, 0, 0.2, 0), Color3.fromRGB(40, 40, 40), function()
    print("Oto-Kazma Başlatıldı!")
end)

createBtn("Sınırsız Çarpan", UDim2.new(0.075, 0, 0.35, 0), Color3.fromRGB(40, 40, 40), function()
    print("Çarpan Maxlandı!")
end)

local TeleportBtn = createBtn("Son Adaya Işınlan", UDim2.new(0.075, 0, 0.5, 0), Color3.fromRGB(17, 153, 254), function()
    TeleportToLastIsland()
end)

local BuyPetsBtn = createBtn("Tüm Petleri Al", UDim2.new(0.075, 0, 0.65, 0), Color3.fromRGB(0, 200, 0), function()
    BuyAllPets()
end)

-- Hareket Ettirme (Dragging)
local dragging, dragInput, dragStart, startPos
TitleLabel.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = MainFrame.Position
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)

-------------------------------------------
-- HİLE FONKSİYONLARI (EN SONA EKLENDİ)
-------------------------------------------

function TeleportToLastIsland()
	local mapFolders = {Workspace:FindFirstChild("Islands"), Workspace:FindFirstChild("Map"), Workspace:FindFirstChild("Worlds")}
	local targetFolder
	for _, folder in pairs(mapFolders) do if folder then targetFolder = folder break end end
	if targetFolder then
		local islands = targetFolder:GetChildren()
		local lastIsland = islands[#islands]
		if lastIsland and lastIsland:FindFirstChild("HumanoidRootPart") then
			Character.HumanoidRootPart.CFrame = lastIsland.HumanoidRootPart.CFrame + Vector3.new(0, 5, 0)
		end
	end
end

function BuyAllPets()
	local buyEvent = ReplicatedStorage:FindFirstChild("BuyPetEvent") or ReplicatedStorage:FindFirstChild("RequestBuyAll")
	if buyEvent then
		buyEvent:FireServer("All") 
	end
end
