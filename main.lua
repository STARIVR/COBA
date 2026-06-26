-- TUNGGU GAME LOADING 100%
if not game:IsLoaded() then game.Loaded:Wait() end

local plr = game.Players.LocalPlayer
local PlayerGui = plr:WaitForChild("PlayerGui", 10)
local uis = game:GetService("UserInputService")
local vu = game:GetService("VirtualUser")
local vim = game:GetService("VirtualInputManager")
local rs = game:GetService("RunService")

if PlayerGui:FindFirstChild("STARGOD_ULTIMATE_PANEL") then 
    PlayerGui.STARGOD_ULTIMATE_PANEL:Destroy() 
end

-- ==========================================
-- UI INTERFACE
-- ==========================================
local SG = Instance.new("ScreenGui", PlayerGui)
SG.Name = "STARGOD_ULTIMATE_PANEL"; SG.ResetOnSpawn = false; SG.IgnoreGuiInset = true

local function drag(gui)
    local dragToggle, dragStart, startPos
    gui.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragToggle = true; dragStart = input.Position; startPos = gui.Position
        end
    end)
    uis.InputChanged:Connect(function(input)
        if dragToggle and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local delta = input.Position - dragStart
            gui.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    uis.InputEnded:Connect(function(input) dragToggle = false end)
end

local OpenBtn = Instance.new("TextButton", SG)
OpenBtn.Size = UDim2.new(0, 45, 0, 45); OpenBtn.Position = UDim2.new(0.02, 0, 0.15, 0)
OpenBtn.BackgroundColor3 = Color3.fromRGB(20, 22, 33); OpenBtn.Text = "ST"
OpenBtn.TextColor3 = Color3.fromRGB(0, 255, 150); OpenBtn.Font = Enum.Font.GothamBold; OpenBtn.TextSize = 16
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(1, 0)
local StrokeBtn = Instance.new("UIStroke", OpenBtn); StrokeBtn.Color = Color3.fromRGB(0, 255, 150); StrokeBtn.Thickness = 2
drag(OpenBtn)

local Main = Instance.new("Frame", SG)
Main.Size = UDim2.new(0, 420, 0, 180); Main.Position = UDim2.new(0.2, 0, 0.2, 0)
Main.BackgroundColor3 = Color3.fromRGB(15, 16, 22); Main.BackgroundTransparency = 0.1
Main.Visible = false; Main.ClipsDescendants = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)
local StrokeMain = Instance.new("UIStroke", Main); StrokeMain.Color = Color3.fromRGB(55, 60, 80); StrokeMain.Thickness = 1.5
drag(Main)

OpenBtn.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
    OpenBtn.Text = Main.Visible and "X" or "ST"
    OpenBtn.TextColor3 = Main.Visible and Color3.fromRGB(255, 75, 75) or Color3.fromRGB(0, 255, 150)
    StrokeBtn.Color = OpenBtn.TextColor3
end)

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 35); Title.BackgroundTransparency = 1; Title.Text = "★ STARGOD PREMIUM V25 - ANALOG FIX ★"
Title.TextColor3 = Color3.fromRGB(255, 255, 255); Title.Font = Enum.Font.GothamBlack; Title.TextSize = 12

local Container = Instance.new("Frame", Main)
Container.Size = UDim2.new(1, -20, 1, -65); Container.Position = UDim2.new(0, 10, 0, 35)
Container.BackgroundTransparency = 1
local Layout = Instance.new("UIGridLayout", Container)
Layout.CellSize = UDim2.new(0.48, 0, 0, 40); Layout.CellPadding = UDim2.new(0, 10, 0, 10)

local Stat = Instance.new("TextLabel", Main)
Stat.Size = UDim2.new(1, -20, 0, 20); Stat.Position = UDim2.new(0, 10, 1, -25); Stat.BackgroundTransparency = 1
Stat.Text = "Status: Idle"; Stat.TextColor3 = Color3.fromRGB(150, 155, 175); Stat.Font = Enum.Font.Gotham; Stat.TextSize = 11; Stat.TextXAlignment = Enum.TextXAlignment.Left

-- ==========================================
-- SYSTEM FLAGS
-- ==========================================
local F = { Replay = false, Battle = false, Bump = false, ShinyCatch = false }

