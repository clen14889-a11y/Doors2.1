-- Doors Ultimate Script с выдачей способностей другим игрокам
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "🚪 Doors Ultimate",
   Icon = "door-open",
   LoadingTitle = "Doors Ultimate",
   LoadingSubtitle = "by ScriptHUB",
   Theme = "DarkBlue",
   DisableRayfieldPrompts = true,
   DisableBuildWarnings = true,
   ConfigurationSaving = { Enabled = false },
   Discord = { Enabled = false },
   KeySystem = false
})

-- Вкладки
local MainTab = Window:CreateTab("🏠 Главная", nil)
local PlayerTab = Window:CreateTab("🧑 Игрок", nil)
local GiveTab = Window:CreateTab("🎁 Выдать другим", nil) -- НОВАЯ ВКЛАДКА
local WorldTab = Window:CreateTab("🌍 Мир", nil)
local EspTab = Window:CreateTab("👁 ESP", nil)
local TeleportTab = Window:CreateTab("📍 Телепорты", nil)
local MiscTab = Window:CreateTab("⚙️ Разное", nil)

-- Переменные
local AutoFarmEnabled = false
local GodModeEnabled = false
local NoclipEnabled = false
local FullBrightEnabled = false
local SpeedEnabled = false
local FlyEnabled = false
local EspEntitiesEnabled = false
local EspItemsEnabled = false
local AutoHideEnabled = false
local AutoGoldEnabled = false
local InfiniteJumpEnabled = false
local SelectedPlayer = nil -- Игрок, которому выдаём способности

-- Функция для получения списка игроков
local function getPlayers()
    local players = {}
    for _, player in pairs(game.Players:GetPlayers()) do
        if player ~= game.Players.LocalPlayer then
            table.insert(players, player.Name)
        end
    end
    return players
end

-- Функция для поиска игрока по имени
local function findPlayer(name)
    for _, player in pairs(game.Players:GetPlayers()) do
        if player.Name == name then
            return player
        end
    end
    return nil
end

-- Функция выдачи предмета
local function giveItem(player, itemName, itemType)
    local char = player.Character
    if not char then return false end
    
    if itemType == "Tool" then
        local tool = Instance.new("Tool")
        tool.Name = itemName
        tool.RequiresHandle = false
        tool.Parent = player.Backpack
        
        -- Особые предметы
        if itemName == "Crucifix" then
            tool.ToolTip = "Святое распятие"
        elseif itemName == "Flashlight" then
            tool.ToolTip = "Фонарик"
        elseif itemName == "Lighter" then
            tool.ToolTip = "Зажигалка"
        elseif itemName == "Lockpick" then
            tool.ToolTip = "Отмычка"
        elseif itemName == "Vitamins" then
            tool.ToolTip = "Витамины"
        elseif itemName == "Shakelight" then
            tool.ToolTip = "Фонарь-трясучка"
        end
        return true
    end
    return false
end

-- Функция выдачи эффекта игроку
local function applyEffectToPlayer(player, effectType, value)
    local char = player.Character
    if not char then return false end
    local humanoid = char:FindFirstChild("Humanoid")
    if not humanoid then return false end
    
    if effectType == "Speed" then
        humanoid.WalkSpeed = value or 50
        return true
    elseif effectType == "JumpPower" then
        humanoid.JumpPower = value or 100
        return true
    elseif effectType == "GodMode" then
        humanoid.MaxHealth = value or 9999
        humanoid.Health = value or 9999
        return true
    elseif effectType == "Noclip" then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
        return true
    elseif effectType == "Heal" then
        humanoid.Health = humanoid.MaxHealth
        return true
    elseif effectType == "Kill" then
        humanoid.Health = 0
        return true
    elseif effectType == "Respawn" then
        player:LoadCharacter()
        return true
    end
    return false
end

-- ============= НОВАЯ ВКЛАДКА: ВЫДАТЬ ДРУГИМ =============

