local F = {}
local DriveSeat = script.Parent.Parent:WaitForChild("DriveSeat")
local car = DriveSeat.Parent

F.RunningLights = function()
	for index, child in pairs(car.Body.Lights.DLR:GetChildren()) do
		child.Material = Enum.Material.Neon
	end
end

F.Lights = function(lights)
	if lights == 1 then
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
			child.Material = Enum.Material.SmoothPlastic
			child.L.Enabled = false
		end
	elseif lights == 2 then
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
			child.L.Enabled = true
		end
	elseif lights == 0 then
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
	end
end

F.Brake = function(brake)
	if brake == 0 then
		for index, child in pairs(car.Body.Lights.B:GetChildren()) do
			child.Material = Enum.Material.SmoothPlastic
		end
		--car.Body.Lights.B.L.L.Enabled = false
	else
		for index, child in pairs(car.Body.Lights.B:GetChildren()) do
			child.Material = Enum.Material.Neon
		end
		--car.Body.Lights.B.L.L.Enabled = true
	end
end

F.Reverse = function(reverse)
	if reverse == 1 then
		--car.DriveSeat.Reverse:Play()
		for index, child in pairs(car.Body.Lights.Rev:GetChildren()) do
		child.Material = Enum.Material.Neon
		end
	else
		--car.DriveSeat.Reverse:Stop()
		for index, child in pairs(car.Body.Lights.Rev:GetChildren()) do
		child.Material = Enum.Material.SmoothPlastic
		end
	end
	
end

script.Parent.OnServerEvent:connect(function(pl,Fnc,...)
	F[Fnc](...)
end)