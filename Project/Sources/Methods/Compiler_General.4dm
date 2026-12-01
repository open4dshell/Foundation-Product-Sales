//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------

// Project Method: Compiler_General


// General compiler methods.


// Parameters: None


// Returns: Nothing


// Created by Dave Batton on Jun 13, 2004

// ----------------------------------------------------


C_TEXT(<>Gen_Colon_t; <>Gen_MoneyFormat_t)

If (False)  // Parameter declarations should never be run
	C_VARIANT(DISABLE BUTTON; $1)
	C_VARIANT(ENABLE BUTTON; $1)
End if 