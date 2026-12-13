-- EXAMINATION Helper v2.1 (RIF/Raid TP + D-Zero Tunnels / Arthur Sim + Class + Weapon Fix + Visual Plushies + ESP)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterPack = game:GetService("StarterPack")

local LocalPlayer = Players.LocalPlayer

local State = {
 EnemyEsp = false,
 ObjectiveEsp = false,
 ZoneEsp = false,
 AutoInteract = false,
 AutoZoneInteract = false,
 Fullbright = false,
 VisualPlushies = false,
 InfiniteHp = false,
 CustomHpValue = 200,
 InteractDist = 11
}

local SavedLighting = {
 Brightness = Lighting.Brightness,
 ClockTime = Lighting.ClockTime,
 FogEnd = Lighting.FogEnd,
 GlobalShadows = Lighting.GlobalShadows,
 Ambient = Lighting.Ambient
}

-- ===================== БЕЗОПАСНЫЙ UI =====================
local function resolveGuiParent()
 local target = nil
 pcall(function()
  if typeof(gethui) == "function" then
   target = gethui()
  end
 end)
 if not target then
  pcall(function()
   target = game:GetService("CoreGui")
  end)
 end
 if not target then
  target = LocalPlayer:WaitForChild("PlayerGui")
 end
 return target
end

local GuiRoot = resolveGuiParent()

for _, holder in ipairs({GuiRoot, LocalPlayer:FindFirstChild("PlayerGui")}) do
 if holder then
  local existing = holder:FindFirstChild("ExaminationDeltaGui")
  if existing then
   existing:Destroy()
  end
 end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ExaminationDeltaGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = GuiRoot

local MAIN_HEIGHT = 380
local Window = Instance.new("Frame")
Window.Size = UDim2.new(0, 240, 0, MAIN_HEIGHT)
Window.Position = UDim2.new(0.04, 0, 0.16, 0)
Window.BackgroundColor3 = Color3.fromRGB(18, 20, 25)
Window.BorderSizePixel = 0
Window.Active = true
Window.Draggable = true
Window.ClipsDescendants = true
Window.Parent = ScreenGui

Instance.new("UICorner", Window).CornerRadius = UDim.new(0, 10)

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 34)
TopBar.BackgroundColor3 = Color3.fromRGB(28, 32, 40)
TopBar.BorderSizePixel = 0
TopBar.Parent = Window

Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 10)

local Caption = Instance.new("TextLabel")
Caption.Size = UDim2.new(1, -44, 1, 0)
Caption.Position = UDim2.new(0, 10, 0, 0)
Caption.BackgroundTransparency = 1
Caption.Text = "EXAMINATION // ADMIN V2.1"
Caption.TextColor3 = Color3.fromRGB(235, 242, 250)
Caption.Font = Enum.Font.GothamBold
Caption.TextSize = 13
Caption.TextXAlignment = Enum.TextXAlignment.Left
Caption.Parent = TopBar

local ToggleSizeBtn = Instance.new("TextButton")
ToggleSizeBtn.Size = UDim2.new(0, 26, 0, 24)
ToggleSizeBtn.Position = UDim2.new(1, -32, 0, 5)
ToggleSizeBtn.BackgroundColor3 = Color3.fromRGB(44, 50, 62)
ToggleSizeBtn.Text = "-"
ToggleSizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleSizeBtn.Font = Enum.Font.GothamBold
ToggleSizeBtn.TextSize = 15
ToggleSizeBtn.Parent = TopBar

Instance.new("UICorner", ToggleSizeBtn).CornerRadius = UDim.new(0, 6)

local Body = Instance.new("Frame")
Body.Size = UDim2.new(1, 0, 1, -34)
Body.Position = UDim2.new(0, 0, 0, 34)
Body.BackgroundTransparency = 1
Body.Parent = Window

local minimized = false
ToggleSizeBtn.MouseButton1Click:Connect(function()
 minimized = not minimized
 ToggleSizeBtn.Text = minimized and "+" or "-"
 Body.Visible = not minimized
 Window.Size = minimized and UDim2.new(0, 240, 0, 34) or UDim2.new(0, 240, 0, MAIN_HEIGHT)
end)

local nextRow = 1
local function addSwitch(label, onChange)
 local row = nextRow
 nextRow += 1

 local btn = Instance.new("TextButton")
 btn.Size = UDim2.new(0.5, -10, 0, 32)