local function MakeToggle(txt, key)
    local b = Instance.new("TextButton", Container)
    b.BackgroundColor3 = Color3.fromRGB(28, 31, 46); b.Text = "  " .. txt .. " [ OFF ]"
    b.TextColor3 = Color3.fromRGB(185, 190, 210); b.Font = Enum.Font.GothamSemibold; b.TextSize = 11; b.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)

    b.MouseButton1Click:Connect(function()
        F[key] = not F[key]
        b.Text = "  " .. txt .. (F[key] and " [ ON ]" or " [ OFF ]")
        b.BackgroundColor3 = F[key] and Color3.fromRGB(0, 165, 95) or Color3.fromRGB(28, 31, 46)
        b.TextColor3 = F[key] and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(185, 190, 210)
    end)
end

MakeToggle("Auto Replay", "Replay")
MakeToggle("Auto Attack", "Battle")
MakeToggle("Auto Bump", "Bump")
MakeToggle("Auto Shiny Catch", "ShinyCatch")

-- ==========================================
-- ENGINE ACTIONS
-- ==========================================
pcall(function()
    plr.Idled:Connect(function()
        vu:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
        task.wait(1); vu:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    end)
end)

local function ClickButtonRaw(target)
    if not target then return end
    pcall(function()
        local absPos = target.AbsolutePosition; local absSize = target.AbsoluteSize
        vim:SendMouseButtonEvent(absPos.X + (absSize.X / 2), absPos.Y + (absSize.Y / 2) + 36, 0, true, game, 1)
        task.wait(0.05)
        vim:SendMouseButtonEvent(absPos.X + (absSize.X / 2), absPos.Y + (absSize.Y / 2) + 36, 0, false, game, 1)
    end)
    pcall(function() if firesignal then firesignal(target.MouseButton1Click); firesignal(target.Activated) end end)
end

local function ClickUI(txt)
    local found = false
    for _, ui in ipairs(PlayerGui:GetDescendants()) do
        if (ui:IsA("TextButton") or ui:IsA("TextLabel")) and ui.Visible and ui.Text then
            if string.find(string.lower(ui.Text), string.lower(txt)) then
                local target = ui:IsA("TextLabel") and ui.Parent or ui
                if target:IsA("GuiButton") then ClickButtonRaw(target); found = true; break end
            end
        end
    end
    return found
end

local function getNearestMonster()
    local char = plr.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    local closestMonster = nil; local shortestDistance = 500
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj ~= char and not game.Players:GetPlayerFromCharacter(obj) then
            local root = obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart
            local hum = obj:FindFirstChildOfClass("Humanoid")
            if root and hum and hum.Health > 0 then
                local dist = (root.Position - hrp.Position).Magnitude
                if dist < shortestDistance then shortestDistance = dist; closestMonster = root end
            end
        end
    end
    return closestMonster
end

-- ==========================================
-- SOLUSI: MANIPULASI MOVEDIRECTION LANGSUNG
-- ==========================================
local function ForceMoveDirection(direction)
    -- direction: Vector3 normalized
    local char = plr.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    
    if not humanoid then return false end
    
    -- METHOD 1: Manipulasi MoveDirection melalui Humanoid
    -- Humanoid memiliki MoveDirection yang bisa dimanipulasi
    local success = false
    
    pcall(function()
        -- Set MoveDirection langsung (jika read-only, ini akan gagal)
        humanoid.MoveDirection = direction
        success = true
    end)
    
    -- METHOD 2: Fire MoveDirection changed event
    pcall(function()
        local moveDirConn = humanoid:GetPropertyChangedSignal("MoveDirection")
        if moveDirConn then
            -- Force trigger event
            humanoid:SetAttribute("_ForceMove", direction)
        end
    end)
    
    -- METHOD 3: Manipulasi humanoid root part velocity
    pcall(function()
        if hrp then
            local velocity = direction * 16 -- Kecepatan walk normal
            hrp.Velocity = velocity
            success = true
        end
    end)
    
    -- METHOD 4: Kirim input melalui UserInputService (jika ada)
    pcall(function()
        -- Simulasi input keyboard untuk bergerak
        local keyMap = {
            [Vector3.new(1,0,0)] = Enum.KeyCode.D,
            [Vector3.new(-1,0,0)] = Enum.KeyCode.A,
            [Vector3.new(0,0,1)] = Enum.KeyCode.W,
            [Vector3.new(0,0,-1)] = Enum.KeyCode.S,
        }
        
        -- Cari key terdekat dengan arah
        local closestKey = nil
        local closestDist = math.huge
        for dir, key in pairs(keyMap) do
            local dist = (direction - dir).Magnitude
            if dist < closestDist then
                closestDist = dist
                closestKey = key
            end
        end
        
        if closestKey then
            vim:SendKeyEvent(true, closestKey, false, game)
            task.wait(0.1)
            vim:SendKeyEvent(false, closestKey, false, game)
        end
    end)
    
    -- METHOD 5: Akses ControlModule langsung
    pcall(function()
        local pm = plr.PlayerScripts:FindFirstChild("PlayerModule")
        if pm then
            local cm = pm:FindFirstChild("ControlModule")
            if cm then
                -- Coba akses TouchMove atau TouchStarted
                if cm.TouchMove then
                    cm.TouchMove:Fire(direction)
                end
                if cm.Move then
                    cm.Move:Fire(direction)
                end
            end
        end
    end)
    
    return success
