local car = script.Parent.Parent.Parent.Car.Value
local mouse = game.Players.LocalPlayer:GetMouse()
--car.DriveSeat:WaitForChild("Reverse")
---
if 	script.Parent.Parent.Parent.IsOn.Value then
	script.Parent.Parent:TweenPosition(UDim2.new(0, 0, 0, 0),Enum.EasingDirection.InOut,Enum.EasingStyle.Quad,1,true)
end

script.Parent.Parent.Parent.IsOn.Changed:connect(function()
	if script.Parent.Parent.Parent.IsOn.Value then
		script.Parent.Parent:TweenPosition(UDim2.new(0, 0, 0, 0),Enum.EasingDirection.InOut,Enum.EasingStyle.Quad,1,true)
	end
end)

	local handler = car.Lights
	
	for index, child in pairs(car.Body.Lights.DLR:GetChildren()) do
		child.Material = Enum.Material.Neon
	end	
	
	handler:FireServer("RunningLights")
	local nigger = 1	
	function doshit()
		
		--[[if nigger == 1 then
			nigger = 2
			car.Body.LightsRemoteEvent:FireServer()
			handler:FireServer("Lights",2)
			script.Parent.BackgroundColor3 = Color3.new(0,0,255/255)
			script.Parent.TextStrokeColor3 = Color3.new(0,0,255/255)
			car.Body.Lights.R.L.L.Enabled = true
			--car.Body.Lights.PLATE.L.GUI.Enabled = true
			for index, child in pairs(car.Body.Lights.L:GetChildren()) do
			child.Material = Enum.Material.Neon
			child.L.Enabled = true
			end
			for index, child in pairs(car.Body.Lights.R:GetChildren()) do
			child.Material = Enum.Material.Neon
			end
			for index, child in pairs(car.Body.Lights.H:GetChildren()) do
			child.Material = Enum.Material.Neon
			child.L.Enabled = false
			end
		elseif nigger == 2 then
			nigger = 1
			car.Body.LightsRemoteEvent:FireServer()
			handler:FireServer("Lights",0)
			script.Parent.BackgroundColor3 = Color3.new(0,0,0)
			script.Parent.TextStrokeColor3 = Color3.new(0,0,0)
			car.Body.Lights.R.L.L.Enabled = false
			--car.Body.Lights.PLATE.L.GUI.Enabled = false
			for index, child in pairs(car.Body.Lights.L:GetChildren()) do
			child.Material = Enum.Material.SmoothPlastic
			child.L.Enabled = false
			end
			for index, child in pairs(car.Body.Lights.R:GetChildren()) do
			child.Material = Enum.Material.SmoothPlastic
			end
			for index, child in pairs(car.Body.Lights.H:GetChildren()) do
			child.Material = Enum.Material.SmoothPlastic
			child.L.Enabled = false
			end
		end]]
	end
	
	script.Parent.MouseButton1Click:connect(function()
		doshit()
	end)
	
	game.Players.LocalPlayer:GetMouse().KeyDown:connect(function(k)
		if k == "f" then
			doshit()
		end
	end)
	
	script.Parent.Parent.Parent.Values.Brake.Changed:connect(function()
		if script.Parent.Parent.Parent.Values.Brake.Value == 0 and script.Parent.Parent.Parent.IsOn.Value then
			handler:FireServer("Brake",0)
			car.Body.BrakesRedTrailThingyFEHandler:FireServer(false)
			for index, child in pairs(car.Body.Lights.B:GetChildren()) do
			child.Material = Enum.Material.SmoothPlastic
			end
			--car.Body.Lights.B.L.L.Enabled = false
		else
			handler:FireServer("Brake",1)
			car.Body.BrakesRedTrailThingyFEHandler:FireServer(true)
			for index, child in pairs(car.Body.Lights.B:GetChildren()) do
			child.Material = Enum.Material.Neon
			end
			--car.Body.Lights.B.L.L.Enabled = true
		end
	end)
	
	script.Parent.Parent.Parent.Values.Gear.Changed:connect(function()
		if script.Parent.Parent.Parent.Values.Gear.Value == -1 then
			handler:FireServer("Reverse",1)
			--car.DriveSeat.Reverse:Play()
			for index, child in pairs(car.Body.Lights.Rev:GetChildren()) do
			child.Material = Enum.Material.Neon
			end
		else
			handler:FireServer("Reverse",0)
			--car.DriveSeat.Reverse:Stop()
			for index, child in pairs(car.Body.Lights.Rev:GetChildren()) do
			child.Material = Enum.Material.SmoothPlastic
			end
		end
	end)
	
	while wait() do
		if (car.DriveSeat.Velocity.magnitude/40)+0.300 < 1.3 then
		--car.DriveSeat.Reverse.Pitch = (car.DriveSeat.Velocity.magnitude/40)+0.300
		--car.DriveSeat.Reverse.Volume = (car.DriveSeat.Velocity.magnitude/150)	
		else
		--car.DriveSeat.Reverse.Pitch = 1.3
		--car.DriveSeat.Reverse.Volume = .2
		end
	end