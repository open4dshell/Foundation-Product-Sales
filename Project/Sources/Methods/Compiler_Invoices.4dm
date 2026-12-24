//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Compiler_Invoices

// Compiler variables related to the Invoice handling routines.
// Just for use by the compiler.  Not called directly.

// Parameters: None

// Returns: Nothing

// Created by 4D, Inc. on May 2, 2003
// Modified by 4D, Inc. on Jun 27, 2003
//   Fixed a longint variable that was accidentally declared as a real.
// ----------------------------------------------------

// Variables

C_LONGINT(INVOICES_LOOKUPLINEITEMBUTTON_I)
C_LONGINT(INVOICES_CLEARCONTACTBUTTON_I)
C_LONGINT(INVOICES_NEWCONTACTBUTTON_I)
C_LONGINT(INVOICES_SELECTCONTACTBUTTON_I)
C_LONGINT(INVOICES_VIEWCONTACTBUTTON_I)
C_LONGINT(INVOICES_PRINTBUTTON_I)
C_LONGINT(INVOICES_OKBUTTON_I)
C_LONGINT(INVOICES_CANCELBUTTON_I)
C_LONGINT(INVOICES_CALENDARBUTTON_I)
C_TEXT(INVOICES_COMPANYINFO_T)
C_TEXT(INVOICES_CONTACTINFO_T)
C_TEXT(INVOICES_CONTACTNAME_T)

// Arrays
ARRAY TEXT(INVOICES_CONTACTCOMPANIES_AT; 0)
ARRAY TEXT(INVOICES_CONTACTNAMES_AT; 0)
ARRAY TEXT(INVOICES_TERMSPOPUP_AT; 0)

// Parameters
If (False)  // Parameter declarations should never be run
	C_LONGINT(Invoices_SelectContact; $0)
	
	C_TEXT(Invoices_GetContactInfo; $0)
End if
