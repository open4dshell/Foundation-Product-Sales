// ----------------------------------------------------

// Object Method: Postal Code


// Created by Dave Batton on Oct 1, 2004

// ----------------------------------------------------


Case of 
	: (Form event code=On Data Change)
		If ((Contacts_AddressStyle([Contacts]Country)="US") | (Contacts_AddressStyle([Contacts]Country)="Canada"))
			Self->:=Fnd_Data_FormatPostalCode(Self->)  // Would take the space out of a British postcode
		End if 
End case 