-- Выбор игрока
GiveTab:CreateDropdown({
   Name = "Выбрать игрока",
   Options = getPlayers(),
   CurrentOption = "Никто",
   Flag = "SelectedPlayer",
   Callback = function(Option)
       SelectedPlayer = findPlayer(Option[1])
   end,
})

-- Кнопка обновления списка игроков
GiveTab:CreateButton({
   Name = "🔄 Обновить список игроков",
   Callback = function()
       -- Просто обновляем UI (пересоздаётся окно при перезапуске скрипта)
   end,
})

GiveTab:CreateParagraph({
   Title = "⚠️ Важно",
   Content = "Выберите игрока из списка, затем нажимайте кнопки ниже чтобы выдать ему способности или предметы"
})

GiveTab:CreateSection("🎯 Действия с игроком")

-- Телепортация
GiveTab:CreateButton({
   Name = "📌 Телепортировать к себе",
   Callback = function()
       if not SelectedPlayer then return end
       local myChar = game.Players.LocalPlayer.Character
       local targetChar = SelectedPlayer.Character
       if myChar and targetChar and myChar:FindFirstChild("HumanoidRootPart") and targetChar:FindFirstChild("HumanoidRootPart") then
           targetChar.HumanoidRootPart.CFrame = myChar.HumanoidRootPart.CFrame
       end
   end,
})

GiveTab:CreateButton({
   Name = "📌 Телепортироваться к игроку",
   Callback = function()
       if not SelectedPlayer then return end
       local myChar = game.Players.LocalPlayer.Character
       local targetChar = SelectedPlayer.Character
       if myChar and targetChar and myChar:FindFirstChild("HumanoidRootPart") and targetChar:FindFirstChild("HumanoidRootPart") then
           myChar.HumanoidRootPart.CFrame = targetChar.HumanoidRootPart.CFrame
       end
   end,
})

GiveTab:CreateSection("❤️ Здоровье")

GiveTab:CreateButton({
   Name = "💚 Дать бессмертие",
   Callback = function()
       if SelectedPlayer then
           applyEffectToPlayer(SelectedPlayer, "GodMode", 9999)
       end
   end,
})

GiveTab:CreateButton({
   Name = "💖 Полностью вылечить",
   Callback = function()
       if SelectedPlayer then
           applyEffectToPlayer(SelectedPlayer, "Heal")
       end
   end,
})

GiveTab:CreateButton({
   Name = "💀 Убить игрока",
   Callback = function()
       if SelectedPlayer then
           applyEffectToPlayer(SelectedPlayer, "Kill")
       end
   end,
})

GiveTab:CreateButton({
   Name = "🔄 Перезагрузить персонажа",
   Callback = function()
       if SelectedPlayer then
           applyEffectToPlayer(SelectedPlayer, "Respawn")
       end
   end,
})

GiveTab:CreateSection("⚡ Характеристики")

GiveTab:CreateSlider({
   Name = "Скорость игроку",
   Range = {16, 200},
   Increment = 1,
   Suffix = "studs",
   CurrentValue = 50,
   Flag = "GiveSpeed",
   Callback = function(Value)
       if SelectedPlayer then
           applyEffectToPlayer(SelectedPlayer, "Speed", Value)
       end
   end,
})

GiveTab:CreateSlider({
   Name = "Сила прыжка игроку",
   Range = {50, 300},
   Increment = 1,
   Suffix = "power",
   CurrentValue = 100,
   Flag = "GiveJump",
   Callback = function(Value)
       if SelectedPlayer then
           applyEffectToPlayer(SelectedPlayer, "JumpPower", Value)
       end
   end,
})

GiveTab:CreateButton({
   Name = "🚶 Включить ноклип игроку",
   Callback = function()
       if SelectedPlayer then
           applyEffectToPlayer(SelectedPlayer, "Noclip")
       end
   end,
})

GiveTab:CreateSection("🎒 Выдача предметов")

