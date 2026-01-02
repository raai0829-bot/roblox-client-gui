local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local camera = game.Workspace.CurrentCamera
local runService = game:GetService("RunService")
local playersService = game:GetService("Players")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TestGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Name = "MainBox"
frame.Size = UDim2.new(0, 500, 0, 250)
frame.Position = UDim2.new(0.5, -250, 0.45, -125)
frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
frame.BorderSizePixel = 0
frame.Visible = true
frame.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 12)
uiCorner.Parent = frame

local centerLine = Instance.new("Frame")
centerLine.Size = UDim2.new(0, 2, 0.9, 0)
centerLine.Position = UDim2.new(0.5, -1, 0.05, 0)
centerLine.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
centerLine.BorderSizePixel = 0
centerLine.Parent = frame

local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 50, 0, 50)
toggleButton.Position = UDim2.new(0.5, -310, 0.45, -25)
toggleButton.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
toggleButton.BorderSizePixel = 0
toggleButton.Text = "≡"
toggleButton.Font = Enum.Font.SourceSansBold
toggleButton.TextColor3 = Color3.new(1, 1, 1)
toggleButton.TextSize = 35
toggleButton.Parent = screenGui

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(1, 0)
btnCorner.Parent = toggleButton

local playerButton = Instance.new("TextButton")
playerButton.Size = UDim2.new(0.45, 0, 0, 40)
playerButton.Position = UDim2.new(0.025, 0, 0.05, 0)
playerButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
playerButton.Text = "Player"
playerButton.TextColor3 = Color3.new(1, 1, 1)
playerButton.TextSize = 18
playerButton.Font = Enum.Font.SourceSansBold
playerButton.Parent = frame
Instance.new("UICorner", playerButton).CornerRadius = UDim.new(0, 8)

local visualsButton = Instance.new("TextButton")
visualsButton.Size = UDim2.new(0.45, 0, 0, 40)
visualsButton.Position = UDim2.new(0.025, 0, 0.22, 0)
visualsButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
visualsButton.Text = "Visuals"
visualsButton.TextColor3 = Color3.new(1, 1, 1)
visualsButton.TextSize = 18
visualsButton.Font = Enum.Font.SourceSansBold
visualsButton.Parent = frame
Instance.new("UICorner", visualsButton).CornerRadius = UDim.new(0, 8)

local scrollingFrame = Instance.new("ScrollingFrame")
scrollingFrame.Size = UDim2.new(0.45, 0, 0.9, 0)
scrollingFrame.Position = UDim2.new(0.525, 0, 0.05, 0)
scrollingFrame.BackgroundTransparency = 1
scrollingFrame.BorderSizePixel = 0
scrollingFrame.ScrollBarThickness = 4
scrollingFrame.Visible = true
scrollingFrame.Parent = frame

local visualsContent = Instance.new("Frame")
visualsContent.Size = UDim2.new(0.45, 0, 0.9, 0)
visualsContent.Position = UDim2.new(0.525, 0, 0.05, 0)
visualsContent.BackgroundTransparency = 1
visualsContent.Visible = false
visualsContent.Parent = frame

local function createBtn(text, pos, size, parent, color)
local btn = Instance.new("TextButton")
btn.Size = size
btn.Position = pos
btn.BackgroundColor3 = color or Color3.fromRGB(60, 60, 60)
btn.Text = text
btn.Font = Enum.Font.SourceSansBold
btn.TextColor3 = Color3.new(1, 1, 1)
btn.TextSize = 16
btn.Parent = parent
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
return btn
end

local fovBtn = createBtn("FOV 120", UDim2.new(0, 0, 0, 0), UDim2.new(0.6, 0, 0, 35), scrollingFrame)
local fovRes = createBtn("RESET", UDim2.new(0.65, 0, 0, 0), UDim2.new(0.35, 0, 0, 35), scrollingFrame, Color3.fromRGB(150, 0, 0))

