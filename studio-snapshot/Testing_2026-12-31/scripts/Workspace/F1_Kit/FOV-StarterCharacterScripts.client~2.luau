local RunService = game:GetService("RunService")
local Camera = game.Workspace.CurrentCamera
local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("HumanoidRootPart")
local BaseFOV = 60 -- Default Field of View
local MaxFOV = 180 -- Maximum Field of View
local SpeedStart = 60 -- Speed at which FOV begins to increase
local SpeedMax = 200 -- Speed at which FOV reaches MaxFOV

RunService.RenderStepped:Connect(function()
	if Character and Humanoid then
		local Velocity = Humanoid.Velocity.Magnitude
		if Velocity > SpeedStart then
			local SpeedFactor = math.clamp((Velocity - SpeedStart) / (SpeedMax - SpeedStart), 0, 1)
			Camera.FieldOfView = BaseFOV + (MaxFOV - BaseFOV) * SpeedFactor
		else
			Camera.FieldOfView = BaseFOV
		end
	end
end)
