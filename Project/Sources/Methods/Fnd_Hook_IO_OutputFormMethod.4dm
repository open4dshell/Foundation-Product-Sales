//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Hook_IO_OutputFormMethod

// This hook is called from the Fnd_IO_OutputFormMethod method during all
//   output form events.

// Fnd_Gen_CurrentTable (or 4D's Current form table) returns the current table;
// 4D's Form event code returns the current form event.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Foundation on Dec 1, 2026.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

//MARK: Example code
// See https://foundation.open4dshell.com/docs/io

//If ((Form event code=On Load) && (Fnd_Gen_CurrentTable=(->[MyTable])))
//	// Set up the form here.
//End if 

//MARK:- Your code

// This hook is called from the Fnd_IO_OutputFormMethod method during all output form events.

// Call 4D's 'Current form table' or Foundation's Fnd_Gen_CurrentTable function
// to determine the current table.
// Use 4D's 'Form event' function to determine the current form event.

var $formEventCode_i : Integer
var $currentTable_ptr : Pointer

$formEventCode_i:=Form event code
$currentTable_ptr:=Fnd_Gen_CurrentTable

Case of 
	: ($formEventCode_i=On Load)
		
		Case of 
			: ($currentTable_ptr=(->[Invoices])) | ($currentTable_ptr=(->[Products]))
				
		End case 
		
End case 

//MARK:- End of your code
