--[[
	   ___      _______                _        _____
	  / _ |____/ ___/ /  ___ ____ ___ (_)__    / ___/
	 / __ /___/ /__/ _ \/ _ `(_-<(_-</ (_-<   / /__
	/_/ |_|   \___/_//_/\_,_/___/___/_/___/	  \___/
	
					Avxnturador | Novena
						DJay500 | Novena
						RikOne2 | Novena
						
	To upgrade from past vesions of A-Chassis, please consult the "README" script.
]]

local Tune = {}

--[[Misc]]
Tune.LoadDelay		= 1.0		-- Delay before initializing chassis (in seconds)
Tune.AutoStart		= false		-- Set to false if using manual ignition plugin
Tune.AutoFlip		= true		-- Set to false if using manual flip plugin
Tune.AutoUpdate		= true		-- Automatically applies minor updates to the chassis if any are found.
-- Will NOT apply major updates, but will notify you of any.
-- Set to false to mute notifications, or if using modified Drive.
--[[Wheel Alignment]]
--[Don't physically apply alignment to wheels]
--[Values are in degrees]
Tune.FCamber		= -3
Tune.RCamber		= -3
Tune.FCaster		= 0
Tune.FToe			= 0
Tune.RToe			= 0

--[[Weight and CG]]
Tune.Weight			= 1592		-- Total weight (in pounds)
Tune.WeightBSize	= {			-- Size of weight brick (dimmensions in studs ; larger = more stable)
	--[[Width]]		10		,
	--[[Height]]		5		,
	--[[Length]]		26		}
Tune.WeightDist		= 62		-- Weight distribution (0 - on rear wheels, 100 - on front wheels, can be <0 or >100)
Tune.CGHeight		= .66		-- Center of gravity height (studs relative to median of all wheels)
Tune.WBVisible		= false		-- Makes the weight brick visible

--Unsprung Weight
Tune.FWheelDensity	= .1		-- Front Wheel Density
Tune.RWheelDensity	= .1		-- Rear Wheel Density
Tune.FWLgcyDensity	= 1			-- Front Wheel Density [PGS OFF]
Tune.RWLgcyDensity	= 1			-- Rear Wheel Density [PGS OFF]

Tune.AxleSize		= 2			-- Size of structural members (larger = MORE STABLE / carry more weight)
Tune.AxleDensity	= .1		-- Density of structural members

--[[Susupension]]
Tune.SusEnabled		= true		-- Sets whether suspension is enabled for PGS

--Front Suspension
Tune.FSusDamping	= 700		-- Spring Dampening
Tune.FSusStiffness	= 8000		-- Spring Force
Tune.FAntiRoll 		= 70		-- Anti-Roll (Gyro Dampening)

Tune.FSusLength		= 2.2		-- Suspension length (in studs)
Tune.FPreCompress	= .3		-- Pre-compression adds resting length force
Tune.FExtensionLim	= .25		-- Max Extension Travel (in studs)
Tune.FCompressLim	= .3		-- Max Compression Travel (in studs)
Tune.FSusAngle		= 80		-- Suspension Angle (degrees from horizontal)

Tune.FWsBoneLen		= 5			-- Wishbone Length
Tune.FWsBoneAngle	= 0			-- Wishbone angle (degrees from horizontal)
Tune.FAnchorOffset	= {			-- Suspension anchor point offset (relative to center of wheel)
	--[[Lateral]]		-.4		,	-- positive = outward
	--[[Vertical]]		-.5		,	-- positive = upward
	--[[Forward]]		0		}	-- positive = forward

--Rear Suspension
Tune.RSusDamping	= 750		-- Spring Dampening
Tune.RSusStiffness	= 8000		-- Spring Force
Tune.RAntiRoll 		= 70		-- Anti-Roll (Gyro Dampening)

Tune.RSusLength		= 2.2 		-- Suspension length (in studs)
Tune.RPreCompress	= .3		-- Pre-compression adds resting length force
Tune.RExtensionLim	= .25		-- Max Extension Travel (in studs)
Tune.RCompressLim	= .3		-- Max Compression Travel (in studs)
Tune.RSusAngle		= 80		-- Suspension Angle (degrees from horizontal)

Tune.RWsBoneLen		= 5			-- Wishbone Length
Tune.RWsBoneAngle	= 0			-- Wishbone angle (degrees from horizontal)
Tune.RAnchorOffset	= {			-- Suspension anchor point offset (relative to center of wheel)
	--[[Lateral]]		-.4		,	-- positive = outward
	--[[Vertical]]		-.5		,	-- positive = upward
	--[[Forward]]		0		}	-- positive = forward

--Aesthetics	
Tune.SusVisible		= false			-- Spring Visible
Tune.WsBVisible		= false			-- Wishbone Visible
Tune.SusRadius		= .2			-- Suspension Coil Radius
Tune.SusThickness	= .1			-- Suspension Coil Thickness
Tune.SusColor		= "Bright red"	-- Suspension Color [BrickColor]
Tune.SusCoilCount	= 6				-- Suspension Coil Count
Tune.WsColor		= "Black"		-- Wishbone Color [BrickColor]
Tune.WsThickness	= .1			-- Wishbone Rod Thickness

--[[Wheel Stabilizer Gyro]]
Tune.FGyroDamp		= 150		-- Front Wheel Non-Axial Dampening
Tune.RGyroDamp		= 150		-- Rear Wheel Non-Axial Dampening

--[[Steering]]
Tune.SteerInner		= 42		-- Inner wheel steering angle (in degrees)
Tune.SteerOuter		= 42		-- Outer wheel steering angle (in degrees)
Tune.SteerSpeed		= .1		-- Steering increment per tick (in degrees)
Tune.ReturnSpeed	= .1		-- Steering increment per tick (in degrees)
Tune.SteerDecay		= 400		-- Speed of gradient cutoff (in SPS)
Tune.MinSteer		= 10		-- Minimum steering at max steer decay (in percent)
Tune.MSteerExp		= 1			-- Mouse steering exponential degree

--Steer Gyro Tuning
Tune.SteerD			= 1500		-- Steering Dampening
Tune.SteerMaxTorque	= 60000		-- Steering Force
Tune.SteerP			= 29000	-- Steering Aggressiveness

--[[Engine]]

--		[TORQUE CURVE VISUAL]
--		Gas Engine: https://www.desmos.com/calculator/nap6stpjqf
--		Electric Engine: https://www.desmos.com/calculator/ion9q7zp9t
--		Use sliders to manipulate values
--		Edit everything as if your car is NATURALLY aspirated, or as if it lacks a turbo.

Tune.Engine 		= true		-- Enables or disables gas engine
-- TORQUE CURVE: https://www.desmos.com/calculator/nap6stpjqf

Tune.Horsepower		= 750
Tune.IdleRPM		= 4000
Tune.PeakRPM		= 11700
Tune.Redline		= 12000
Tune.EqPoint		= 5252
Tune.PeakSharpness	= 20
Tune.CurveMult		= 0.2

Tune.Electric		= false		-- Enables or disables electric engine
-- TORQUE CURVE: https://www.desmos.com/calculator/ion9q7zp9t

Tune.ElecHorsepower		= 223
Tune.ElecMaxTorque		= 173

Tune.ElecTransition1	= 4000
Tune.ElecHpFrontMult	= 0.15

Tune.ElecTransition2	= 9000
Tune.ElecHpEndMult		= 2.9
Tune.ElecHpEndPercent	= 10
Tune.ElecTqEndMult		= 1.5
Tune.ElecTqEndPercent	= 27

Tune.ElecRedline		= 16000

Tune.InclineComp	= 1.2		-- Torque compensation multiplier for inclines (applies gradient from 0-90 degrees)

--Turbo Settings
Tune.Aspiration		= "Natural"												--[[
	[Aspiration]
		"Natural"		: N/A, Naturally aspirated engine
		"Single"		: Single turbocharger
		"Double"		: Twin turbocharger
		"Super"			: Supercharger												]]

Tune.Boost			= 12.11			-- Max PSI (If you have two turbos and this is 15, the PSI will be 30)
Tune.TurboSize		= 50		-- Turbo size; the bigger it is, the more lag it has.
Tune.CompressRatio	= 7.5			-- The compression ratio (look it up)
Tune.Sensitivity	= 0.05		-- How quickly the Supercharger (if appllied) will bring boost when throttle is applied. (Increment applied per tick, suggested values from 0.05 to 0.1)

--Misc
Tune.RevAccel		= 250		-- RPM acceleration when clutch is off
Tune.RevDecay		= 75		-- RPM decay when clutch is off
Tune.RevBounce		= 500		-- RPM kickback from redline
Tune.IdleThrottle	= 3			-- Percent throttle at idle
Tune.Flywheel		= 500		-- Flywheel weight (higher = faster response, lower = more stable RPM)

--[[Drivetrain]]	
Tune.Config			= "RWD"		-- "FWD" , "RWD" , "AWD"
Tune.TorqueVector	= 0			-- AWD ONLY, "-1" has a 100% front bias, "0" has a 50:50 bias, and "1" has a 100% rear bias. Can be any number between that range.

--Differential Settings	
Tune.FDiffSlipThres	= 40		-- 1 - 100%				(Max threshold of applying full lock determined by deviation from avg speed)
Tune.FDiffLockThres	= 30		-- 0 - 100%				(0 - Bias toward slower wheel, 100 - Bias toward faster wheel)
Tune.RDiffSlipThres	= 35		-- 1 - 100%
Tune.RDiffLockThres	= 80		-- 0 - 100%
Tune.CDiffSlipThres	= 50		-- 1 - 100%				[AWD Only]
Tune.CDiffLockThres	= 50		-- 0 - 100%				[AWD Only]

--Traction Control Settings
Tune.TCSEnabled		= false		-- Implements TCS
Tune.TCSThreshold	= 20		-- Slip speed allowed before TCS starts working (in SPS)
Tune.TCSGradient	= 20		-- Slip speed gradient between 0 to max reduction (in SPS)
Tune.TCSLimit		= 10		-- Minimum amount of torque at max reduction (in percent)

--[[Transmission]]
Tune.Clutch			= true		-- Implements a realistic clutch, change to "false" for the chassis to act like AC6.81T.

Tune.TransModes		= {"Auto","Semi"}												--[[
	[Modes]
		"Auto"		: Automatic shifting
		"Semi"		: Clutchless manual shifting, dual clutch transmission
		"Manual"	: Manual shifting with clutch
		
		>Include within brackets
			eg: {"Semi"} or {"Auto", "Manual"}								
	>First mode is default mode													]]

Tune.ClutchMode		= "New"												--[[
	[Modes]
		"New"		: Speed controls clutch engagement			(AC6C V1.2)
		"Old"		: Speed and RPM control clutch engagement	(AC6C V1.1)		]]

--Transmission Settings
Tune.Stall			= true		-- Stalling, enables the car to stall. An ignition plugin would be necessary. Disables if Tune.Clutch is false.
Tune.ClutchRel		= false		-- If true, the driver must let off the gas before shifting to a higher gear. Recommended false for beginners.
Tune.ClutchEngage	= 8		-- How fast engagement is (0 = instant, 99 = super slow)	
Tune.SpeedEngage 	= 80		-- Speed the clutch fully engages at (Based on SPS) 

--Clutch: "Old" mode
Tune.ClutchRPMMult	= 1.0		-- Clutch RPM multiplier, recommended to leave at 1.0

--Automatic Settings
Tune.AutoShiftMode	= "RPM"												--[[
	[Modes]
		"Speed"		: Shifts based on wheel speed
		"RPM"		: Shifts based on RPM										]]	
Tune.AutoShiftType	= "DCT"												--[[
	[Types]
		"Rev"		: Clutch engages fully once RPM reached			(AC6C V1)
		"DCT"		: Clutch engages after a set time has passed	(AC6.81T)	]]
Tune.AutoShiftVers	= "Old"												--[[
	[Versions]
		"New"		: Shift from Reverse, Neutral, and Drive		(AC6.81T)
		"Old"		: Auto shifts into R or D when stopped.			(AC6.52S2)	]]
Tune.AutoUpThresh	= -200		-- Automatic upshift point 	(relative to peak RPM, positive = Over-rev)
Tune.AutoDownThresh = 1400		-- Automatic downshift point (relative to peak RPM, positive = Under-rev)

--Automatic: Revmatching
Tune.ShiftThrot		= 100		-- Throttle level when shifting down to revmatch, 0 - 100%

--Automatic: DCT
Tune.ShiftUpTime	= 0.1		-- Time required to shift into next gear, from a lower gear to a higher one.
Tune.ShiftDnTime	= 0.05		-- Time required to shift into next gear, from a higher gear to a lower one.

--Gear Ratios

Tune.FinalDrive		= 7.0
Tune.Ratios			= {
	--[[Reverse]]	5			,
	--[[Neutral]]	0			,
	--[[ 1 ]]		3.90	    ,
	--[[ 2 ]]	    2.33    	,
	--[[ 3 ]]		1.61		,
	--[[ 4 ]]		1.32		,
	--[[ 5 ]]		1.11		,
	--[[ 6 ]]		0.97		,
	--[[ 7 ]]       0.90        ,
	--[[ 8 ]]       0.86        ,
}
Tune.FDMult			= 1			-- Ratio multiplier (keep this at 1 if car is not struggling with torque)

--[[Brakes]]
Tune.ABSEnabled		= false		-- Implements ABS
Tune.ABSThreshold	= 20		-- Slip speed allowed before ABS starts working (in SPS) 

Tune.FBrakeForce	= 2500		-- Front brake force
Tune.RBrakeForce	= 2500		-- Rear brake force
Tune.PBrakeForce	= 100		-- Handbrake force

Tune.FLgcyBForce	= 15000		-- Front brake force [PGS OFF]
Tune.RLgcyBForce	= 10000		-- Rear brake force [PGS OFF]
Tune.LgcyPBForce	= 25000		-- Handbrake force [PGS OFF]

--[[[Default Controls]]
--Peripheral Deadzones
Tune.Peripherals = {
	MSteerWidth				= 67		,	-- Mouse steering control width	(0 - 100% of screen width)
	MSteerDZone				= 10		,	-- Mouse steering deadzone (0 - 100%)

	ControlLDZone			= 5			,	-- Controller steering L-deadzone (0 - 100%)
	ControlRDZone			= 5			,	-- Controller steering R-deadzone (0 - 100%)
}

--Control Mapping
Tune.Controls = {

	--Keyboard Controls
	--Mode Toggles
	ToggleTCS				= Enum.KeyCode.T					,
	ToggleABS				= Enum.KeyCode.Y					,
	ToggleTransMode			= Enum.KeyCode.M					,
	ToggleMouseDrive		= Enum.KeyCode.R					,

	--Primary Controls
	Throttle				= Enum.KeyCode.Up					,
	Brake					= Enum.KeyCode.Down					,
	SteerLeft				= Enum.KeyCode.Left					,
	SteerRight				= Enum.KeyCode.Right				,

	--Secondary Controls
	Throttle2				= Enum.KeyCode.W					,
	Brake2					= Enum.KeyCode.S					,
	SteerLeft2				= Enum.KeyCode.A					,
	SteerRight2				= Enum.KeyCode.D					,

	--Manual Transmission
	ShiftUp					= Enum.KeyCode.E					,
	ShiftDown				= Enum.KeyCode.Q					,
	Clutch					= Enum.KeyCode.LeftShift			,

	--Handbrake
	PBrake					= Enum.KeyCode.P					,

	--Mouse Controls
	MouseThrottle			= Enum.UserInputType.MouseButton1	,
	MouseBrake				= Enum.UserInputType.MouseButton2	,
	MouseClutch				= Enum.KeyCode.W					,
	MouseShiftUp			= Enum.KeyCode.E					,
	MouseShiftDown			= Enum.KeyCode.Q					,
	MousePBrake				= Enum.KeyCode.LeftShift			,

	--Controller Mapping
	ContlrThrottle			= Enum.KeyCode.ButtonR2				,
	ContlrBrake				= Enum.KeyCode.ButtonL2				,
	ContlrSteer				= Enum.KeyCode.Thumbstick1			,
	ContlrShiftUp			= Enum.KeyCode.ButtonY				,
	ContlrShiftDown			= Enum.KeyCode.ButtonX				,
	ContlrClutch			= Enum.KeyCode.ButtonR1				,
	ContlrPBrake			= Enum.KeyCode.ButtonL1				,
	ContlrToggleTMode		= Enum.KeyCode.DPadUp				,
	ContlrToggleTCS			= Enum.KeyCode.DPadDown				,
	ContlrToggleABS			= Enum.KeyCode.DPadRight			,
}

--[[Standardized Values: Don't touch unless needed]]

--[WEIGHT // Cubic stud : pounds ratio]
Tune.WeightScaling = 1/50	--Default = 1/50 (1 cubic stud = 50 lbs)
Tune.LegacyScaling = 1/10	--Default = 1/10 (1 cubic stud = 10 lbs) [PGS OFF]

return Tune