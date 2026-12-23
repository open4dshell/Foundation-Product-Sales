//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Hook_Shell_NavPalette

// This hook is called each time the Navigation Palette command is
//   selected from the Tools menu.

// Specify the buttons to display on the Navigation Palette,
//   or do nothing, and Foundation will display the visible tables.

// A method you name in Fnd_Nav_AddButtonMethod must be shared ("Shared by components and
//   host database"): Foundation runs it from the component, which cannot see a method that is not.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Foundation on Dec 1, 2026.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

//MARK: Example code
// See https://foundation.open4dshell.com/docs/nav

//Fnd_Nav_AddButtonTable(->[MyTable])
//Fnd_Nav_AddButtonMethod("MyMethod"; "My Button Title")
//Fnd_Nav_AddButtonMethod("MyMethod"; "My Button Title"; 0x00FFFFFF; 0x00336699)  // White text on blue

//MARK:- Your code

Fnd_Nav_AddButtonTable(->[Contacts]; ""; Foreground color; 0x00C6D4FC)
Fnd_Nav_AddButtonTable(->[Invoices]; ""; Foreground color; 0x00C6D4FC)
Fnd_Nav_AddButtonTable(->[Products]; ""; Foreground color; 0x00C6D4FC)
Fnd_Nav_AddButtonTable(->[LineItems]; ""; Foreground color; 0x00C6D4FC)

Fnd_Nav_AddButtonMethod("Fnd_IO_DisplayRecord(->[Invoices];-3)"; Fnd_Loc_GetString("Loc_General"; "NewSaleButton"); Foreground color; 0x00E2FFDF)

Fnd_Nav_AddButtonMethod("Fnd_Pref_Editor"; "Prefs Explorer"; 0x00FF; 0x00FFFF00)

Fnd_Nav_AddButtonMethod("aaa_Test"; "aaa_Test")

Fnd_Nav_AddButtonMethod("Gen_ToggleModernForms"; Choose(Fnd_Pref_GetBoolean("Modern Forms"; False; Fnd_Pref_Local); "Modern Forms On"; "Modern Forms Off"); Foreground color; 0x00E2FFDF)

//MARK:- End of your code

Fnd_Nav_Display  // Display the Navigation Palette.