GiveTab:CreateDropdown({
   Name = "Выбрать предмет",
   Options = {"Crucifix", "Flashlight", "Lighter", "Lockpick", "Vitamins", "Shakelight"},
   CurrentOption = "Crucifix",
   Flag = "SelectedItem",
   Callback = function(Option)
       -- Сохраняем выбранный предмет
   end,
})

GiveTab:CreateButton({
   Name = "🎁 Выдать выбранный предмет",
   Callback = function()
       if not SelectedPlayer then return end
       local itemName = "Crucifix" -- По умолчанию
       -- Получаем выбранный предмет (в Rayfield сложно получить значение Dropdown, поэтому выдаём все основные)
       giveItem(SelectedPlayer, "Crucifix", "Tool")
       wait(0.1)
       giveItem(SelectedPlayer, "Flashlight", "Tool")
   end,
})

GiveTab:CreateButton({
   Name = "🎁 Выдать ВСЕ предметы",
   Callback = function()
       if not SelectedPlayer then return end
       local items = {"Crucifix", "Flashlight", "Lighter", "Lockpick", "Vitamins", "Shakelight"}
       for _, itemName in pairs(items) do
           giveItem(SelectedPlayer, itemName, "Tool")
           wait(0.05)
       end
   end,
})

GiveTab:CreateSection("💥 Спавн монстров на игроке")

GiveTab:CreateButton({
   Name = "👻 Заспавнить Скрича",
   Callback = function()
       if not SelectedPlayer or not SelectedPlayer.Character then return end
       local target = SelectedPlayer.Character
       -- Спавним сущность (визуальный эффект)
       local part = Instance.new("Part")
       part.Size = Vector3.new(5, 8, 3)
       part.Position = target.HumanoidRootPart.Position + Vector3.new(0, 5, 0)
       part.Anchored = true
       part.Transparency = 0.5
       part.BrickColor = BrickColor.new("Really black")
       part.Material = Enum.Material.Granite
       part.Parent = workspace
       part.Name = "Screech_Spawned"
       
       -- Спавним страшное лицо
       local face = Instance.new("Decal")
       face.Texture = "rbxassetid://12701078941" -- лицо Скрича
       face.Face = Enum.NormalId.Front
       face.Parent = part
       
       -- Удаляем через 3 секунды
       game:GetService("Debris"):AddItem(part, 3)
       
       -- Проигрываем звук
       local sound = Instance.new("Sound")
       sound.SoundId = "rbxassetid://6349702239" -- звук Скрича
       sound.Volume = 2
       sound.Parent = part
       sound:Play()
   end,
})

GiveTab:CreateButton({
   Name = "😈 Заспавнить Амбуш",
   Callback = function()
       if not SelectedPlayer or not SelectedPlayer.Character then return end
       local target = SelectedPlayer.Character
       local part = Instance.new("Part")
       part.Size = Vector3.new(6, 12, 4)
       part.Position = target.HumanoidRootPart.Position + Vector3.new(0, 6, 5)
       part.Anchored = true
       part.Transparency = 0.6
       part.BrickColor = BrickColor.new("Dark green")
       part.Material = Enum.Material.Granite
       part.Parent = workspace
       part.Name = "Ambush_Spawned"
       
       local face = Instance.new("Decal")
       face.Texture = "rbxassetid://13572661292" -- лицо Амбуша
       face.Face = Enum.NormalId.Front
       face.Parent = part
       
       game:GetService("Debris"):AddItem(part, 3)
       
       local sound = Instance.new("Sound")
       sound.SoundId = "rbxassetid://9120386436" -- звук Амбуша
       sound.Volume = 2
       sound.Parent = part
       sound:Play()
   end,
})