local walkBtn = createBtn("Walk", UDim2.new(0, 0, 0, 40), UDim2.new(0.4, 0, 0, 35), scrollingFrame)
local walkInput = Instance.new("TextBox")
walkInput.Size = UDim2.new(0.55, 0, 0, 35)
walkInput.Position = UDim2.new(0.45, 0, 0, 40)
walkInput.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
walkInput.Text = "16"
walkInput.TextColor3 = Color3.new(1, 1, 1)
walkInput.Font = Enum.Font.SourceSansBold
walkInput.TextSize = 16
walkInput.Parent = scrollingFrame
Instance.new("UICorner", walkInput).CornerRadius = UDim.new(0, 6)

local jumpBtn = createBtn("Jump", UDim2.new(0, 0, 0, 80), UDim2.new(0.4, 0, 0, 35), scrollingFrame)
local jumpInput = Instance.new("TextBox")
jumpInput.Size = UDim2.new(0.55, 0, 0, 35)
jumpInput.Position = UDim2.new(0.45, 0, 0, 80)
jumpInput.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
jumpInput.Text = "50"
jumpInput.TextColor3 = Color3.new(1, 1, 1)
jumpInput.Font = Enum.Font.SourceSansBold
jumpInput.TextSize = 16
jumpInput.Parent = scrollingFrame
Instance.new("UICorner", jumpInput).CornerRadius = UDim.new(0, 6)

local infJumpLabel = Instance.new("TextLabel")
infJumpLabel.Size = UDim2.new(0.6, 0, 0, 35)
infJumpLabel.Position = UDim2.new(0, 0, 0, 120)
infJumpLabel.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
infJumpLabel.Text = "Inf Jump"
infJumpLabel.TextColor3 = Color3.new(1, 1, 1)
infJumpLabel.Font = Enum.Font.SourceSansBold
infJumpLabel.TextSize = 16
infJumpLabel.Parent = scrollingFrame
Instance.new("UICorner", infJumpLabel).CornerRadius = UDim.new(0, 6)
local infJumpToggle = createBtn("OFF", UDim2.new(0.65, 0, 0, 120), UDim2.new(0.35, 0, 0, 35), scrollingFrame, Color3.fromRGB(150, 0, 0))

local noclipLabel = Instance.new("TextLabel")
noclipLabel.Size = UDim2.new(0.6, 0, 0, 35)
noclipLabel.Position = UDim2.new(0, 0, 0, 160)
noclipLabel.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
noclipLabel.Text = "Noclip"
noclipLabel.TextColor3 = Color3.new(1, 1, 1)
noclipLabel.Font = Enum.Font.SourceSansBold
noclipLabel.TextSize = 16
noclipLabel.Parent = scrollingFrame
Instance.new("UICorner", noclipLabel).CornerRadius = UDim.new(0, 6)
local noclipToggle = createBtn("OFF", UDim2.new(0.65, 0, 0, 160), UDim2.new(0.35, 0, 0, 35), scrollingFrame, Color3.fromRGB(150, 0, 0))

local tpHeader = Instance.new("TextLabel")
tpHeader.Size = UDim2.new(1, 0, 0, 25)
tpHeader.Position = UDim2.new(0, 0, 0, 200)
tpHeader.BackgroundTransparency = 1
tpHeader.Text = "--- Teleport ---"
tpHeader.TextColor3 = Color3.new(1, 1, 1)
tpHeader.Font = Enum.Font.SourceSansBold
tpHeader.TextSize = 14
tpHeader.Parent = scrollingFrame

local tpList = Instance.new("Frame")
tpList.Size = UDim2.new(1, 0, 0, 0)
tpList.Position = UDim2.new(0, 0, 0, 230)
tpList.BackgroundTransparency = 1
tpList.Parent = scrollingFrame

local function updateTPList()
for _, child in pairs(tpList:GetChildren()) do child:Destroy() end
local count = 0
for _, p in pairs(playersService:GetPlayers()) do
if p ~= player then
local pBtn = createBtn(p.DisplayName, UDim2.new(0, 0, 0, count * 50), UDim2.new(1, 0, 0, 45), tpList, Color3.fromRGB(50, 50, 50))
pBtn.TextXAlignment = Enum.TextXAlignment.Left
pBtn.TextSize = 14
Instance.new("UIPadding", pBtn).PaddingLeft = UDim.new(0, 50)
local img = Instance.new("ImageLabel", pBtn)
img.Size, img.Position = UDim2.new(0, 35, 0, 35), UDim2.new(0, -45, 0, 5)
img.Image = playersService:GetUserThumbnailAsync(p.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
Instance.new("UICorner", img).CornerRadius = UDim.new(1, 0)
pBtn.MouseButton1Click:Connect(function()
if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
player.Character:MoveTo(p.Character.HumanoidRootPart.Position)
end
end)
count = count + 1
end
end
scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 240 + (count * 50))
end