local col = (row - 1) % 2
 local line = math.floor((row - 1) / 2)
 btn.Position = UDim2.new(col == 0 and 0 or 0.5, col == 0 and 8 or 2, 0, 6 + line * 38)
 btn.BackgroundColor3 = Color3.fromRGB(32, 36, 46)
 btn.Text = label .. ": OFF"
 btn.TextColor3 = Color3.fromRGB(220, 226, 236)
 btn.Font = Enum.Font.GothamSemibold
 btn.TextSize = 11
 btn.Parent = Body

 Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

 local active = false
 btn.MouseButton1Click:Connect(function()
  active = not active
  btn.Text = label .. (active and ": ON" or ": OFF")
  btn.BackgroundColor3 = active and Color3.fromRGB(40, 120, 86) or Color3.fromRGB(32, 36, 46)
  onChange(active)
 end)
end

local function addAction(label, onClick)
 local row = nextRow
 nextRow += 1

 local btn = Instance.new("TextButton")
 btn.Size = UDim2.new(0.5, -10, 0, 32)
 local col = (row - 1) % 2
 local line = math.floor((row - 1) / 2)
 btn.Position = UDim2.new(col == 0 and 0 or 0.5, col == 0 and 8 or 2, 0, 6 + line * 38)
 btn.BackgroundColor3 = Color3.fromRGB(44, 48, 66)
 btn.Text = label
 btn.TextColor3 = Color3.fromRGB(235, 240, 255)
 btn.Font = Enum.Font.GothamSemibold
 btn.TextSize = 11
 btn.Parent = Body

 Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

 btn.MouseButton1Click:Connect(function()
  pcall(onClick)
 end)
end

local InfoLabel = Instance.new("TextLabel")
InfoLabel.Size = UDim2.new(1, -16, 0, 24)
InfoLabel.Position = UDim2.new(0, 8, 1, -28)
InfoLabel.BackgroundTransparency = 1
InfoLabel.Text = "Ready"
InfoLabel.TextColor3 = Color3.fromRGB(150, 165, 185)
InfoLabel.Font = Enum.Font.Gotham
InfoLabel.TextSize = 11
InfoLabel.TextXAlignment = Enum.TextXAlignment.Left
InfoLabel.Parent = Body

local function setStatus(msg)
 InfoLabel.Text = tostring(msg)
end

-- ===================== АДМИН-ФУНКЦИИ V2.1 =====================
local function getAnyCFrame(obj)
 if not obj or not obj.Parent then return nil end
 if obj:IsA("BasePart") or obj:IsA("SpawnLocation") then
  return obj.CFrame + Vector3.new(0, 3.5, 0)
 elseif obj:IsA("Model") then
  local ok, cf = pcall(function() return obj:GetPivot() end)
  if ok and typeof(cf) == "CFrame" then
   return cf + Vector3.new(0, 3.5, 0)
  end
  local part = obj:FindFirstChildWhichIsA("BasePart", true)
  if part then return part.CFrame + Vector3.new(0, 3.5, 0) end
 elseif obj:IsA("Attachment") then
  return obj.WorldCFrame + Vector3.new(0, 3.5, 0)
 end
 return nil
end

local function isDZeroOrArthurName(nameStr)
 local lname = string.lower(tostring(nameStr or ""))
 if string.find(lname, "d%-zero", 1, false)
  or string.find(lname, "dzero", 1, true)
  or string.find(lname, "tunnel", 1, true)
  or string.find(lname, "arthur", 1, true)
  or string.find(lname, "simulation", 1, true)
  or string.find(lname, "sim", 1, true) then
  return true
 end
 return false
end

local function findRifOrRaidSpawn()
 local rifMatch, raidMatch, fallbackSpawn = nil, nil, nil
 pcall(function()
  for _, desc in ipairs(Workspace:GetDescendants()) do
   local lname = string.lower(desc.Name)
   local cf = getAnyCFrame(desc)
   if cf then
    if string.find(lname, "rif") then
     rifMatch = cf
    elseif string.find(lname, "raid") then
     raidMatch = cf
    elseif desc:IsA("SpawnLocation") and not fallbackSpawn then
     fallbackSpawn = cf
    end
   end
  end
 end)
 return rifMatch or raidMatch or fallbackSpawn, (rifMatch and "RIF") or (raidMatch and "RAID") or (fallbackSpawn and "Spawn") or nil
end

