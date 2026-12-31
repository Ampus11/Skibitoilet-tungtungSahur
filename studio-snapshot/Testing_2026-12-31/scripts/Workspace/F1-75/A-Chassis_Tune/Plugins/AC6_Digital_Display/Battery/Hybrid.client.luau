local mouse = game.Players.LocalPlayer:GetMouse()
local gui = script.Parent.Parent.Parent
local car = gui:WaitForChild("Car").Value
local values = gui.Values
local _Tune = require(car["A-Chassis Tune"])


if not _Tune.Engine and not _Tune.Electric then return end

local START_ENERGY = _Tune.StartEnergy or 0
local REGEN = (_Tune.RegenRate or 0.1)/40
local POWER = (_Tune.UsageRate or 0.05)/30
local BATTERY_SIZE = _Tune.BatterySize or 1

local function newInstance(class, parent, props)
	local instance = Instance.new(class)
	for i,v in pairs(props) do
		instance[i] = v
	end
	instance.Parent = parent
	return instance
end

local statelabel = script.Parent.state
local energylabel = script.Parent.percentage
local function changeGui()
	if _Tune.Electric then
		statelabel.Text = "ON"
		statelabel.BackgroundColor3 = Color3.fromRGB(0,255,0)
	else
		statelabel.Text = "OFF"
		statelabel.BackgroundColor3 = Color3.fromRGB(255,0,0)
	end
end

local energy = car:FindFirstChild("Energy") or newInstance("NumberValue", car, { Name = "Energy", Value = START_ENERGY })
energy.Changed:Connect(function()
	if energy.Value <= 0 then
		_Tune.Electric = false
		changeGui()
	end
	local roundedvalue = math.floor(energy.Value/BATTERY_SIZE*100+0.5)
	energylabel.Text = roundedvalue .. "%"
end)

mouse.keyDown:connect(function(k) 
	if k=="g" and energy.Value > 0 then 
		_Tune.Electric = not _Tune.Electric
		changeGui()
	end 
end)

local regen = values.Brake
local throttle = values.Throttle
local clutch = values.Clutch
local velocity = values.Velocity
game:GetService("RunService").Stepped:Connect(function()
	-- print(_Tune.Electric, velocity.Value.Magnitude, energy.Value)
	if (velocity.Value.Magnitude > 1) then
		local newvalue = energy.Value
		if (newvalue < BATTERY_SIZE) then
			newvalue = newvalue + regen.Value * REGEN
		end
		if (_Tune.Electric) then
			newvalue = newvalue  - throttle.Value * POWER
		end
		energy.Value = newvalue
	end
end)