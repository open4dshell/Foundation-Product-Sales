// ----------------------------------------------------

// Object Method: Invoices_SelectContactButton_i


// Created by 4D, Inc. on May 2, 2003
// Wayne Stewart (Claude), 2026-12-14 - Chooses the contact with Fnd_Slct_Record

// ----------------------------------------------------

var $record_i : Integer

READ ONLY([Contacts])
ALL RECORDS([Contacts])
ORDER BY([Contacts]; [Contacts]LastName; >; [Contacts]FirstName; >)

Fnd_Slct_Icon(Get 4D folder(Current resources folder)+"Foundation"+Folder separator+"logo.png")
Fnd_Slct_SetFields(->[Contacts]; ->[Contacts]LastName; ->[Contacts]FirstName; ->[Contacts]Company; ->[Contacts]City)
Fnd_Slct_SetFormText("Select a contact for this invoice.")
$record_i:=No current record  // So a call that fails assigns nothing
$record_i:=Fnd_Slct_Record(->[Contacts]; "Current"; True)

If ($record_i>=0)  // The chosen contact is now the current [Contacts] record
	[Invoices]Contact_ID:=[Contacts]Contact_ID
	Invoices_UpdateContactInfo
End if 
