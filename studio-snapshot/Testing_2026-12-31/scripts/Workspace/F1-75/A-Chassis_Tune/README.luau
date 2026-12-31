--[[                                           <<DO NOT DELETE THIS MODULE>>
	   ___      _______                _        _____
	  / _ |____/ ___/ /  ___ ____ ___ (_)__    / ___/
	 / __ /___/ /__/ _ \/ _ `(_-<(_-</ (_-<   / /__
	/_/ |_|   \___/_//_/\_,_/___/___/_/___/	  \___/   Build 6C, Version 1.2, Update 1
	
					Avxnturador | Novena
						DJay500 | Novena
						RikOne2 | Novena
						
		Special thanks to IMeanBiz, Zyori, BobNoobington, and to all of the beta testers and bug reporters. 

The "A-Chassis Tune" module is where you would want to go to tune the car. Everything you'd need to touch would be there.

--Update an existing A-Chassis car
		 ______________________________________________________________________________________________________
		|																									   |
		| It is highly advised to completely re-install A-Chassis 6 C from previous chassis', including betas. |
		| However, if you would like to update an existing car (NOT recommended), follow the steps below.	   |
		|______________________________________________________________________________________________________|
		
	To install from AC6C Version 1.1 or any AC6C 1.2 BETA chassis, follow the steps below.
		Copy the whole "Transmission" settings into the Tune, up until the Gear Ratios. 
			Copy lines 194-242 from the new tune, and replace from "--[Transmission]" to the gear ratios. 
			The exact line numbers will not be the same for everyone, but this is just a general range.
		Copy the whole electric engine settings into the Tune. 
			Copy lines 137-152 from the new tune into a space in the old tune. 
			The exact line numbers will not be the same for everyone, but this is just a general range.
		Add "Tune.Engine" before the engine code, set to true if you're using a gas engine (very common).
		Add "Tune.AutoUpdate" near the top, recommended set to true if the Drive script is usually untouched.
		Change "FAntiRoll" to "RAntiRoll" in line 75.
		Make sure to go over the complete transmission panel and copy over any values that seem similar.
		Replace the A-Chassis Interface.
		Replace the Initialize script.
		Replace the old README with this script as to keep this documentation up to date.
		Recommended: Replace the sound scripts ("AC6_Boost_Sound" and "AC6_Stock_Sound"), the ignition, and the default gauges.

	To install from AC6C Version 1, follow the steps below.
		Add "Tune.ClutchSens", recommended value is 0.1
		Add "Tune.Stall", have as either false or true.
		Add the ignition plugin to Plugins if there isn't one already
		Replace the Drive script.
		Optional: Replace the sound scripts ("AC6_Boost_Sound" and "AC6_Stock_Sound")
		
	To install from AC6.8T and AC6.81T, follow these steps first, then follow the steps above.
		Copy and overwrite the A-Chassis Interface from this chassis to the car.
		Change "Tune.ClutchTol" to "Tune.Flywheel"
		Add "Tune.ClutchMult", recommended value is 1 and should stay at 1
		Optional: Replace the default gauges. Clutch visualization and management is included in the new gauges.

	To install from past versions, such as AC6.75T or even AC6.52S2, please install AC6.81T first.
	Directions will be located at the changelog. 
	Follow the instructions starting from the chassis version you have, then work your way up.

--AC6 C Changelog
	[04/16/19 : A-Chassis C Version 1.2, Update 1] - The Transmission and Future-Proof Update 
		[Clutch]
			-After having a very rough start and notoriety, a newer clutch system has been added. 
			-Torque should now be fixed, tune revision from previous versions highly recommended.
			-Special thanks to IMeanBiz, the creator of the newly-revised clutch.
				Note: PLEASE DO NOT SEND TRANSMISSION QUESTIONS TO HIM! Send them to Avxnturador instead.
			-Tune.Clutch has been added, disabling it makes the chassis act like AC6.81T (no realistic clutch).
			-Tune.ClutchMode has been added, changes if RPM will influence the clutch or not.
			
		[Transmission Changes]
			-Automatic shifting has been revamped, making it fail-safe.
			-Automatic shifting settings has been expanded on.
				-Automatic shifting mode, toggle between Speed and RPM
				-Automatic shifting type, toggle between DCT (AC6.81T) and Rev (AC6C V1)
				-Automatic shifting version, toggle between Old (AC6.52S2) and New (AC6.81T)
			-Old "Shift Time" shifting behavior is reintroduced under "DCT".
			-Revmatching is modified, values for throttle behavior introduced.
			
		[Automatic Updates]
			-In an attempt to heavily reduce bugfix releases, an auto updater has been added.
			-You are heavily advised to take a copy of this chassis if you haven't already.
			-Minor bugfixes will automatically be installed, while major updates will not.
			-You will be notified of any update, minor or major. 
			-You can opt out of this by changing "Tune.AutoUpdate" to false.
			
		[Tune Changes]
			-A completely new Transmission tune panel, check the values inside for more information.
			
		Please refer to the installation instructions above. 
	
	[12/09/18 : A-Chassis C Version 1.1] - The Refinement Update
		[Drive Changes]
			-Manual transmission gearshifts now work properly.
			-Downshift revmatching has been implemented.
			-The clutch is now smooth when the clutch is disengaged. Only works and makes sense in Manual transmissions.
			
		[Tune Changes]
			-Added "Tune.ClutchSens", Clutch Sensitivity. 
			-Added "Tune.Stall", the ability to stall. 
			
		[Plugin Changes]
			-Added "AC6C_Ignition", a stock ignition switch. "F" is the key to start/stop the engine.
		
		[Note]
			-To stop stalling at low RPM's, most noted in first gear, engage the clutch around where Idle RPM is set right before you come to a stop.
			
		[Planned future updates]
			-New, more efficient sound scripts. Thanks to lsThisThingOn for the idea of replacing the scripts for something better.
		
		Install by adding "Tune.ClutchSens" {Recommended value = 0.1} and "Tune.Stall" to the Tune, adding the default ignition plugin, and by changing the Drive script.

	[12/02/18 : A-Chassis C Version 1.0] - The Anniversary Update
		[Clutch]
			-With a humongous thanks to DJay500, the newest member to Novena, a proper clutch has been added. 
			
		[Drive Changes]
			-A new clutch system has been added, along with new RPM calculations.
			-The gear system has been reworked. Upshift revmatching is now implemented.
			
		[Tune Changes]
			-Changed "Tune.ClutchTol" to "Tune.Flywheel"
			-Added "Tune.ClutchMult", Clutch Multilpier.
			
		[Plugin Changes]
			-Changed the stock gauges to include options to change the clutch input.
			-The white button will allow you to change the clutch amount. Full white bar means clutch engaged, no white bar means clutch disengaged.
			
		[Planned future updates]
			-Stalling is planned, a stock ignition plugin would be included if so.
			-Downshift revmatching is planned to complement everything else.
		
		Install by changing the A-Chassis Interface, changing "Tune.ClutchTol" to "Tune.Flywheel", adding "Tune.ClutchMult" and replacing the default gauges.
--]]

return "1.2"