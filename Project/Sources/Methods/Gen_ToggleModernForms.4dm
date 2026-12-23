//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Gen_ToggleModernForms

// Navigation Palette button: switches between the original input forms and the copies
//   made by Fnd_Dev_ConvertInputForm (see Fnd_Hook_IO_DisplayRecord), then redraws the
//   palette. Windows that are already open keep the form they have.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart on 2026-12-23
// ----------------------------------------------------

var $process_i : Integer
var $processName_t : Text

$processName_t:="$"+Current method name

If (Current process name=$processName_t)
	Fnd_Pref_SetBoolean("Modern Forms"; Not(Fnd_Pref_GetBoolean("Modern Forms"; False; Fnd_Pref_Local)); Fnd_Pref_Local)
	
	Fnd_Nav_Delete  // Remove all the buttons
	Fnd_Hook_Shell_NavPalette  // Define them again, and redraw
	
Else 
	$process_i:=New process(Current method name; 0; $processName_t; *)
	RESUME PROCESS($process_i)
	SHOW PROCESS($process_i)
	BRING TO FRONT($process_i)
End if 
