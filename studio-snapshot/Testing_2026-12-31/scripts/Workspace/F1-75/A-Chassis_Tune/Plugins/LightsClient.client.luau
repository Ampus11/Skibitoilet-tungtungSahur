--requires a part named "FrontLight" in the body
--there can be multiple parts like that, as much as u want
--press f to activate
wait()
local car = script.Parent:WaitForChild("Car").Value
local uis = game:GetService("UserInputService")
local r = car.Body:WaitForChild("LightsRemoteEvent")
wait()


uis.InputBegan:connect(function(i,focus)
	if not focus then
	if i.KeyCode == Enum.KeyCode.F then
		r:FireServer()
	end
	end
end)