local function findDZeroOrArthurSpawn()
 local dZeroMatch, tunnelMatch, arthurMatch, simMatch, fallbackSpawn = nil, nil, nil, nil, nil
 pcall(function()
  for _, desc in ipairs(Workspace:GetDescendants()) do
   local lname = string.lower(desc.Name)
   local cf = getAnyCFrame(desc)
   if cf then
    if string.find(lname, "d%-zero", 1, false) or string.find(lname, "dzero", 1, true) then

dZeroMatch = cf
    elseif string.find(lname, "tunnel", 1, true) then
     tunnelMatch = cf
    elseif string.find(lname, "arthur", 1, true) then
     arthurMatch = cf
    elseif string.find(lname, "simulation", 1, true) or string.find(lname, "sim", 1, true) then
     simMatch = cf
    elseif desc:IsA("SpawnLocation") and not fallbackSpawn then
     fallbackSpawn = cf
    end
   end
  end
 end)

 if dZeroMatch then return dZeroMatch, "D-Zero" end
 if tunnelMatch then return tunnelMatch, "Tunnel" end
 if arthurMatch then return arthurMatch, "Arthur" end
 if simMatch then return simMatch, "Arthur Sim" end
 if fallbackSpawn then return fallbackSpawn, "Spawn" end
 return nil, nil
end

local function teleportToRifRaid()
 local char = LocalPlayer.Character
 local root = char and char:FindFirstChild("HumanoidRootPart")
 if not root then
  setStatus("No root part")
  return
 end

 local cf, tag = findRifOrRaidSpawn()
 if cf then
  root.CFrame = cf
  setStatus("TP -> " .. tostring(tag))
 else
  setStatus("RIF/Raid point not found")
 end
end

local function teleportToDZeroOrArthur()
 local char = LocalPlayer.Character
 local root = char and char:FindFirstChild("HumanoidRootPart")
 if not root then
  setStatus("No root part")
  return
 end

 local cf, tag = findDZeroOrArthurSpawn()
 if cf then
  root.CFrame = cf
  setStatus("TP -> " .. tostring(tag))
 else
  setStatus("D-Zero / Arthur point not found")
 end
end

local function applyCustomHp()
 local char = LocalPlayer.Character
 local hum = char and char:FindFirstChildOfClass("Humanoid")
 if hum then
  pcall(function()
   hum.MaxHealth = State.CustomHpValue
   hum.Health = State.CustomHpValue
  end)
 end
end

local classPresets = {"Assault", "Medic", "Engineer", "Recon", "Juggernaut", "Security", "Scientist"}
local classIndex = 0

