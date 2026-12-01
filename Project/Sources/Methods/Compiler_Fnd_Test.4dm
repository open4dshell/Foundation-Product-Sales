//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Compiler_Fnd_Test

// Parameter typing for FPS's Fnd_Test_ harness and test methods.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-01
// ----------------------------------------------------

If (False)  // Parameter declarations should never be run
	//Fnd_Test_Assert
	C_BOOLEAN(Fnd_Test_Assert; $1)
	C_TEXT(Fnd_Test_Assert; $2)
	
	//Fnd_Test_Begin
	C_TEXT(Fnd_Test_Begin; $1)
	
	//Fnd_Test_End
	C_BOOLEAN(Fnd_Test_End; $1)
	
	//Fnd_Test_Stamp
	C_TEXT(Fnd_Test_Stamp; $0)
	
	//Fnd_Test_Variadics
	C_VARIANT(Fnd_Test_Variadics; $1)
End if
