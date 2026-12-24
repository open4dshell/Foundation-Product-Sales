//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Gen_SetLabel (object name; label)

// Sets the text of a label on the current form, followed by the localised colon
//   (":" in English, " :" in French). Call it from the form's On Load event.

//   Gen_SetLabel("Contacts_CompanyLabel"; Fnd_VS_FieldName(->[Contacts]Company))

// Access: Shared

// Parameters:
//   $objectName_t : Text : The name of the static text object
//   $label_t : Text : The label, without its colon

// Returns: Nothing

// Created by Wayne Stewart on 2026-12-24
// ----------------------------------------------------

#DECLARE($objectName_t : Text; $label_t : Text)

OBJECT SET TITLE(*; $objectName_t; $label_t+Fnd_Loc_GetString("Loc_General"; "Colon"))