local currentWalk, currentJump, currentFov = 16, 50, 70
local infJumpActive, noclipActive = false, false
local espEnabled, iconEnabled, nameEnabled, dotEnabled = false, false, false, false

local function applyPlayerSettings()
local char = player.Character
if char then
local hum = char:WaitForChild("Humanoid", 5)
if hum then
hum.WalkSpeed = currentWalk
hum.UseJumpPower = true
hum.JumpPower = currentJump
end
end
camera.FieldOfView = currentFov
end

player.CharacterAdded:Connect(function()
task.wait(0.5)
applyPlayerSettings()
end)

local espBtn = createBtn("Fast Rainbow: OFF", UDim2.new(0.05, 0, 0, 0), UDim2.new(0.9, 0, 0, 35), visualsContent, Color3.fromRGB(150, 0, 0))
local iconBtn = createBtn("Head Icon: OFF", UDim2.new(0.05, 0, 0.18, 0), UDim2.new(0.9, 0, 0, 35), visualsContent, Color3.fromRGB(150, 0, 0))
local nameBtn = createBtn("Show Name: OFF", UDim2.new(0.05, 0, 0.36, 0), UDim2.new(0.9, 0, 0, 35), visualsContent, Color3.fromRGB(150, 0, 0))
local dotBtn = createBtn("Red Dot: OFF", UDim2.new(0.05, 0, 0.54, 0), UDim2.new(0.9, 0, 0, 35), visualsContent, Color3.fromRGB(150, 0, 0))

local function toggle(btn, var, text)
var = not var
btn.Text = text .. (var and ": ON" or ": OFF")
btn.BackgroundColor3 = var and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(150, 0, 0)
return var
end

local function clean(name)
for _, p in pairs(playersService:GetPlayers()) do
if p.Character then
local head = p.Character:FindFirstChild("Head")
if head and head:FindFirstChild(name) then head[name]:Destroy() end
if p.Character:FindFirstChild(name) then p.Character[name]:Destroy() end
end
end
end

