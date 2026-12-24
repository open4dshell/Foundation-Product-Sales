//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Compiler_Contacts

// Compiler variables related to the Contacts handling routines.
// Just for use by the compiler.  Not called directly.

// Parameters: None

// Returns: Nothing

// Created by 4D, Inc. on May 2, 2003
// Modified by 4D, Inc. on Jun 27, 2003
//   Removed two Company variable declarations that were already in the Compiler_Company method.
// ----------------------------------------------------

// Variables
C_LONGINT(CONTACTS_EMAILBUTTON_I)
C_LONGINT(CONTACTS_WEBBUTTON_I)
C_TEXT(CONTACTS_NAMEADDRESS_T)
C_TEXT(CONTACTS_PHONEEMAIL_T)
C_TEXT(CONTACTS_STATELABEL_T)
C_TEXT(CONTACTS_POSTALCODELABEL_T)

// Arrays
ARRAY TEXT(CONTACTS_COUNTRYPOPUP_AT; 0)
ARRAY POINTER(Contacts_FindFields_aptr; 0)

// Parameters
If (False)  // Parameter declarations should never be run
	C_TEXT(Contacts_FullName; $0)
	
	C_TEXT(Contacts_FullAddress; $0)
	C_BOOLEAN(Contacts_FullAddress; $1; $2)
	
	C_TEXT(Contacts_AddressStyle; $0; $1)
	
	C_BOOLEAN(Contacts_IsUSA; $0)
	C_TEXT(Contacts_IsUSA; $1)
End if