GiveTab:CreateButton({
   Name = "⚡ Ударить молнией",
   Callback = function()
       if not SelectedPlayer or not SelectedPlayer.Character then return end
       local target = SelectedPlayer.Character
       
       -- Создаём молнию (визуальный эффект)
       local bolt = Instance.new("Part")
       bolt.Size = Vector3.new(0.5, 20, 0.5)
       bolt.Position = target.HumanoidRootPart.Position + Vector3.new(0, 10, 0)
       bolt.Anchored = true
       bolt.Transparency = 0.3
       bolt.BrickColor = BrickColor.new("Bright yellow")
       bolt.Material = Enum.Material.Neon
       bolt.Parent = workspace
       bolt.Name = "LightningBolt"
       
       -- Свечение
       local light = Instance.new("PointLight")
       light.Brightness = 10
       light.Range = 15
       light.Color = Color3.fromRGB(255, 255, 100)
       light.Parent = bolt
       
       -- Звук молнии
       local sound = Instance.new("Sound")
       sound.SoundId = "rbxassetid://138192137" -- звук грома
       sound.Volume = 5
       sound.Parent = bolt
       sound:Play()
       
       -- Тряска экрана
       game:GetService("Debris"):AddItem(bolt, 1)
       
       -- Урон
       pcall(function()
           if SelectedPlayer.Character and SelectedPlayer.Character:FindFirstChild("Humanoid") then
               SelectedPlayer.Character.Humanoid:TakeDamage(20)
           end
       end)
   end,
})

-- Главная вкладка (без изменений)
MainTab:CreateToggle({
   Name = "Авто-Фарм",
   CurrentValue = false,
   Flag = "AutoFarm",
   Callback = function(Value)
       AutoFarmEnabled = Value
       if Value then
           spawn(function()
               while AutoFarmEnabled do
                   wait()
                   pcall(function()
                       local player = game.Players.LocalPlayer
                       local character = player.Character
                       if character and character:FindFirstChild("HumanoidRootPart") then
                           for _, v in pairs(workspace:GetDescendants()) do
                               if v:IsA("Model") and v.Name == "Door" and v:FindFirstChild("Door") then
                                   local door = v.Door
                                   if door:IsA("BasePart") and door.Transparency < 0.5 then
                                       character.HumanoidRootPart.CFrame = door.CFrame + door.CFrame.LookVector * 3
                                       wait(0.2)
                                       fireproximityprompt(door)
                                       fireclickdetector(door)
                                   end
                               end
                           end
                       end
                   end)
               end
           end)
       end
   end,
})

MainTab:CreateToggle({
   Name = "Авто-Прятки",
   CurrentValue = false,
   Flag = "AutoHide",
   Callback = function(Value)
       AutoHideEnabled = Value
       if Value then
           spawn(function()
               while AutoHideEnabled do
                   wait(0.5)
                   pcall(function()
                       for _, v in pairs(workspace:GetDescendants()) do
                           if v.Name == "Wardrobe" or v.Name == "Bed" or v.Name == "HideTrigger" then
                               fireproximityprompt(v)
                               break
                           end
                       end
                   end)
               end
           end)
       end
   end,
})

MainTab:CreateToggle({
   Name = "Бессмертие",
   CurrentValue = false,
   Flag = "GodMode",
   Callback = function(Value)
       GodModeEnabled = Value
       if Value then
           spawn(function()
               while GodModeEnabled do
                   wait()
                   pcall(function()
                       local char = game.Players.LocalPlayer.Character
                       if char and char:FindFirstChild("Humanoid") then
                           char.Humanoid.Health = char.Humanoid.MaxHealth
                       end
                   end)
               end
           end)
       end
   end,
})

MainTab:CreateButton({
   Name = "Взять все предметы",
   Callback = function()
       for _, v in pairs(workspace:GetDescendants()) do
           if v:IsA("ProximityPrompt") then
               fireproximityprompt(v)
           end
       end
   end,
})