runService.RenderStepped:Connect(function()
local rainbow = Color3.fromHSV(tick() % 0.8 / 0.8, 1, 1)
if noclipActive and player.Character then
for _, v in pairs(player.Character:GetDescendants()) do
if v:IsA("BasePart") then v.CanCollide = false end
end
end
for _, p in pairs(playersService:GetPlayers()) do
if p ~= player and p.Character and p.Character:FindFirstChild("Head") then
local head = p.Character.Head
if espEnabled then
local hl = p.Character:FindFirstChild("ESPHl") or Instance.new("Highlight", p.Character)
hl.Name = "ESPHl"
hl.FillColor, hl.OutlineColor, hl.FillTransparency = rainbow, rainbow, 0.5
end
if iconEnabled and not head:FindFirstChild("HeadIconGui") then
local bg = Instance.new("BillboardGui", head)
bg.Name = "HeadIconGui"
bg.Size, bg.StudsOffset, bg.AlwaysOnTop = UDim2.new(0, 40, 0, 40), Vector3.new(0, 3, 0), true
local img = Instance.new("ImageLabel", bg)
img.Size, img.BackgroundTransparency, img.Image = UDim2.new(1, 0, 1, 0), 1, playersService:GetUserThumbnailAsync(p.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
Instance.new("UICorner", img).CornerRadius = UDim.new(1, 0)
end
if nameEnabled and not head:FindFirstChild("NameGui") then
local bg = Instance.new("BillboardGui", head)
bg.Name = "NameGui"
bg.Size, bg.StudsOffset, bg.AlwaysOnTop = UDim2.new(0, 200, 0, 50), Vector3.new(0, 4.5, 0), true
local lbl = Instance.new("TextLabel", bg)
lbl.Size, lbl.BackgroundTransparency, lbl.Text, lbl.TextColor3, lbl.TextScaled, lbl.Font = UDim2.new(1, 0, 1, 0), 1, p.DisplayName, Color3.new(1, 1, 1), true, Enum.Font.SourceSansBold
end
if dotEnabled and not head:FindFirstChild("DotGui") then
local bg = Instance.new("BillboardGui", head)
bg.Name = "DotGui"
bg.Size, bg.StudsOffset, bg.AlwaysOnTop = UDim2.new(0, 15, 0, 15), Vector3.new(0, 2.2, 0), true
local d = Instance.new("Frame", bg)
d.Size, d.BackgroundColor3, d.BorderSizePixel = UDim2.new(1, 0, 1, 0), Color3.new(1, 0, 0), 0
Instance.new("UICorner", d).CornerRadius = UDim.new(1, 0)
end
end
end
end)

playerButton.MouseButton1Click:Connect(function() scrollingFrame.Visible, visualsContent.Visible = true, false updateTPList() end)
visualsButton.MouseButton1Click:Connect(function() scrollingFrame.Visible, visualsContent.Visible = false, true end)
toggleButton.MouseButton1Click:Connect(function() frame.Visible = not frame.Visible end)
fovBtn.MouseButton1Click:Connect(function() currentFov = 120 camera.FieldOfView = 120 end)
fovRes.MouseButton1Click:Connect(function() currentFov = 70 camera.FieldOfView = 70 end)
walkBtn.MouseButton1Click:Connect(function() currentWalk = 16 walkInput.Text = "16" if player.Character and player.Character:FindFirstChild("Humanoid") then player.Character.Humanoid.WalkSpeed = 16 end end)
walkInput.FocusLost:Connect(function() currentWalk = tonumber(walkInput.Text) or 16 if player.Character and player.Character:FindFirstChild("Humanoid") then player.Character.Humanoid.WalkSpeed = currentWalk end end)
jumpBtn.MouseButton1Click:Connect(function() currentJump = 50 jumpInput.Text = "50" if player.Character and player.Character:FindFirstChild("Humanoid") then player.Character.Humanoid.JumpPower = 50 end end)
jumpInput.FocusLost:Connect(function() currentJump = tonumber(jumpInput.Text) or 50 if player.Character and player.Character:FindFirstChild("Humanoid") then player.Character.Humanoid.UseJumpPower = true player.Character.Humanoid.JumpPower = currentJump end end)
game:GetService("UserInputService").JumpRequest:Connect(function() if infJumpActive and player.Character:FindFirstChildOfClass("Humanoid") then player.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping") end end)
infJumpToggle.MouseButton1Click:Connect(function() infJumpActive = not infJumpActive infJumpToggle.Text = infJumpActive and "ON" or "OFF" infJumpToggle.BackgroundColor3 = infJumpActive and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(150, 0, 0) end)
noclipToggle.MouseButton1Click:Connect(function() noclipActive = not noclipActive noclipToggle.Text = noclipActive and "ON" or "OFF" noclipToggle.BackgroundColor3 = noclipActive and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(150, 0, 0) end)
espBtn.MouseButton1Click:Connect(function() espEnabled = toggle(espBtn, espEnabled, "Fast Rainbow") if not espEnabled then clean("ESPHl") end end)
iconBtn.MouseButton1Click:Connect(function() iconEnabled = toggle(iconBtn, iconEnabled, "Head Icon") if not iconEnabled then clean("HeadIconGui") end end)
nameBtn.MouseButton1Click:Connect(function() nameEnabled = toggle(nameBtn, nameEnabled, "Show Name") if not nameEnabled then clean("NameGui") end end)
dotBtn.MouseButton1Click:Connect(function() dotEnabled = toggle(dotBtn, dotEnabled, "Red Dot") if not dotEnabled then clean("DotGui") end end)
playersService.PlayerAdded:Connect(updateTPList)
playersService.PlayerRemoving:Connect(updateTPList)
updateTPList()
applyPlayerSettings
