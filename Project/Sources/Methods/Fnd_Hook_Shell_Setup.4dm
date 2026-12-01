//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Hook_Shell_Setup

// Foundation calls this hook to learn about this particular database.

// Define the information displayed in the About box and Startup dialog.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Foundation on Dec 1, 2026.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

//MARK: Example code
// See https://foundation.open4dshell.com/docs/gen

//Fnd_Gen_SetDatabaseInfo("DatabaseName"; "My Database")
//Fnd_Gen_SetDatabaseInfo("DatabaseVersion"; "1.0")
//Fnd_Gen_SetDatabaseInfo("DatabaseCopyright"; "Copyright 2026 My Company")
//Fnd_Gen_SetDatabaseInfo("DatabaseURL"; "https://www.example.com")

//MARK:- Your code

Fnd_Gen_SetDatabaseInfo("DatabaseName"; Fnd_Loc_GetString("Loc_General"; "DatabaseName"))
Fnd_Gen_SetDatabaseInfo("DatabaseVersion"; Fnd_Loc_GetString("Loc_General"; "DatabaseVersion"))
Fnd_Gen_SetDatabaseInfo("DatabaseCopyright"; Fnd_Loc_GetString("Loc_General"; "DatabaseCopyright"))
Fnd_Gen_SetDatabaseInfo("DatabaseURL"; Fnd_Loc_GetString("Loc_General"; "DatabaseURL"))

// Release notes, shown on the About tab, newest first.
Fnd_Art_VersionHistory(\
"<span style=\"font-weight:bold\">Version 6.0</span><br/>"+\
"1 November 2026<br/>"+\
"Initial release for version 6 of Foundation (Open Source)<br/>"+\
"Wayne Stewart<br/>"+\
"<br/>"+\
"<span style=\"font-weight:bold\">Version 5.0</span><br/>"+\
"1 May 2009<br/>"+\
"Initial release for version 5 of Foundation<br/>"+\
"Walt Nelson<br/>"+\
"<br/>"+\
"<span style=\"font-weight:bold\">Version 4.0</span><br/>"+\
"9 October 2003<br/>"+\
"Initial release for version 4 of Foundation<br/>"+\
"Dave Batton")

//MARK:- End of your code
