//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Hook_IO_InputFormMethod

// This hook is called from the Fnd_IO_InputFormMethod method during all
//   input form events.

// Fnd_Gen_CurrentTable (or 4D's Current form table) returns the current table;
// 4D's Form event code returns the current form event.
// On Validate is sent to Fnd_Hook_IO_OnValidate by Foundation; do not handle it here.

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

// This hook is called from the Fnd_IO_InputFormMethod method during all input form events.

// Call 4D's 'Current form table' or Foundation's Fnd_Gen_CurrentTable function
// to determine the current table.
// Use 4D's 'Form event' function to determine the current form event.

var $table_ptr : Pointer
var $formEvent_o : Object

$table_ptr:=Current form table
$formEvent_o:=FORM Event



Case of 
	: ($formEvent_o.code=On Load)
		Case of 
			: ($table_ptr=(->[Products]))
				Fnd_SqNo_SetRecordID
				
				OBJECT SET TITLE(*; "Products_NumberLabel"; Fnd_Loc_GetString("Loc_Products"; "NumberLabel"))
				OBJECT SET TITLE(*; "Products_NameLabel"; Fnd_Loc_GetString("Loc_Products"; "NameLabel"))
				Gen_SetLabel("Products_DescriptionLabel"; Fnd_VS_FieldName(->[Products]Description))
				Gen_SetLabel("Products_PriceLabel"; Fnd_VS_FieldName(->[Products]ListPrice))
				
				Fnd_Loc_FixLabelWidths("Products_NumberLabel"; ->[Products]ProductNumber; "Products_NameLabel"; ->[Products]ProductName; "Products_DescriptionLabel"; ->[Products]Description)
				Fnd_Loc_FixLabelWidths("Products_PriceLabel"; ->[Products]ListPrice)
				
				OBJECT SET FORMAT([Products]ListPrice; Gen_MoneyFormat)
				
				
				
				
				
				
				
		End case 
		
End case 

//MARK:- End of your code