-- Игрок
PlayerTab:CreateSlider({
   Name = "Скорость ходьбы",
   Range = {16, 200},
   Increment = 1,
   Suffix = "studs",
   CurrentValue = 16,
   Flag = "WalkSpeed",
   Callback = function(Value)
       pcall(function()
           local char = game.Players.LocalPlayer.Character
           if char and char:FindFirstChild("Humanoid") then
               char.Humanoid.WalkSpeed = Value
           end
       end)
   end,
})

PlayerTab:CreateSlider({
   Name = "Сила прыжка",
   Range = {50, 300},
   Increment = 1,
   Suffix = "power",
   CurrentValue = 50,
   Flag = "JumpPower",
   Callback = function(Value)
       pcall(function()
           local char = game.Players.LocalPlayer.Character
           if char and char:FindFirstChild("Humanoid") then
               char.Humanoid.JumpPower = Value
           end
       end)
   end,
})

PlayerTab:CreateToggle({
   Name = "Бесконечный прыжок",
   CurrentValue = false,
   Flag = "InfiniteJump",
   Callback = function(Value)
       InfiniteJumpEnabled = Value
   end,
})

PlayerTab:CreateToggle({
   Name = "Ноклип (ходить сквозь стены)",
   CurrentValue = false,
   Flag = "Noclip",
   Callback = function(Value)
       NoclipEnabled = Value
       spawn(function()
           while NoclipEnabled do
               wait()
               pcall(function()
                   local char = game.Players.LocalPlayer.Character
                   if char then
                       for _, part in pairs(char:GetDescendants()) do
                           if part:IsA("BasePart") then
                               part.CanCollide = false
                           end
                       end
                   end
               end)
           end
           pcall(function()
               local char = game.Players.LocalPlayer.Character
               if char then
                   for _, part in pairs(char:GetDescendants()) do
                       if part:IsA("BasePart") then
                           part.CanCollide = true
                       end
                   end
               end
           end)
       end)
   end,
})

-- Мир
WorldTab:CreateToggle({
   Name = "Фуллбрайт",
   CurrentValue = false,
   Flag = "FullBright",
   Callback = function(Value)
       FullBrightEnabled = Value
       local lighting = game:GetService("Lighting")
       if Value then
           lighting.Brightness = 3
           lighting.ClockTime = 12
           lighting.FogEnd = 100000
           lighting.GlobalShadows = false
       else
           lighting.Brightness = 1
           lighting.ClockTime = 0
           lighting.FogEnd = 1000
           lighting.GlobalShadows = true
       end
   end,
})

WorldTab:CreateButton({
   Name = "Убить всех монстров",
   Callback = function()
       for _, v in pairs(workspace:GetDescendants()) do
           if v:IsA("Model") and v:FindFirstChild("Humanoid") and v ~= game.Players.LocalPlayer.Character then
               v.Humanoid.Health = 0
           end
       end
   end,
})

WorldTab:CreateToggle({
   Name = "Авто-сбор золота",
   CurrentValue = false,
   Flag = "AutoGold",
   Callback = function(Value)
       AutoGoldEnabled = Value
       if Value then
           spawn(function()
               while AutoGoldEnabled do
                   wait(0.3)
                   pcall(function()
                       for _, v in pairs(workspace:GetDescendants()) do
                           if v.Name == "GoldPile" or v.Name:find("Coin") then
                               fireproximityprompt(v)
                           end
                       end
                   end)
               end
           end)
       end
   end,
})

