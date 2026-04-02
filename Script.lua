-- Serviços
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Parent = player:WaitForChild("PlayerGui")
gui.ResetOnSpawn = false

-- FRAME
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 60)
frame.Position = UDim2.new(0.5, -100, 0.5, -30)
frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 20)

-- TEXTO
local text = Instance.new("TextLabel")
text.Size = UDim2.new(0, 80, 1, 0)
text.Position = UDim2.new(0, 10, 0, 0)
text.BackgroundTransparency = 1
text.Text = "TECH"
text.TextColor3 = Color3.new(1,1,1)
text.TextSize = 18
text.Font = Enum.Font.GothamBold
text.TextXAlignment = Enum.TextXAlignment.Left
text.Parent = frame

-- TOGGLE
local toggleBg = Instance.new("Frame")
toggleBg.Size = UDim2.new(0, 50, 0, 25)
toggleBg.Position = UDim2.new(1, -60, 0.5, -12)
toggleBg.BackgroundColor3 = Color3.fromRGB(60,60,60)
toggleBg.Parent = frame
Instance.new("UICorner", toggleBg).CornerRadius = UDim.new(1,0)

local circleToggle = Instance.new("Frame")
circleToggle.Size = UDim2.new(0,21,0,21)
circleToggle.Position = UDim2.new(0,2,0.5,-10)
circleToggle.BackgroundColor3 = Color3.new(1,1,1)
circleToggle.Parent = toggleBg
Instance.new("UICorner", circleToggle).CornerRadius = UDim.new(1,0)

-- MINI CÍRCULO
local mini = Instance.new("TextButton")
mini.Size = UDim2.new(0, 30, 0, 30)
mini.Position = UDim2.new(0.5, 0, 0.7, 0)
mini.BackgroundColor3 = Color3.fromRGB(0,0,0)
mini.Text = ""
mini.Parent = gui
Instance.new("UICorner", mini).CornerRadius = UDim.new(1,0)

-- DRAG
local function drag(obj)
	local dragging, dragInput, startPos, startFrame

	obj.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch 
		or input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			startPos = input.Position
			startFrame = obj.Position
		end
	end)

	obj.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch 
		or input.UserInputType == Enum.UserInputType.MouseMovement then
			dragInput = input
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and input == dragInput then
			local delta = input.Position - startPos
			obj.Position = UDim2.new(
				startFrame.X.Scale,
				startFrame.X.Offset + delta.X,
				startFrame.Y.Scale,
				startFrame.Y.Offset + delta.Y
			)
		end
	end)

	obj.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch 
		or input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
		end
	end)
end

drag(frame)
drag(mini)

-- CLICK
local function clicar()
	local pos = mini.AbsolutePosition + (mini.AbsoluteSize / 2)

	VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 0)
	task.wait(0.05)
	VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 0)
end

-- GIRO 360°
local function girar360()
	local char = player.Character
	if not char then return end
	
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	
	local tempo = 0.4
	local duracao = 0

	local conn
	conn = RunService.RenderStepped:Connect(function(dt)
		if duracao >= tempo then
			conn:Disconnect()
			return
		end
		
		duracao += dt
		local rotacao = (math.rad(360) / tempo) * dt
		hrp.CFrame = hrp.CFrame * CFrame.Angles(0, rotacao, 0)
	end)
end

-- TOGGLE
local on = false

toggleBg.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch 
	or input.UserInputType == Enum.UserInputType.MouseButton1 then
		
		on = not on
		
		if on then
			TweenService:Create(circleToggle, TweenInfo.new(0.3), {
				Position = UDim2.new(1,-23,0.5,-10)
			}):Play()
			
			TweenService:Create(toggleBg, TweenInfo.new(0.3), {
				BackgroundColor3 = Color3.fromRGB(0,200,0)
			}):Play()
			
			clicar()     -- 🔥 click
			girar360()   -- 🔄 giro
			
		else
			TweenService:Create(circleToggle, TweenInfo.new(0.3), {
				Position = UDim2.new(0,2,0.5,-10)
			}):Play()
			
			TweenService:Create(toggleBg, TweenInfo.new(0.3), {
				BackgroundColor3 = Color3.fromRGB(60,60,60)
			}):Play()
		end
	end
end)
