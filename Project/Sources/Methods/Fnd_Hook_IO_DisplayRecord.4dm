//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Hook_IO_DisplayRecord

// This hook is called just before an input window is displayed.

// Set the window title or position, or specify the input form to use.
// Fnd_Gen_CurrentTable returns the current table.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Foundation on Dec 1, 2026.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

//MARK: Example code
// See https://foundation.open4dshell.com/docs/io

//Case of 
//	: (Fnd_Gen_CurrentTable=(->[MyTable]))
//		Fnd_Wnd_Title("My record: "+[MyTable]MyNameField)
//		Fnd_Wnd_Type(Plain fixed size window)
//		Fnd_Wnd_CloseBox(False)
//		Fnd_IO_DisplayNavButtons(False)
//End case 

//MARK:- Your code

Case of 
	: (Fnd_Gen_CurrentTable=(->[CompanyInfo]))
		Fnd_Wnd_Title(Fnd_Loc_GetString("Loc_Company"; "CompanySettings"))
		Fnd_Wnd_Type(Plain fixed size window)
		Fnd_Wnd_CloseBox(False)
		Fnd_IO_DisplayNavButtons(False)
		
	: (Fnd_Gen_CurrentTable=(->[Contacts]))
		Fnd_Wnd_Title("Contact: "+Contacts_FullName)  // See also Contacts_UpdateWindowTitle.
		
	: (Fnd_Gen_CurrentTable=(->[Invoices]))
		If ([Invoices]InvoiceNumber#0)  // not a new record
			Fnd_Wnd_Title("Invoice: "+String([Invoices]InvoiceNumber; "|Invoices_InvoiceNumberFormat"))
		End if 
		
End case 

// Input_Modern, made by Fnd_Dev_ConvertInputForm, is designed for Liquid Glass and Fluent UI,
//   so 4D 21 R5 and later use it. Earlier versions use Input.
var $modern_b : Boolean
ARRAY TEXT($formNames_at; 0)

If ((Fnd_Gen_CurrentTable=(->[CompanyInfo])) | (Fnd_Gen_CurrentTable=(->[Contacts])) | (Fnd_Gen_CurrentTable=(->[Invoices])) | (Fnd_Gen_CurrentTable=(->[Products])))
	$modern_b:=(Substring(Application version; 1; 3)>="215")  // "2150" is 21 R5, "2200" is 22
	FORM GET NAMES(Fnd_Gen_CurrentTable->; $formNames_at; "Input_Modern")
	$modern_b:=$modern_b & (Size of array($formNames_at)>0)  // They may not have been made yet
	Fnd_IO_InputFormName(Choose($modern_b; "Input_Modern"; "Input"))
End if 

//MARK:- End of your code
