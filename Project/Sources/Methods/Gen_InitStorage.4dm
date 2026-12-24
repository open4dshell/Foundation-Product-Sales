//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Gen_InitStorage

// Sets up Storage.FPS, the values every process of this demo can read:
//   moneyFormat, for amounts (read it with Gen_MoneyFormat), and newContactRecord,
//   the record number of a contact an open invoice should pick up.
// Fnd_Hook_Shell_Startup calls it, so the format follows the current language.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart on 2026-12-24
//   The money format code is by Dave Batton, from Fnd_Hook_Shell_Startup
// ----------------------------------------------------

var $testString_t; $decimal_t; $moneyFormat_t : Text

$testString_t:=String(1.1)

Case of 
	: ($testString_t="1.1")
		// Use "." as the decimal separator and "," as a thousands separator.
		$moneyFormat_t:="##,###,###,###,##0.00"
		
	: ($testString_t="1,1")
		// Use "," as the decimal separator and "." as a thousands separator.
		$moneyFormat_t:="##.###.###.###.##0,00"
		
	Else 
		// Get the decimal separator and build the format on-the-fly.
		$decimal_t:=$testString_t[[2]]  // Ignore the thousands separator.
		$moneyFormat_t:="#############0"+$decimal_t+"00"
End case 

// You wouldn't do exactly this in a real database since $1 does not equal 1€.
//   This is just for the demo.
Case of 
	: (Fnd_Loc_LanguageCode="FR")
		$moneyFormat_t:=$moneyFormat_t+" €"
	: ($testString_t="1,1")
		$moneyFormat_t:="€"+$moneyFormat_t
	Else 
		$moneyFormat_t:="$"+$moneyFormat_t
End case 

// What every process of this demo can read
Use (Storage)
	Storage.FPS:=New shared object(\
		"moneyFormat"; $moneyFormat_t; \
		"newContactRecord"; 0)  // The contact an open invoice should pick up (see Fnd_Hook_IO_OnValidate)
End use
