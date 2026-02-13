-- CARREGAMENTO DA BIBLIOTECA COM FALLBACK
local success, Library = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/Caio23sv/Fc/refs/heads/main/F"))()
end)

if not success or not Library then
    -- Criar UI alternativa
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "RoxyHub"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    
    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, 350, 0, 500)
    MainFrame.Position = UDim2.new(0.5, -175, 0.5, -250)
    MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = ScreenGui
    
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 8)
    UICorner.Parent = MainFrame
    
    local TopBar = Instance.new("Frame")
    TopBar.Size = UDim2.new(1, 0, 0, 40)
    TopBar.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    TopBar.BorderSizePixel = 0
    TopBar.Parent = MainFrame
    
    local TopCorner = Instance.new("UICorner")
    TopCorner.CornerRadius = UDim.new(0, 8)
    TopCorner.Parent = TopBar
    
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 1, 0)
    Title.Text = "ROXY HUB"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.BackgroundTransparency = 1
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 20
    Title.Parent = TopBar
    
    local Container = Instance.new("ScrollingFrame")
    Container.Size = UDim2.new(1, -20, 1, -60)
    Container.Position = UDim2.new(0, 10, 0, 50)
    Container.BackgroundTransparency = 1
    Container.ScrollBarThickness = 4
    Container.ScrollBarImageColor3 = Color3.fromRGB(140, 60, 255)
    Container.CanvasSize = UDim2.new(0, 0, 0, 0)
    Container.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Container.Parent = MainFrame
    
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 8)
    UIListLayout.Parent = Container
    
    local function CreateToggle(parent, text, default, callback)
        local ToggleFrame = Instance.new("Frame")
        ToggleFrame.Size = UDim2.new(1, 0, 0, 35)
        ToggleFrame.BackgroundTransparency = 1
        ToggleFrame.Parent = parent
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0.7, 0, 1, 0)
        Label.Text = text
        Label.TextColor3 = Color3.fromRGB(220, 220, 255)
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 16
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Parent = ToggleFrame
        
        local ToggleButton = Instance.new("Frame")
        ToggleButton.Size = UDim2.new(0, 50, 0, 25)
        ToggleButton.Position = UDim2.new(0.7, 0, 0.5, -12.5)
        ToggleButton.BackgroundColor3 = default and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(100, 100, 100)
        ToggleButton.BorderSizePixel = 0
        ToggleButton.Parent = ToggleFrame
        
        local ToggleCorner = Instance.new("UICorner")
        ToggleCorner.CornerRadius = UDim.new(1, 0)
        ToggleCorner.Parent = ToggleButton
        
        local ToggleCircle = Instance.new("Frame")
        ToggleCircle.Size = UDim2.new(0, 21, 0, 21)
        ToggleCircle.Position = default and UDim2.new(1, -23, 0.5, -10.5) or UDim2.new(0, 2, 0.5, -10.5)
        ToggleCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        ToggleCircle.BorderSizePixel = 0
        ToggleCircle.Parent = ToggleButton
        
        local CircleCorner = Instance.new("UICorner")
        CircleCorner.CornerRadius = UDim.new(1, 0)
        CircleCorner.Parent = ToggleCircle
        
        local Button = Instance.new("TextButton")
        Button.Size = UDim2.new(1, 0, 1, 0)
        Button.BackgroundTransparency = 1
        Button.Text = ""
        Button.Parent = ToggleFrame
        
        local state = default
        callback(state)
        
        Button.MouseButton1Click:Connect(function()
            state = not state
            ToggleButton.BackgroundColor3 = state and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(100, 100, 100)
            ToggleCircle.Position = state and UDim2.new(1, -23, 0.5, -10.5) or UDim2.new(0, 2, 0.5, -10.5)
            callback(state)
        end)
        
        return ToggleFrame
    end
    
    local function CreateSlider(parent, name, min, max, default, callback)
        local SliderFrame = Instance.new("Frame")
        SliderFrame.Size = UDim2.new(1, 0, 0, 50)
        SliderFrame.BackgroundTransparency = 1
        SliderFrame.Parent = parent
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(1, 0, 0, 25)
        Label.Text = name .. ": " .. default
        Label.TextColor3 = Color3.fromRGB(220, 220, 255)
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 16
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Parent = SliderFrame
        
        local SliderBg = Instance.new("Frame")
        SliderBg.Size = UDim2.new(1, 0, 0, 10)
        SliderBg.Position = UDim2.new(0, 0, 0, 30)
        SliderBg.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        SliderBg.BorderSizePixel = 0
        SliderBg.Parent = SliderFrame
        
        local SliderBgCorner = Instance.new("UICorner")
        SliderBgCorner.CornerRadius = UDim.new(1, 0)
        SliderBgCorner.Parent = SliderBg
        
        local SliderFill = Instance.new("Frame")
        SliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
        SliderFill.BackgroundColor3 = Color3.fromRGB(140, 60, 255)
        SliderFill.BorderSizePixel = 0
        SliderFill.Parent = SliderBg
        
        local SliderFillCorner = Instance.new("UICorner")
        SliderFillCorner.CornerRadius = UDim.new(1, 0)
        SliderFillCorner.Parent = SliderFill
        
        local SliderButton = Instance.new("TextButton")
        SliderButton.Size = UDim2.new(1, 0, 1, 0)
        SliderButton.BackgroundTransparency = 1
        SliderButton.Text = ""
        SliderButton.Parent = SliderBg
        
        local value = default
        callback(value)
        
        SliderButton.MouseButton1Down:Connect(function()
            local connection
            connection = game:GetService("RunService").Heartbeat:Connect(function()
                local mousePos = game:GetService("UserInputService"):GetMouseLocation()
                local absPos = SliderBg.AbsolutePosition
                local absSize = SliderBg.AbsoluteSize.X
                local relativePos = math.clamp((mousePos.X - absPos.X) / absSize, 0, 1)
                value = math.floor(min + (max - min) * relativePos)
                SliderFill.Size = UDim2.new(relativePos, 0, 1, 0)
                Label.Text = name .. ": " .. value
                callback(value)
            end)
            
            SliderButton.MouseButton1Up:Connect(function()
                connection:Disconnect()
            end)
            
            SliderButton.MouseLeave:Connect(function()
                connection:Disconnect()
            end)
        end)
    end
    
    local function CreateButton(parent, text, callback)
        local Button = Instance.new("TextButton")
        Button.Size = UDim2.new(1, 0, 0, 40)
        Button.Text = text
        Button.BackgroundColor3 = Color3.fromRGB(140, 60, 255)
        Button.TextColor3 = Color3.fromRGB(255, 255, 255)
        Button.Font = Enum.Font.GothamBold
        Button.TextSize = 16
        Button.BorderSizePixel = 0
        Button.Parent = parent
        
        local ButtonCorner = Instance.new("UICorner")
        ButtonCorner.CornerRadius = UDim.new(0, 6)
        ButtonCorner.Parent = Button
        
        Button.MouseButton1Click:Connect(callback)
        
        Button.MouseEnter:Connect(function()
            Button.BackgroundColor3 = Color3.fromRGB(170, 90, 255)
        end)
        
        Button.MouseLeave:Connect(function()
            Button.BackgroundColor3 = Color3.fromRGB(140, 60, 255)
        end)
    end
    
    local function CreateLabel(parent, text)
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(1, 0, 0, 30)
        Label.Text = "━━━━━━ " .. text .. " ━━━━━━"
        Label.TextColor3 = Color3.fromRGB(255, 200, 0)
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.GothamBold
        Label.TextSize = 16
        Label.TextStrokeTransparency = 0.8
        Label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        Label.Parent = parent
    end
    
    Library = {
        CreateWindow = function(name)
            Title.Text = name .. " HUB"
            local JanelaFallback = {}
            
            function JanelaFallback:CreateLabel(text)
                CreateLabel(Container, text)
            end
            
            function JanelaFallback:CreateToggle(text, default, callback)
                CreateToggle(Container, text, default, callback)
            end
            
            function JanelaFallback:CreateSlider(name, min, max, default, callback)
                CreateSlider(Container, name, min, max, default, callback)
            end
            
            function JanelaFallback:CreateButton(name, callback)
                CreateButton(Container, name, callback)
            end
            
            return JanelaFallback
        end
    }
