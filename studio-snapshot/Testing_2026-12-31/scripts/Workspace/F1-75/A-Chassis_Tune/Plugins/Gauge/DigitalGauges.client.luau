local frame = script.Parent
local StudsToKilo = 10 / 12 * 1.09728
local values = script.Parent.Parent.Values

-- Config
local LIGHTS_START_RPM = 4000
local LIGHTS_MAX_RPM = 12000
local LIGHTS_AMOUNT = 15

values.Velocity.Changed:Connect(function()
	frame.Speed.Text = tostring(math.round(values.Velocity.Value.Magnitude * StudsToKilo))
end)

values.Gear.Changed:Connect(function()
	frame.Gear.Text = tostring(values.Gear.Value)
	if values.Gear.Value == 0 then
		frame.Gear.Text = "N"
	elseif values.Gear.Value == -1 then
		frame.Gear.Text = "R"
	end
end)

values.Throttle.Changed:Connect(function()
	script.Parent.Throttle.F.Size = UDim2.new(1, 0, -values.Throttle.Value, 0)
end)

values.Brake.Changed:Connect(function()
	script.Parent.Brake.F.Size = UDim2.new(1, 0, -values.Brake.Value, 0)
end)

values.RPM.Changed:Connect(function()
	frame.RPM.Text = tostring(math.floor(values.RPM.Value))

	local lightFraction = (values.RPM.Value - LIGHTS_START_RPM) / (LIGHTS_MAX_RPM - LIGHTS_START_RPM) * LIGHTS_AMOUNT

	for i = 1, LIGHTS_AMOUNT do
		local light = frame.RPM_LIGHTS[i]
		if lightFraction > tonumber(light.Name) then
			light.Visible = true
		else
			light.Visible = false
		end
	end
end)