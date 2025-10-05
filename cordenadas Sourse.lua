local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local head = character:WaitForChild("Head")

local billboardGui = Instance.new("BillboardGui")
billboardGui.Name = "CoordinatesDisplay"
billboardGui.Adornee = head
billboardGui.Size = UDim2.new(0, 200, 0, 50)
billboardGui.StudsOffset = Vector3.new(0, -1.5, 0)
billboardGui.AlwaysOnTop = true
billboardGui.Parent = head

local textLabel = Instance.new("TextLabel")
textLabel.BackgroundTransparency = 1
textLabel.Size = UDim2.new(1, 0, 1, 0)
textLabel.Font = Enum.Font.SourceSansBold
textLabel.TextSize = 24
textLabel.TextColor3 = Color3.fromHex("#E32600")
textLabel.TextStrokeTransparency = 0.5
textLabel.TextWrapped = true
textLabel.TextYAlignment = Enum.TextYAlignment.Bottom
textLabel.Parent = billboardGui

local function updateCoordinates()
    local pos = character.PrimaryPart and character.PrimaryPart.Position or head.Position
    local coordsText = string.format("X: %.1f Y: %.1f Z: %.1f", pos.X, pos.Y, pos.Z)
    textLabel.Text = coordsText
end

RunService.RenderStepped:Connect(updateCoordinates)
