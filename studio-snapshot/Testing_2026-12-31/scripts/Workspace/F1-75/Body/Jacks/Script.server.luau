A = script.Parent.A
B = script.Parent.B
sound = script.Parent.A.Hiss
seat = script.Parent.Parent.Parent.DriveSeat
Deployed = script.Parent.Is_Deployed
local Jacks = script.Parent 
local pitspeed = seat.PitSpeed.Value

Deployed.Changed:connect(function()
	if Deployed.Value == true then
		local function weldBetween(a, b)
			--Make a new Weld and Parent it to a.
			local weld = Instance.new("ManualWeld", a)
			--Get the CFrame of b relative to a.
			weld.C0 = a.CFrame:inverse() * b.CFrame
			--Set the Part0 and Part1 properties respectively
			weld.Part0 = a
			weld.Part1 = b
			--Return the reference to the weld so that you can change it later.
			return weld
		end
		sound:Play()
		for i = 1,10 do
			A.Size = A.Size + Vector3.new(0, 0.2, 0)
			B.Size = B.Size + Vector3.new(0, 0.2, 0)
			local weld = weldBetween(A, seat)
			local weld2 = weldBetween(B, seat)
			wait(0.01)
		end
		seat.Speed.Value = 200
		wait(pitspeed)
		A.Size = Vector3.new(0.73, 0.66, 3)
		B.Size = Vector3.new(0.73, 0.66, 3)
		local weld = weldBetween(A, seat)
		local weld2 = weldBetween(B, seat)
		seat.Speed.Value = 0
		
	end
	Deployed.Value = false
end)