end

-- BIBLIOTECA CARREGADA, INICIANDO SCRIPT
local Janela = Library:CreateWindow("Roxy")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local velocidadeAtivo, noclipAtivo = false, false
local flyState, espAtivo, espVidaAtivo = false, false, false
local flingAtivo, antiFlingAtivo = false, false
local xrayAtivo = false
local velocidadeGlobal = 16
local autoInteragirAtivo = false
local flyCarAtivo = false

local infiniteJumpEnabled = false
local jumpPowerValue = 50
local jumpHeightValue = 7.2

local invisivelAOLAtivo = false
local invisivelModule = nil

local FlyTrack, FlyLV, FlyAV, FlyAtt
local flyConnections = {}

local MAX_JUMP_POWER = 150

local originalTransparencies = {}
local conexaoXrayDescendant
local conexaoFling, conexaoAntiFling
local conexaoAutoInteragir
local jumpConnection

local promptsInteragidos = {}
local COOLDOWN_INTERACAO = 0.3
local DISTANCIA_MAXIMA = 100
local FORCAR_DISTANCIA = true

-- Touch Fling Variables
local touchFlingAtivo = false
local touchFlingThread = nil

-- Aimbot Variables
local aimbotAtivo = false
local aimbotConnection = nil
local aimbotGui = nil
local aimbotCircle = nil
local aimbotBeams = {}

-- CONFIGURAÇÕES DO AIMBOT 🎯
local AIMBOT_RADIUS = 95
local AIMBOT_COLOR = Color3.fromRGB(170, 0, 255)
local AIMBOT_STRENGTH = 0.25
local AIMBOT_SWITCH_THRESHOLD = 25