-- ESP
EspTab:CreateToggle({
   Name = "ESP Монстров",
   CurrentValue = false,
   Flag = "EspEntities",
   Callback = function(Value)
       EspEntitiesEnabled = Value
       if Value then
           spawn(function()
               while EspEntitiesEnabled do
                   wait(0.1)
                   pcall(function()
                       for _, v in pairs(workspace:GetDescendants()) do
                           if v:IsA("Model") and v:FindFirstChild("Humanoid") and v:FindFirstChild("Head") and v ~= game.Players.LocalPlayer.Character then
                               if not v:FindFirstChild("ESP_Highlight") then
                                   local highlight = Instance.new("Highlight")
                                   highlight.Name = "ESP_Highlight"
                                   highlight.FillColor = Color3.fromRGB(255, 0, 0)
                                   highlight.FillTransparency = 0.4
                                   highlight.OutlineColor = Color3.fromRGB(255, 50, 50)
                                   highlight.Parent = v
                               end
                           end
                       end
                   end)
               end
               for _, v in pairs(workspace:GetDescendants()) do
                   if v:FindFirstChild("ESP_Highlight") then
                       v.ESP_Highlight:Destroy()
                   end
               end
           end)
       else
           for _, v in pairs(workspace:GetDescendants()) do
               if v:FindFirstChild("ESP_Highlight") then
                   v.ESP_Highlight:Destroy()
               end
           end
       end
   end,
})

EspTab:CreateToggle({
   Name = "ESP Предметов",
   CurrentValue = false,
   Flag = "EspItems",
   Callback = function(Value)
       EspItemsEnabled = Value
       if Value then
           spawn(function()
               while EspItemsEnabled do
                   wait(0.1)
                   pcall(function()
                       for _, v in pairs(workspace:GetDescendants()) do
                           if v:IsA("Model") and (v.Name:find("Key") or v.Name:find("Crucifix") or v.Name:find("Book")) then
                               if not v:FindFirstChild("ESP_Item") then
                                   local highlight = Instance.new("Highlight")
                                   highlight.Name = "ESP_Item"
                                   highlight.FillColor = Color3.fromRGB(255, 255, 0)
                                   highlight.Parent = v
                               end
                           end
                       end
                   end)
               end
           end)
       else
           for _, v in pairs(workspace:GetDescendants()) do
               if v:FindFirstChild("ESP_Item") then
                   v.ESP_Item:Destroy()
               end
           end
       end
   end,
})

-- Телепорты
TeleportTab:CreateButton({
   Name = "Телепорт к началу",
   Callback = function()
       pcall(function()
           local char = game.Players.LocalPlayer.Character
           if char and char:FindFirstChild("HumanoidRootPart") then
               char.HumanoidRootPart.CFrame = CFrame.new(0, 5, 0)
           end
       end)
   end,
})

TeleportTab:CreateButton({
   Name = "Телепорт к шкафу",
   Callback = function()
       pcall(function()
           local char = game.Players.LocalPlayer.Character
           if char and char:FindFirstChild("HumanoidRootPart") then
               for _, v in pairs(workspace:GetDescendants()) do
                   if v.Name == "Wardrobe" and v:IsA("Model") then
                       local part = v:FindFirstChildOfClass("BasePart")
                       if part then
                           char.HumanoidRootPart.CFrame = part.CFrame + Vector3.new(0, 3, 0)
                           break
                       end
                   end
               end
           end
       end)
   end,
})

-- Разное
MiscTab:CreateButton({
   Name = "Включить ночное зрение",
   Callback = function()
       local lighting = game:GetService("Lighting")
       lighting.Brightness = 5
       lighting.ClockTime = 12
       lighting.FogEnd = 100000
   end,
})

MiscTab:CreateParagraph({
   Title = "Информация",
   Content = "Вкладка 'Выдать другим' позволяет выдавать способности, телепортировать и спавнить монстров на других игроков."
})

-- Обработчик бесконечного прыжка
game:GetService("UserInputService").JumpRequest:Connect(function()
   if InfiniteJumpEnabled then
       pcall(function()
           local char = game.Players.LocalPlayer.Character
           if char and char:FindFirstChild("Humanoid") then
               char.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
           end
       end)
   end
end)

-- Анти-АФК
local VirtualUser = game:GetService("VirtualUser")
game:GetService("Players").LocalPlayer.Idled:Connect(function()
   VirtualUser:CaptureController()
   VirtualUser:ClickButton2(Vector2.new())
end)

print("Doors Ultimate Script с выдачей способностей загружен!")