end

-- ==========================================
-- FUNGSI BUMP DENGAN FORCE MOVEDIRECTION
-- ==========================================
local function BumpMonster(monsterPart)
    local char = plr.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    
    if not monsterPart or not hrp or not humanoid then return false end
    
    -- Dapatkan arah ke monster
    local direction = (monsterPart.Position - hrp.Position).Unit
    
    Stat.Text = "Status: Force Move ke " .. monsterPart.Parent.Name
    
    -- 1. Teleport dekat monster
    local offset = CFrame.new(0, 0, 3)
    hrp.CFrame = monsterPart.CFrame * offset
    task.wait(0.05)
    
    -- 2. Set kecepatan tinggi
    humanoid.WalkSpeed = 30
    
    -- 3. Kirim MoveTo
    humanoid:MoveTo(monsterPart.Position)
    
    -- 4. FORCE MOVEDIRECTION - METODE BARU!
    for i = 1, 10 do
        ForceMoveDirection(direction)
        task.wait(0.05)
    end
    
    -- 5. Force touch
    pcall(function()
        if firetouchinterest then
            for i = 1, 15 do
                firetouchinterest(hrp, monsterPart, 0)
                task.wait(0.02)
                firetouchinterest(hrp, monsterPart, 1)
                task.wait(0.02)
            end
        end
    end)
    
    -- 6. Gerakan bolak-balik dengan ForceMoveDirection
    for i = 1, 5 do
        humanoid:MoveTo(monsterPart.Position)
        ForceMoveDirection(direction)
        task.wait(0.05)
        
        -- Arah berlawanan
        ForceMoveDirection(-direction)
        task.wait(0.05)
    end
    
    -- 7. Lompat
    humanoid.Jump = true
    task.wait(0.1)
    
    -- 8. Final force
    ForceMoveDirection(direction)
    task.wait(0.2)
    
    return true
end