-- Função para criar o círculo do aimbot
local function CreateAimbotCircle()
    if aimbotGui then
        aimbotGui:Destroy()
    end
    
    aimbotGui = Instance.new("ScreenGui")
    aimbotGui.ResetOnSpawn = false
    aimbotGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    
    aimbotCircle = Instance.new("Frame")
    aimbotCircle.Size = UDim2.fromOffset(AIMBOT_RADIUS * 2, AIMBOT_RADIUS * 2)
    aimbotCircle.Position = UDim2.fromScale(0.5, 0.5)
    aimbotCircle.AnchorPoint = Vector2.new(0.5, 0.5)
    aimbotCircle.BackgroundTransparency = 1
    aimbotCircle.Parent = aimbotGui
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = aimbotCircle
    
    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 2
    stroke.Color = AIMBOT_COLOR
    stroke.Parent = aimbotCircle
end

-- Função para verificar se um ponto está dentro do círculo
local function InsideAimbotCircle(screenPos)
    if not aimbotCircle then return false end
    local center = Camera.ViewportSize / 2
    return (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude <= AIMBOT_RADIUS
end

-- Função para criar beams (linhas para os alvos)
local function CreateAimbotBeam()
    local beam = Instance.new("Beam")
    beam.Color = ColorSequence.new(AIMBOT_COLOR)
    beam.Width0 = 0.1
    beam.Width1 = 0.1
    beam.FaceCamera = true
    beam.Parent = workspace
    
    local a0 = Instance.new("Attachment")
    local a1 = Instance.new("Attachment")
    beam.Attachment0 = a0
    beam.Attachment1 = a1
    
    return beam, a0, a1
end

-- Função para limpar beams
local function ClearAimbotBeams()
    for player, beamData in pairs(aimbotBeams) do
        if beamData.beam then
            beamData.beam:Destroy()
        end
    end
    aimbotBeams = {}
end

-- NOVA FUNÇÃO: AIMBOT COM CÍRCULO
local function StartAimbotWithCircle()
    local currentTarget = nil
    
    aimbotConnection = RunService.RenderStepped:Connect(function()
        if not aimbotAtivo then return end
        
        local myChar = LocalPlayer.Character
        if not myChar then return end
        
        local myHead = myChar:FindFirstChild("Head")
        local myHRP = myChar:FindFirstChild("HumanoidRootPart")
        if not myHead or not myHRP then return end
        
        local camCF = Camera.CFrame
        local camPos = camCF.Position
        local camLook = camCF.LookVector
        
        local bestTarget = nil
        local bestScore = math.huge
        
        -- Verifica todos os jogadores
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local head = player.Character:FindFirstChild("Head")
                local hrp = player.Character:FindFirstChild("HumanoidRootPart")
                local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                
                if head and hrp and humanoid and humanoid.Health > 0 then
                    -- Cria/atualiza beam para este jogador
                    if not aimbotBeams[player] then
                        local beam, a0, a1 = CreateAimbotBeam()
                        aimbotBeams[player] = {
                            beam = beam,
                            a0 = a0,
                            a1 = a1
                        }
                    end
                    
                    aimbotBeams[player].a0.Parent = myHRP
                    aimbotBeams[player].a1.Parent = hrp
                    aimbotBeams[player].beam.Enabled = aimbotAtivo
                    
                    -- Calcula posição na tela
                    local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
                    
                    if onScreen then
                        -- Verifica se está dentro do círculo
                        if InsideAimbotCircle(screenPos) then
                            local screenDist = (Vector2.new(screenPos.X, screenPos.Y) - Camera.ViewportSize / 2).Magnitude
                            
                            -- Calcula ângulo
                            local aimDir = (head.Position - camPos).Unit
                            local dot = camLook:Dot(aimDir)
                            local angleWeight = 1 - math.clamp(dot, -1, 1)
                            
                            -- Pontuação combinada (distância na tela + ângulo)
                            local score = screenDist + angleWeight * 40
                            
                            if score < bestScore then
                                bestScore = score
                                bestTarget = head
                            end
                        end
                    end
                end
            end
        end
        
        -- Lógica de switching inteligente entre alvos
        if currentTarget and bestTarget then
            local oldScreenPos, oldOnScreen = Camera:WorldToViewportPoint(currentTarget.Position)
            if oldOnScreen then
                local oldScreenDist = (Vector2.new(oldScreenPos.X, oldScreenPos.Y) - Camera.ViewportSize / 2).Magnitude
                if bestScore + AIMBOT_SWITCH_THRESHOLD < oldScreenDist then
                    currentTarget = bestTarget
                end
            else
                currentTarget = bestTarget
            end
        else
            currentTarget = bestTarget
        end
        
        -- Aplica o aimbot se houver alvo
        if currentTarget then
            local aimDir = (currentTarget.Position - camPos).Unit
            local newDir = camLook:Lerp(aimDir, AIMBOT_STRENGTH)
            Camera.CFrame = CFrame.new(camPos, camPos + newDir)
        end
    end)
end

local function InitializeInvisibility()
    print("[CAI INVIS] Iniciando Invisibility V5.2...")
    
    local player = LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local invisOn = false
    local charAddedConnection
    local currentSeat = nil
    local invis_transparency = 0.75
    local voidLevelYThreshold = -50
    
    local function setCharacterTransparency(transparency)
        pcall(function()
            local character = player.Character
            if character then
                for _, part in pairs(character:GetDescendants()) do
                    if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                        part.Transparency = transparency
                    end
                end
            end
        end)
    end
    
    local function ForceCleanup()
        pcall(function()
            if currentSeat and currentSeat.Parent then
                currentSeat:Destroy()
            end
            currentSeat = nil
            
            for _, obj in pairs(workspace:GetChildren()) do
                if obj.Name == "CAI_InvisChair" then
                    obj:Destroy()
                end
            end
            
            setCharacterTransparency(0)
            
            local character = player.Character
            if character then
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    humanoid.Sit = false
                    humanoid:ChangeState(Enum.HumanoidStateType.Running)
                end
            end
        end)
    end
    
    local function EnableInvis()
        if invisOn then return end
        invisOn = true
        
        ForceCleanup()
        
        local character = player.Character
        if not character then return end
        
        local hrp = character:FindFirstChild("HumanoidRootPart")
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not hrp or not humanoid then return end
        
        local savedPos = hrp.CFrame
        setCharacterTransparency(invis_transparency)
        task.wait(0.05)
        
        local camera = workspace.CurrentCamera
        local oldCameraType = camera.CameraType
        local oldCameraCFrame = camera.CFrame
        
        camera.CameraType = Enum.CameraType.Scriptable
        camera.CFrame = oldCameraCFrame
        
        local underMapPos = Vector3.new(hrp.Position.X, -30, hrp.Position.Z)
        character:MoveTo(underMapPos)
        task.wait(0.12)
        
        if hrp.Position.Y < voidLevelYThreshold then
            hrp.CFrame = savedPos
            invisOn = false
            setCharacterTransparency(0)
            camera.CameraType = oldCameraType
            return
        end
        
        local Seat = Instance.new("Seat")
        Seat.Name = "CAI_InvisChair"
        Seat.Size = Vector3.new(2, 0.2, 2)
        Seat.Transparency = 1
        Seat.CanCollide = false
        Seat.Anchored = false
        Seat.Parent = workspace
        Seat.CFrame = hrp.CFrame
        currentSeat = Seat
        
        local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
        if not torso then
            ForceCleanup()
            invisOn = false
            camera.CameraType = oldCameraType
            return
        end
        
        local Weld = Instance.new("Weld")
        Weld.Part0 = Seat
        Weld.Part1 = torso
        Weld.Parent = Seat
        
        task.wait(0.05)
        Seat.CFrame = savedPos
        task.wait(0.03)
        
        humanoid:ChangeState(Enum.HumanoidStateType.Seated)
        camera.CameraType = oldCameraType
        
        print("[CAI INVIS] Phase Shift ATIVO")
    end
    
    local function DisableInvis()
        if not invisOn then return end
        invisOn = false
        ForceCleanup()
        print("[CAI INVIS] Phase Shift DESATIVADO")
    end
    
    charAddedConnection = player.CharacterAdded:Connect(function(newChar)
        char = newChar
        invisOn = false
        ForceCleanup()
    end)
    
    local function FullDisable()
        print("[CAI INVIS] Desfragmentando sistema...")
        
        if charAddedConnection then
            charAddedConnection:Disconnect()
            charAddedConnection = nil
        end
        
        ForceCleanup()
        
        invisOn = false
        print("[CAI INVIS] Sistema de fase completamente desmontado!")
    end
    
    print("[CAI INVIS] Modulo de Quantum Phase carregado")
    
    return {
        Enable = EnableInvis,
        Disable = DisableInvis,
        FullDisable = FullDisable,
        IsActive = function() return invisOn end
    }
end

local function GetVehicle()
    local char = LocalPlayer.Character
    if not char then return nil end
    
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return nil end
    
    local seat = hum.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        return seat.Parent
    end
    
    return nil
end

local function LimparTudo()
    for _, p in pairs(Players:GetPlayers()) do
        if p.Character then
            local h = p.Character:FindFirstChild("ESPHighlight")
            if h then h:Destroy() end
            if p.Character:FindFirstChild("Head") and p.Character.Head:FindFirstChild("VidaBBG") then
                p.Character.Head.VidaBBG:Destroy()
            end
        end
    end
end

local function applyXRay(part)
    if not part:IsA("BasePart") or part:IsA("Terrain") then return end
    if part.Name == "Baseplate" or part.Name == "Base" then return end
    
    for _, player in pairs(Players:GetPlayers()) do
        if player.Character and part:IsDescendantOf(player.Character) then return end
    end

    if not originalTransparencies[part] then
        originalTransparencies[part] = part.Transparency
    end
    part.Transparency = 0.7
end

local function UpdateJumpPower()
    local calculatedPower = 50
    
    if velocidadeGlobal > 16 and velocidadeGlobal <= 100 then
        local progresso = (velocidadeGlobal - 16) / (100 - 16)
        calculatedPower = 50 + (progresso * 50)
    elseif velocidadeGlobal > 100 then
        local extra = (velocidadeGlobal - 100) * 0.1
        calculatedPower = 100 + extra
        if calculatedPower > MAX_JUMP_POWER then
            calculatedPower = MAX_JUMP_POWER
        end
    end
    
    jumpPowerValue = calculatedPower
    jumpHeightValue = calculatedPower / 7.142857
    
    if infiniteJumpEnabled and LocalPlayer.Character then
        local char = LocalPlayer.Character
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            if hum:FindFirstChild("JumpPower") then
                hum.JumpPower = jumpPowerValue
            elseif hum:FindFirstChild("JumpHeight") then
                hum.JumpHeight = jumpHeightValue
            end
        end
    end
    
    return jumpPowerValue
end

local function StartInfiniteJump()
    if jumpConnection then
        jumpConnection:Disconnect()
    end
    
    jumpConnection = UIS.JumpRequest:Connect(function()
        if infiniteJumpEnabled and LocalPlayer.Character then
            local char = LocalPlayer.Character
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end
    end)
    
    UpdateJumpPower()
    
    print("[CAI HUB] Pulo Infinito ATIVADO | Potencia: " .. jumpPowerValue)
end

local function StopInfiniteJump()
    if jumpConnection then
        jumpConnection:Disconnect()
        jumpConnection = nil
    end
    
    if LocalPlayer.Character then
        local char = LocalPlayer.Character
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            if hum:FindFirstChild("JumpPower") then
                hum.JumpPower = 50
            elseif hum:FindFirstChild("JumpHeight") then
                hum.JumpHeight = 7.2
            end
        end
    end
    
    print("[CAI HUB] Pulo Infinito DESATIVADO")
end

local function StartFly()
    for _, conn in pairs(flyConnections) do
        if conn then conn:Disconnect() end
    end
    flyConnections = {}
    
    flyConnections.main = RunService.Stepped:Connect(function()
        local char = LocalPlayer.Character
        if not char then return end
        
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        
        if not hrp or not hum then return end
        
        if flyState then
            hum.PlatformStand = true
            
            if not hrp:FindFirstChild("FlyLV") then
                FlyAtt = Instance.new("Attachment", hrp)
                FlyAtt.Name = "FlyAtt"
                
                FlyLV = Instance.new("LinearVelocity", hrp)
                FlyLV.Name = "FlyLV"
                FlyLV.Attachment0 = FlyAtt
                FlyLV.MaxForce = math.huge
                
                FlyAV = Instance.new("AngularVelocity", hrp)
                FlyAV.Name = "FlyAV"
                FlyAV.Attachment0 = FlyAtt
                FlyAV.MaxTorque = math.huge
            end
            
            local move = hum.MoveDirection
            local cam = workspace.CurrentCamera
            
            if move.Magnitude > 0 then
                local moveVec = move
                if math.abs(cam.CFrame.LookVector.Y) > 0.1 then
                    moveVec = (move + Vector3.new(0, cam.CFrame.LookVector.Y * 1.5, 0)).Unit
                end
                FlyLV.VectorVelocity = moveVec * velocidadeGlobal
            else
                FlyLV.VectorVelocity = Vector3.zero
            end
            
            FlyAV.AngularVelocity = Vector3.zero
            
            hrp.CFrame = CFrame.new(hrp.Position, hrp.Position + cam.CFrame.LookVector)
        else
            hum.PlatformStand = false
            if hrp:FindFirstChild("FlyLV") then
                hrp.FlyLV:Destroy()
                hrp.FlyAV:Destroy()
                hrp.FlyAtt:Destroy()
                FlyLV, FlyAV, FlyAtt = nil, nil, nil
            end
        end
    end)
    
    print("[CAI HUB] Voo ONLINE")
end

local function StopFly()
    for _, conn in pairs(flyConnections) do
        if conn then conn:Disconnect() end
    end
    flyConnections = {}
    
    local char = LocalPlayer.Character
    if char then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        
        if hrp and hrp:FindFirstChild("FlyLV") then
            hrp.FlyLV:Destroy()
            hrp.FlyAV:Destroy()
            hrp.FlyAtt:Destroy()
        end
        
        if hum then
            hum.PlatformStand = false
        end
    end
    
    FlyTrack = nil
    FlyLV, FlyAV, FlyAtt = nil, nil, nil
    
    print("[CAI HUB] Voo OFFLINE")
end

-- Função Touch Fling
local function StartTouchFling()
    if touchFlingThread then
        touchFlingAtivo = false
        task.wait(0.1)
    end
    
    touchFlingAtivo = true
    touchFlingThread = coroutine.create(function()
        local lp = LocalPlayer
        local c, hrp, vel, movel = nil, nil, nil, 0.1
        
        while touchFlingAtivo do
            RunService.Heartbeat:Wait()
            c = lp.Character
            hrp = c and c:FindFirstChild("HumanoidRootPart")
            
            if hrp then
                local jogadorProximo = false
                for _, player in pairs(Players:GetPlayers()) do
                    if player ~= lp and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                        local distancia = (hrp.Position - player.Character.HumanoidRootPart.Position).Magnitude
                        if distancia <= 10 then
                            jogadorProximo = true
                            break
                        end
                    end
                end
                
                if jogadorProximo then
                    vel = hrp.Velocity
                    hrp.Velocity = vel * 10000 + Vector3.new(0, 10000, 0)
                    RunService.RenderStepped:Wait()
                    hrp.Velocity = vel
                    RunService.Stepped:Wait()
                    hrp.Velocity = vel + Vector3.new(0, movel, 0)
                    movel = -movel
                end
            end
        end
    end)
    
    coroutine.resume(touchFlingThread)
    print("[TOUCH FLING] ATIVADO (Toque para arremessar)")
end

local function StopTouchFling()
    touchFlingAtivo = false
    touchFlingThread = nil
    
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.zero
    end
    
    print("[TOUCH FLING] DESATIVADO")
end

-- Função para parar o aimbot
local function StopAimbot()
    if aimbotConnection then
        aimbotConnection:Disconnect()
        aimbotConnection = nil
    end
    
    -- Remove a GUI do círculo
    if aimbotGui then
        aimbotGui:Destroy()
        aimbotGui = nil
        aimbotCircle = nil
    end
    
    -- Remove todos os beams
    ClearAimbotBeams()
    
    print("[AIMBOT] DESATIVADO")
end

Janela:CreateLabel("SISTEMAS DE LOCOMOCAO")

Janela:CreateSlider("Velocidade", 16, 1000, 16, function(v)
    velocidadeGlobal = v
    
    if infiniteJumpEnabled then
        local newPower = UpdateJumpPower()
        print("[CAI HUB] Velocidade: " .. v .. " | Pulo: " .. newPower)
    end
end)

Janela:CreateToggle("Velocidade", false, function(state)
    velocidadeAtivo = state
    if state then
        print("[CAI HUB] Velocidade ATIVADA: " .. velocidadeGlobal)
    else
        print("[CAI HUB] Velocidade DESATIVADA")
    end
end)

Janela:CreateToggle("Pulo Infinito", false, function(state)
    infiniteJumpEnabled = state
    
    if state then
        StartInfiniteJump()
    else
        StopInfiniteJump()
    end
end)

Janela:CreateToggle("Voo", false, function(state)
    flyState = state
    
    if state then
        if FlyTrack then 
            FlyTrack:Stop()
            FlyTrack = nil
        end
        
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                pcall(function()
                    local anim = Instance.new("Animation")
                    anim.AnimationId = "rbxassetid://" .. (hum.RigType == Enum.HumanoidRigType.R6 and 130025294780390 or 121812367375506)
                    FlyTrack = hum:LoadAnimation(anim)
                    FlyTrack.Priority = Enum.AnimationPriority.Action4
                    FlyTrack:Play()
                end)
            end
        end
        
        StartFly()
    else
        StopFly()
    end
end)

Janela:CreateToggle("Voo com Carro", false, function(state)
    flyCarAtivo = state
    if not state then
        local char = LocalPlayer.Character
        if char then
            local root = char:FindFirstChild("HumanoidRootPart")
            if root then
                if root:FindFirstChild("StableBV") then root.StableBV:Destroy() end
                if root:FindFirstChild("StableBG") then root.StableBG:Destroy() end
            end
            
            local vehicle = GetVehicle()
            if vehicle then
                for _, part in pairs(vehicle:GetDescendants()) do
                    if part:IsA("BasePart") then
                        if part:FindFirstChild("StableBV") then part.StableBV:Destroy() end
                        if part:FindFirstChild("StableBG") then part.StableBG:Destroy() end
                    end
                end
            end
        end
    end
end)

Janela:CreateToggle("Noclip", false, function(state)
    noclipAtivo = state
    if not state and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = true end
        end
    end
end)

Janela:CreateLabel("SISTEMAS VISUAIS")

Janela:CreateToggle("ESP de Jogadores", false, function(state)
    espAtivo = state
    if not state then LimparTudo() end
end)

Janela:CreateToggle("ESP de Vida", false, function(state)
    espVidaAtivo = state
    if not state then LimparTudo() end
end)

Janela:CreateToggle("Visao Raio-X", false, function(state)
    xrayAtivo = state
    
    if state then
        for _, obj in pairs(Workspace:GetDescendants()) do
            applyXRay(obj)
        end
        
        conexaoXrayDescendant = Workspace.DescendantAdded:Connect(function(desc)
            task.wait(0.1)
            if xrayAtivo then applyXRay(desc) end
        end)
    else
        if conexaoXrayDescendant then conexaoXrayDescendant:Disconnect() end
        for part, originalValue in pairs(originalTransparencies) do
            pcall(function()
                if part and part.Parent then
                    part.Transparency = originalValue
                end
            end)
        end
        originalTransparencies = {}
    end
end)

Janela:CreateToggle("Invisibilidade", false, function(state)
    invisivelAOLAtivo = state
    
    if state then
        if invisivelModule then
            invisivelModule.Disable()
        end
        invisivelModule = InitializeInvisibility()
        invisivelModule.Enable()
        print("[CAI HUB] Invisibilidade ATIVADA")
    else
        if invisivelModule then
            invisivelModule.Disable()
            print("[CAI HUB] Invisibilidade DESATIVADA")
        end
    end
end)

Janela:CreateLabel("SISTEMAS DE COMBATE")

Janela:CreateToggle("Arremessar Jogadores", false, function(state)
    flingAtivo = state
    
    if state then
        StartTouchFling()
        print("[CAI HUB] Touch Fling ATIVADO")
    else
        StopTouchFling()
        print("[CAI HUB] Touch Fling DESATIVADO")
    end
end)

Janela:CreateToggle("Anti-Arremesso", false, function(state)
    antiFlingAtivo = state
    if state then
        conexaoAntiFling = RunService.Stepped:Connect(function()
            if not antiFlingAtivo or not LocalPlayer.Character then return end
            for _, p in pairs(LocalPlayer.Character:GetChildren()) do
                if p:IsA("BasePart") and (p.Velocity.Magnitude > 70 or p.RotVelocity.Magnitude > 70) then
                    p.Velocity, p.RotVelocity = Vector3.zero, Vector3.zero
                end
            end
        end)
    elseif conexaoAntiFling then conexaoAntiFling:Disconnect() end
end)

-- TOGGLE DO NOVO AIMBOT COM CÍRCULO
Janela:CreateToggle("Aimbot", false, function(state)
    aimbotAtivo = state
    
    if state then
        -- Cria o círculo do aimbot
        CreateAimbotCircle()
        -- Inicia o aimbot com sistema de círculo
        StartAimbotWithCircle()
        print("[AIMBOT] ATIVADO com círculo de mira")
    else
        StopAimbot()
        print("[AIMBOT] DESATIVADO")
    end
end)

Janela:CreateLabel("SISTEMAS UTEIS")

Janela:CreateToggle("Interagir Automaticamente", false, function(state)
    autoInteragirAtivo = state
    
    if state then
        if conexaoAutoInteragir then conexaoAutoInteragir:Disconnect() end
        promptsInteragidos = {}
        
        local function encontrarProximityPrompts()
            local char = LocalPlayer.Character
            if not char then return {} end
            
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hrp then return {} end
            
            local promptsProximos = {}
            
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj:IsA("ProximityPrompt") and obj.Enabled then
                    local parent = obj.Parent
                    if parent and parent:IsA("BasePart") then
                        local distancia = (hrp.Position - parent.Position).Magnitude
                        
                        if distancia <= DISTANCIA_MAXIMA then
                            table.insert(promptsProximos, {
                                prompt = obj,
                                distancia = distancia
                            })
                        end
                    end
                end
            end
            
            table.sort(promptsProximos, function(a, b)
                return a.distancia < b.distancia
            end)
            
            return promptsProximos
        end
        
        local function limparHistorico()
            for prompt, _ in pairs(promptsInteragidos) do
                if not prompt or not prompt.Parent then
                    promptsInteragidos[prompt] = nil
                end
            end
        end
        
        conexaoAutoInteragir = RunService.Heartbeat:Connect(function()
            if not autoInteragirAtivo then return end
            
            local tempoAtual = tick()
            local promptsProximos = encontrarProximityPrompts()
            
            if math.random(1, 100) == 1 then
                limparHistorico()
            end
            
            for _, info in ipairs(promptsProximos) do
                local prompt = info.prompt
                local ultimaVez = promptsInteragidos[prompt] or 0
                
                if tempoAtual - ultimaVez >= COOLDOWN_INTERACAO then
                    pcall(function()
                        if FORCAR_DISTANCIA then
                            local distOriginal = prompt.MaxActivationDistance
                            prompt.MaxActivationDistance = DISTANCIA_MAXIMA
                            task.wait(0.01)
                            fireproximityprompt(prompt)
                            task.wait(0.01)
                            prompt.MaxActivationDistance = distOriginal
                        else
                            fireproximityprompt(prompt)
                        end
                        
                        promptsInteragidos[prompt] = tempoAtual
                        print("[AUTO-SYNAPSE]", prompt.Parent.Name, "| Distancia:", math.floor(info.distancia))
                    end)
                    
                    task.wait(0.05)
                end
            end
        end)
        
        print("[AUTO-SYNAPSE] ATIVADO (100 studs)")
    else
        if conexaoAutoInteragir then
            conexaoAutoInteragir:Disconnect()
            conexaoAutoInteragir = nil
        end
        promptsInteragidos = {}
        print("[AUTO-SYNAPSE] DESATIVADO")
    end
end)

Janela:CreateButton("Limpar Lag", function()
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("BasePart") then v.Material = Enum.Material.SmoothPlastic end
        if v:IsA("Decal") then v:Destroy() end
    end
    print("[CAI HUB] Limpeza de memoria completa")
end)

RunService.RenderStepped:Connect(function()
    if flyCarAtivo then
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local vehicle = GetVehicle()

        if vehicle and hum and hum.SeatPart then
            local seat = hum.SeatPart
            local target = vehicle.PrimaryPart or seat
            
            if not target or not target:IsA("BasePart") then
                target = seat
            end
            
            local cam = workspace.CurrentCamera

            local bv = target:FindFirstChild("StableBV") or Instance.new("BodyVelocity")
            if not bv.Parent then
                bv.Name = "StableBV"
                bv.Parent = target
            end
            bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)

            local bg = target:FindFirstChild("StableBG") or Instance.new("BodyGyro")
            if not bg.Parent then
                bg.Name = "StableBG"
                bg.Parent = target
            end
            bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            bg.P = 9e4
            bg.D = 500

            local look = cam.CFrame.LookVector
            bg.CFrame = CFrame.new(target.Position, target.Position + Vector3.new(look.X, 0, look.Z))

            if hum.MoveDirection.Magnitude > 0 then
                bv.Velocity = cam.CFrame.LookVector * velocidadeGlobal
            else
                bv.Velocity = Vector3.new(0, 0, 0)
            end

            for _, part in pairs(vehicle:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                    part.CustomPhysicalProperties = PhysicalProperties.new(0.7, 0.3, 0.5)
                end
            end
            
            hum.Sit = true
            
        elseif not vehicle and flyCarAtivo then
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root and hum then
                local cam = workspace.CurrentCamera
                
                local bv = root:FindFirstChild("StableBV") or Instance.new("BodyVelocity")
                if not bv.Parent then
                    bv.Name = "StableBV"
                    bv.Parent = root
                end
                bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                
                local bg = root:FindFirstChild("StableBG") or Instance.new("BodyGyro")
                if not bg.Parent then
                    bg.Name = "StableBG"
                    bg.Parent = root
                end
                bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
                bg.P = 9e4
                
                local look = cam.CFrame.LookVector
                bg.CFrame = CFrame.new(root.Position, root.Position + Vector3.new(look.X, 0, look.Z))
                
                if hum.MoveDirection.Magnitude > 0 then
                    bv.Velocity = cam.CFrame.LookVector * velocidadeGlobal
                else
                    bv.Velocity = Vector3.new(0, 0, 0)
                end
                
                root.CanCollide = true
            end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if velocidadeAtivo and LocalPlayer.Character then
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        
        if hrp and hum then
            local moveDir = hum.MoveDirection
            if moveDir.Magnitude > 0 then
                hrp.Velocity = Vector3.new(
                    moveDir.X * velocidadeGlobal,
                    hrp.Velocity.Y,
                    moveDir.Z * velocidadeGlobal
                )
                
                hrp.CFrame = hrp.CFrame + (moveDir * (velocidadeGlobal / 100))
            end
        end
    end
end)

RunService.Stepped:Connect(function()
    if noclipAtivo and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then 
                part.CanCollide = false 
            end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if espAtivo or espVidaAtivo then
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                if espAtivo and not p.Character:FindFirstChild("ESPHighlight") then
                    local h = Instance.new("Highlight", p.Character)
                    h.Name = "ESPHighlight"
                    h.FillColor = Color3.fromRGB(140, 60, 255)
                end
                if espVidaAtivo and p.Character:FindFirstChild("Head") then
                    local head = p.Character.Head
                    local bbg = head:FindFirstChild("VidaBBG") or Instance.new("BillboardGui", head)
                    if bbg.Name ~= "VidaBBG" then
                        bbg.Name = "VidaBBG"
                        bbg.AlwaysOnTop = true
                        bbg.Size = UDim2.new(0, 50, 0, 20)
                        bbg.StudsOffset = Vector3.new(0, 3, 0)
                        local t = Instance.new("TextLabel", bbg)
                        t.Name = "Label"
                        t.BackgroundTransparency = 1
                        t.Size = UDim2.new(1,0,1,0)
                        t.Font = Enum.Font.GothamBold
                        t.TextSize = 10
                    end
                    local hum = p.Character:FindFirstChild("Humanoid")
                    if hum then
                        bbg.Label.Text = math.floor(hum.Health) .. "%"
                        bbg.Label.TextColor3 = hum.Health > 50 and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
                    end
                end
            end
        end
    end
end)

LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    
    local hum = char:WaitForChild("Humanoid")
    
    if infiniteJumpEnabled then
        if hum:FindFirstChild("JumpPower") then
            hum.JumpPower = jumpPowerValue
        elseif hum:FindFirstChild("JumpHeight") then
            hum.JumpHeight = jumpHeightValue
        end
    end
    
    if infiniteJumpEnabled then
        if hum:FindFirstChild("JumpPower") then
            hum:GetPropertyChangedSignal("JumpPower"):Connect(function()
                if infiniteJumpEnabled then
                    task.wait()
                    hum.JumpPower = jumpPowerValue
                end
            end)
        end
        
        if hum:FindFirstChild("JumpHeight") then
            hum:GetPropertyChangedSignal("JumpHeight"):Connect(function()
                if infiniteJumpEnabled then
                    task.wait()
                    hum.JumpHeight = jumpHeightValue
                end
            end)
        end
    end
    
    if flingAtivo and touchFlingAtivo == false then
        task.wait(1)
        StartTouchFling()
    end
    
    print("[CAI HUB] Sistemas reinicializados")
end)

Janela:CreateLabel("Roxy")