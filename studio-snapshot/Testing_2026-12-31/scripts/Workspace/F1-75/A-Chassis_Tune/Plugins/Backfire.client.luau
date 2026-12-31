local car = script.Parent.Car.Value
while wait() do
--//Backfire//--
local randomability = math.random (1, 10)
	
if script.Parent.Values.RPM.Value > 11400 and randomability <=1 and script.Parent.Values.Throttle.Value ~= 1 then
	car.Body.Backfire1.Backfire:play()
	car.Body.Backfire2.Backfire:play()
	car.Body.Backfire1.Fire.Enabled = true
	car.Body.Backfire2.Fire.Enabled = true
	car.Body.BFLightA.SpotLight.Enabled = true
	car.Body.BFLightB.SpotLight.Enabled = true
	wait (0.03)
	car.Body.Backfire1.Fire.Enabled = false
	car.Body.Backfire2.Fire.Enabled = false
	car.Body.BFLightA.SpotLight.Enabled = false
	car.Body.BFLightB.SpotLight.Enabled = false
	wait (0.07)
end
end