local function trySetClass()
 classIndex = (classIndex % #classPresets) + 1
 local targetClass = classPresets[classIndex]
 local firedRemote = false

 pcall(function()
  LocalPlayer:SetAttribute("Class", targetClass)
  LocalPlayer:SetAttribute("SelectedClass", targetClass)
  LocalPlayer:SetAttribute("Role", targetClass)
  if LocalPlayer.Character then
   LocalPlayer.Character:SetAttribute("Class", targetClass)
   LocalPlayer.Character:SetAttribute("Role", targetClass)
  end

  for _, container in ipairs({LocalPlayer, LocalPlayer.Character}) do
   if container then
    for _, name in ipairs({"Class", "SelectedClass", "Role"}) do
     local valObj = container:FindFirstChild(name)
     if valObj and (valObj:IsA("StringValue") or valObj:IsA("ObjectValue")) then
      valObj.Value = targetClass
     end
    end
   end
  end

  for _, folder in ipairs({ReplicatedStorage, Workspace, LocalPlayer:FindFirstChild("PlayerGui")}) do
   if folder then
    for _, desc in ipairs(folder:GetDescendants()) do
     local n = string.lower(desc.Name)
     if string.find(n, "class") or string.find(n, "role") or string.find(n, "morph") or string.find(n, "select") then
      if desc:IsA("RemoteEvent") then
       pcall(function() desc:FireServer(targetClass) end)
       firedRemote = true
      elseif desc:IsA("RemoteFunction") then
       pcall(function() desc:InvokeServer(targetClass) end)
       firedRemote = true
      end
     end
    end
   end
  end
 end)

 setStatus((firedRemote and "Class sent: " or "Class local: ") .. targetClass)
end

local weaponCursor = 0

local function equipAndActivateTool(tool)
 local char = LocalPlayer.Character
 local hum = char and char:FindFirstChildOfClass("Humanoid")
 if not (char and hum and tool) then return false end

 local usable = false
 pcall(function()
  tool.Enabled = true
  hum:EquipTool(tool)
  task.wait(0.08)
  tool:Activate()
  usable = true

  for _, desc in ipairs(tool:GetDescendants()) do
   if desc:IsA("RemoteEvent") then
    pcall(function() desc:FireServer() end)
   end
  end
 end)
 return usable
end

local function giveAndUseWeapon()
 local backpack = LocalPlayer:FindFirstChild("Backpack")
 local char = LocalPlayer.Character
 if not (backpack and char) then
  setStatus("Missing Backpack/Char")
  return
 end

local tools = {}
 pcall(function()
  for _, src in ipairs({ReplicatedStorage, StarterPack, Lighting, Workspace}) do
   for _, desc in ipairs(src:GetDescendants()) do
    if desc:IsA("Tool") then
     table.insert(tools, desc)
    end
   end
  end
 end)

 if #tools == 0 then
  setStatus("No Tool templates found")
  return
 end

 weaponCursor = (weaponCursor % #tools) + 1
 local template = tools[weaponCursor]

 local clone = nil
 local ok = pcall(function()
  clone = template:Clone()
  clone.Parent = backpack
 end)

 if not ok or not clone then
  setStatus("Clone blocked by client/server")
  return
 end

 local activated = equipAndActivateTool(clone)
 if activated then
  setStatus("Equipped: " .. clone.Name)
 else
  setStatus("Cloned (server-locked): " .. clone.Name)
 end
end

-- ===================== ВИЗУАЛЬНЫЕ ПЛЮШКИ В ЛОББИ =====================
local visualPlushFolder = nil
local plushPalette = {
 {color = Color3.fromRGB(255, 125, 155), ear = Color3.fromRGB(255, 185, 200)},
 {color = Color3.fromRGB(130, 185, 255), ear = Color3.fromRGB(185, 215, 255)},
 {color = Color3.fromRGB(255, 215, 90), ear = Color3.fromRGB(255, 235, 150)},
 {color = Color3.fromRGB(165, 125, 255), ear = Color3.fromRGB(205, 180, 255)},
}

local function buildPlushModel(spec, index)
 local model = Instance.new("Model")
 model.Name = "VisualPlush_" .. tostring(index)

 local torso = Instance.new("Part")
 torso.Name = "Torso"
 torso.Shape = Enum.PartType.Ball
 torso.Size = Vector3.new(1.5, 1.6, 1.4)
 torso.Material = Enum.Material.SmoothPlastic
 torso.Color = spec.color
 torso.Anchored = true
 torso.CanCollide = false
 torso.Parent = model

 local head = Instance.new("Part")
 head.Name = "Head"
 head.Shape = Enum.PartType.Ball
 head.Size = Vector3.new(1.3, 1.3, 1.3)
 head.Material = Enum.Material.SmoothPlastic
 head.Color = spec.color
 head.Position = torso.Position + Vector3.new(0, 1.25, 0)
 head.Anchored = true
 head.CanCollide = false
 head.Parent = model

 for _, side in ipairs({-0.5, 0.5}) do
  local ear = Instance.new("Part")
  ear.Name = "Ear"
  ear.Shape = Enum.PartType.Ball
  ear.Size = Vector3.new(0.55, 0.55, 0.45)
  ear.Material = Enum.Material.SmoothPlastic
  ear.Color = spec.ear
  ear.Position = head.Position + Vector3.new(side, 0.55, 0)
  ear.Anchored = true
  ear.CanCollide = false
  ear.Parent = model
 end

 model.PrimaryPart = torso
 return model
end

local function clearVisualPlushies()
 if visualPlushFolder then
  visualPlushFolder:Destroy()
  visualPlushFolder = nil
 end
end

local function spawnVisualPlushies()
 clearVisualPlushies()
 local char = LocalPlayer.Character
 local root = char and char:FindFirstChild("HumanoidRootPart")
 if not root then return end

 local folder = Instance.new("Folder")
 folder.Name = "VisualLobbyPlushies"
 folder.Parent = Workspace
 visualPlushFolder = folder

 local baseCF = root.CFrame * CFrame.new(0, -1.6, -4.5)
 for i, spec in ipairs(plushPalette) do
  local plush = buildPlushModel(spec, i)
  local offsetX = (i - (#plushPalette + 1) * 0.5) * 2.1
  plush:PivotTo(baseCF * CFrame.new(offsetX, 0, 0))
  plush.Parent = folder
 end
end

local function unlockPlushUiVisually()
 local pgui = LocalPlayer:FindFirstChild("PlayerGui")
 if not pgui then return end

 pcall(function()
  for _, desc in ipairs(pgui:GetDescendants()) do
   if desc:IsDescendantOf(ScreenGui) then continue end
   if desc:IsA("TextLabel") or desc:IsA("TextButton") then
    local lower = string.lower(desc.Text or "")
    local ancestorNames = string.lower(desc:GetFullName())
    if string.find(ancestorNames, "plush") or string.find(ancestorNames, "toy") then
     if string.find(lower, "lock") or string.find(lower, "buy") or string.find(lower, "???") or string.find(lower, "закрыт") or string.find(lower, "куп") then
      desc.Text = "Owned (Visual)"

desc.TextColor3 = Color3.fromRGB(115, 240, 165)
     end
    end
   elseif desc:IsA("ImageLabel") or desc:IsA("ImageButton") then
    local lowerName = string.lower(desc.Name)
    if string.find(lowerName, "lock") or string.find(lowerName, "padlock") then
     desc.Visible = false
    end
   end
  end
 end)
end

-- ===================== ПОИСК И ПОДСВЕТКА =====================
local function isPlayerModel(model)
 for _, plr in ipairs(Players:GetPlayers()) do
  if plr.Character == model then
   return true
  end
 end
 return false
end

local cachedEnemies = {}
local cachedObjectives = {}
local cachedZones = {}
local cachedPrompts = {}

local function isZoneRelatedPrompt(prompt, part)
 local textBlob = string.lower(
  tostring(prompt.Name) .. " " ..
  tostring(prompt.ActionText) .. " " ..
  tostring(prompt.ObjectText) .. " " ..
  tostring(part and part:GetFullName() or "")
 )
 return isDZeroOrArthurName(textBlob)
end

local function scanWorld()
 local enemies = {}
 local objectives = {}
 local zones = {}
 local prompts = {}

 pcall(function()
  for _, obj in ipairs(Workspace:GetDescendants()) do
   if obj:IsA("ProximityPrompt") then
    local part = obj.Parent:IsA("BasePart") and obj.Parent or obj:FindFirstAncestorWhichIsA("BasePart")
    if part then
     table.insert(prompts, {
      prompt = obj,
      part = part,
      isZone = isZoneRelatedPrompt(obj, part)
     })
    end
   elseif obj:IsA("Humanoid") and obj.Parent and obj.Parent:IsA("Model") then
    local model = obj.Parent
    if not isPlayerModel(model) and obj.Health > 0 then
     table.insert(enemies, model)
    end
   elseif obj:IsA("Model") or obj:IsA("BasePart") then
    if not isPlayerModel(obj) then
     local n = string.lower(obj.Name)
     if string.find(n, "generator") or string.find(n, "gen") or string.find(n, "valve") or string.find(n, "keycard") or string.find(n, "fuse") then
      table.insert(objectives, obj)
     elseif isDZeroOrArthurName(n) then
      table.insert(zones, obj)
     end
    end
   end
  end
 end)

 cachedEnemies = enemies
 cachedObjectives = objectives
 cachedZones = zones
 cachedPrompts = prompts
end

task.spawn(function()
 while true do
  scanWorld()
  task.wait(2.5)
 end
end)

local function clearHighlightsByName(tag)
 pcall(function()
  for _, desc in ipairs(Workspace:GetDescendants()) do
   if desc:IsA("Highlight") and desc.Name == tag then
    desc:Destroy()
   end
  end
 end)
end

local function refreshEsp()
 if State.EnemyEsp then
  for _, enemy in ipairs(cachedEnemies) do
   if enemy and enemy.Parent and not enemy:FindFirstChild("ExamEnemyHl") then
    pcall(function()
     local hl = Instance.new("Highlight")
     hl.Name = "ExamEnemyHl"
     hl.FillColor = Color3.fromRGB(255, 65, 65)
     hl.OutlineColor = Color3.fromRGB(255, 210, 210)
     hl.FillTransparency = 0.65
     hl.Parent = enemy
    end)
   end
  end
 else
  clearHighlightsByName("ExamEnemyHl")
 end

 if State.ObjectiveEsp then
  for _, obj in ipairs(cachedObjectives) do
   if obj and obj.Parent and not obj:FindFirstChild("ExamObjHl") then
    pcall(function()
     local hl = Instance.new("Highlight")
     hl.Name = "ExamObjHl"
     hl.FillColor = Color3.fromRGB(80, 235, 150)
     hl.OutlineColor = Color3.fromRGB(215, 255, 230)
     hl.FillTransparency = 0.7
     hl.Parent = obj
    end)
   end
  end
 else
  clearHighlightsByName("ExamObjHl")
 end

 if State.ZoneEsp then
  for _, zone in ipairs(cachedZones) do
   if zone and zone.Parent and not zone:FindFirstChild("ExamZoneHl") then
    pcall(function()
     local hl = Instance.new("Highlight")
     hl.Name = "ExamZoneHl"
     hl.FillColor = Color3.fromRGB(115, 175, 255)
     hl.OutlineColor = Color3.fromRGB(220, 238, 255)
     hl.FillTransparency = 0.68
     hl.Parent = zone
    end)
   end
  end
 else
  clearHighlightsByName("ExamZoneHl")
 end
end

-- ===================== АВТО-ВЗАИМОДЕЙСТВИЕ =====================
local function triggerPrompt(prompt)
 pcall(function()
  if typeof(fireproximityprompt) == "function" then
   fireproximityprompt(prompt)
  else
   prompt:InputHoldBegin()
   task.delay(0.08, function()
    pcall(function() prompt:InputHoldEnd() end)
   end)
  end
 end)
end

task.spawn(function()
 while true do
  task.wait(0.3)
  if State.AutoInteract or State.AutoZoneInteract then
   local char = LocalPlayer.Character
   local root = char and char:FindFirstChild("HumanoidRootPart")
   if root then
    for _, entry in ipairs(cachedPrompts) do
     local prompt = entry.prompt
     local part = entry.part
     if prompt and prompt.Enabled and part and part.Parent then
      local allowed = State.AutoInteract or (State.AutoZoneInteract and entry.isZone)
      if allowed and (part.Position - root.Position).Magnitude <= State.InteractDist then
       triggerPrompt(prompt)
      end
     end
    end
   end
  end
 end
end)

-- ===================== ЦИКЛ ОБНОВЛЕНИЯ =====================
local lastPlushUiTick = 0

RunService.Heartbeat:Connect(function()
 pcall(function()
  refreshEsp()

  if State.InfiniteHp then
   applyCustomHp()
  end

  if State.VisualPlushies and os.clock() - lastPlushUiTick > 1.5 then
   lastPlushUiTick = os.clock()
   unlockPlushUiVisually()
  end

  if State.Fullbright then
   Lighting.Brightness = 2
   Lighting.ClockTime = 14
   Lighting.FogEnd = 100000
   Lighting.GlobalShadows = false
   Lighting.Ambient = Color3.fromRGB(165, 165, 165)
  end
 end)
end)

-- ===================== КНОПКИ МЕНЮ =====================
addAction("TP RIF / Raid", teleportToRifRaid)
addAction("TP D-Zero / Arthur", teleportToDZeroOrArthur)

addSwitch("HP 200", function(v)
 State.InfiniteHp = v
 if v then
  applyCustomHp()
  setStatus("HP set to " .. tostring(State.CustomHpValue))
 else
  setStatus("HP lock OFF")
 end
end)

addAction("Set Class", trySetClass)
addAction("Give Weapon", giveAndUseWeapon)

addSwitch("Enemy ESP", function(v)
 State.EnemyEsp = v
 if not v then clearHighlightsByName("ExamEnemyHl") end
end)

addSwitch("Objective ESP", function(v)
 State.ObjectiveEsp = v
 if not v then clearHighlightsByName("ExamObjHl") end
end)

addSwitch("Zone ESP", function(v)
 State.ZoneEsp = v
 if not v then clearHighlightsByName("ExamZoneHl") end
end)

addSwitch("Auto Interact", function(v)
 State.AutoInteract = v
end)

addSwitch("Auto D-Zero/Art", function(v)
 State.AutoZoneInteract = v
 setStatus(v and "Auto D-Zero/Arthur ON" or "Auto D-Zero/Arthur OFF")
end)

addSwitch("Fullbright", function(v)
 State.Fullbright = v
 if not v then
  for prop, val in pairs(SavedLighting) do
   Lighting[prop] = val
  end
 end
end)

addSwitch("Visual Plushies", function(v)
 State.VisualPlushies = v
 if v then
  spawnVisualPlushies()
  unlockPlushUiVisually()
 else
  clearVisualPlushies()
 end
end)