-- ==========================================
-- MAIN THREAD
-- ==========================================
task.spawn(function()
    while true do
        task.wait(0.3)
        pcall(function()
            local char = plr.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local humanoid = char and char:FindFirstChildOfClass("Humanoid")

            if not char or not hrp or not humanoid then return end

            -- ==========================================
            -- 1. DETEKSI LAYAR CATCH
            -- ==========================================
            local inCatchScreen = false
            local exitBtn = nil

            for _, ui in ipairs(PlayerGui:GetDescendants()) do
                if ui:IsA("TextLabel") and ui.Text then
                    local txt = string.lower(ui.Text)
                    if string.find(txt, "obtain rate") or string.find(txt, "catch%(") then
                        if ui.AbsolutePosition.X > 0 then inCatchScreen = true end
                    end
                    if ui.Text == "C" then
                        if ui.Parent and ui.Parent:IsA("GuiButton") and ui.AbsolutePosition.X > 0 then
                            exitBtn = ui.Parent
                            inCatchScreen = true
                        end
                    end
                end
            end

            if inCatchScreen then
                if F.ShinyCatch then
                    local isShiny = false

                    if hrp then
                        for _, obj in pairs(workspace:GetChildren()) do
                            if obj:IsA("Model") and obj ~= char then
                                local root = obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart
                                if root and (root.Position - hrp.Position).Magnitude < 100 then
                                    if not obj:FindFirstChild("Owner") and not obj:FindFirstChild("PlayerOwner") then
                                        local n = string.lower(obj.Name)
                                        if string.find(n, "shiny") or string.find(n, "prismatic") then isShiny = true end
                                        if obj:FindFirstChild("Shiny") or obj:FindFirstChild("Prismatic") then isShiny = true end
                                        for _, desc in ipairs(obj:GetDescendants()) do
                                            if desc:IsA("ParticleEmitter") then
                                                local dn = string.lower(desc.Name)
                                                if string.find(dn, "shiny") or string.find(dn, "prismatic") then isShiny = true end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end

                    if isShiny then
                        Stat.Text = "Status: SHINY! Mengambil Bola..."

                        local balls = {}
                        local camX = workspace.CurrentCamera.ViewportSize.X
                        for _, ui in ipairs(PlayerGui:GetDescendants()) do
                            if ui:IsA("GuiButton") and ui.AbsolutePosition.X > camX * 0.70 and ui.AbsoluteSize.Y > 30 and ui.AbsoluteSize.Y < 150 then
                                local isBall = true
                                for _, d in ipairs(ui:GetDescendants()) do
                                    if d:IsA("TextLabel") and (d.Text == "AUTO" or d.Text == "C" or d.Text == "V") then isBall = false end
                                end
                                if isBall then table.insert(balls, ui) end
                            end
                        end

                        table.sort(balls, function(a, b) return a.AbsolutePosition.Y < b.AbsolutePosition.Y end)

                        if #balls >= 3 then
                            local targetBall = balls[3]
                            if #balls >= 4 then
                                local amt4 = 0
                                for _, d in ipairs(balls[4].Parent:GetDescendants()) do
                                    if d:IsA("TextLabel") and tonumber(d.Text) then amt4 = tonumber(d.Text) end
                                end
                                if amt4 > 0 then targetBall = balls[4] end
                            end

                            ClickButtonRaw(targetBall)
                            task.wait(0.5)
                            vim:SendKeyEvent(true, Enum.KeyCode.E, false, game)
                            task.wait(0.1)
                            vim:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                        end
                    else
                        Stat.Text = "Status: Ampas. Keluar Sekarang!"
                        if exitBtn then ClickButtonRaw(exitBtn) end
                        task.wait(0.2)
                        vim:SendKeyEvent(true, Enum.KeyCode.C, false, game)
                        task.wait(0.1)
                        vim:SendKeyEvent(false, Enum.KeyCode.C, false, game)
                    end
                    task.wait(2)
                end
                return 
            end

            -- ==========================================
            -- 2. DUNGEON & OVERWORLD LOGIC
            -- ==========================================
            if F.Replay then
                if ClickUI("Replay") then Stat.Text = "Status: Replaying Dungeon..."; task.wait(2) end
            end

            if F.Battle then
                ClickUI("AUTO")
            end

            -- ==========================================
            -- 3. AUTO BUMP DENGAN FORCE MOVEDIRECTION
            -- ==========================================
            if F.Bump then
                if hrp and humanoid and not hrp.Anchored then
                    local target = getNearestMonster()
                    if target then
                        Stat.Text = "Status: Menabrak " .. target.Parent.Name
                        local success = BumpMonster(target)
                        if success then
                            Stat.Text = "Status: Berhasil Menabrak!"
                            task.wait(0.5)
                        else
                            Stat.Text = "Status: Gagal, Coba Lagi..."
                            task.wait(0.3)
                        end
                    else
                        Stat.Text = "Status: Menunggu Monster..."
                        if humanoid.WalkSpeed ~= 16 then
                            humanoid.WalkSpeed = 16
                        end
                    end
                elseif hrp and hrp.Anchored then
                    Stat.Text = "Status: Dalam Pertarungan..."
                end
            end
        end)
    end
end)