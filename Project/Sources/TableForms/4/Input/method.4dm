// ----------------------------------------------------

// Form Method: [Contacts].Input


// Created by 4D, Inc. on May 2, 2003

// ----------------------------------------------------


Case of 
	: (Form event code=On Load)
		SET DATABASE PARAMETER(Current process debug log recording; 2+4)
		
		Fnd_SqNo_SetRecordID
		
		// Labels: field titles, except for three.
		
		Gen_SetLabel("Contacts_NameLabel"; Fnd_Loc_GetString("Loc_Contacts"; "NameColumnLabel"))
		Gen_SetLabel("Contacts_CompanyLabel"; Fnd_VS_FieldName(->[Contacts]Company))
		Gen_SetLabel("Contacts_AddressLabel"; Fnd_VS_FieldName(->[Contacts]Address))
		Gen_SetLabel("Contacts_CountryLabel"; Fnd_VS_FieldName(->[Contacts]Country))
		Gen_SetLabel("Contacts_PhoneLabel"; Fnd_VS_FieldName(->[Contacts]Phone))
		Gen_SetLabel("Contacts_EmailLabel"; Fnd_VS_FieldName(->[Contacts]EmailAddress))
		Gen_SetLabel("Contacts_WebSiteLabel"; Fnd_VS_FieldName(->[Contacts]Web Site))
		Gen_SetLabel("Contacts_NotesLabel"; Fnd_VS_FieldName(->[Contacts]Notes))
		Gen_SetLabel("Contacts_InvoicesLabel"; Fnd_VS_TableName(->[Invoices]))
		OBJECT SET TITLE(*; "Contacts_VoiceLabel"; Fnd_Loc_GetString("Loc_Contacts"; "VoiceLabel"))
		
		Case of 
			: (Fnd_Loc_LanguageCode="FR")
				LIST TO ARRAY("Countries (FR)"; Contacts_CountryPopup_at)
			Else 
				LIST TO ARRAY("Countries (EN)"; Contacts_CountryPopup_at)
		End case 
		Contacts_CountryPopup_at{0}:=[Contacts]Country
		
		Contacts_UpdateAddressFields
		Contacts_UpdateWindowTitle
		
		Fnd_Incl_Attach("Contacts-Invoices"; "invoice"; Null; New object("orderBy"; "InvoiceNumber asc"; "buttons"; "add edit delete"))
		Fnd_Incl_Table(->[Invoices])
		Fnd_Incl_AddField(->[Invoices]InvoiceNumber; 60; Fnd_Loc_GetString("Loc_Invoices"; "NumberColumnLabel"); Align left; "000000")
		Fnd_Incl_AddField(->[Invoices]InvoiceDate; 90; Fnd_Loc_GetString("Loc_Invoices"; "DateColumnLabel"))
		Fnd_Incl_AddField(->[Invoices]Total; 120; Fnd_VS_FieldName(->[Invoices]Total); Align right; Gen_MoneyFormat)
		
		
	: (Form event code=On Unload)
		SET DATABASE PARAMETER(Current process debug log recording; 0)
		
		
End case 


// Disable the Email button if there is no email address.

//If ([Contacts]EmailAddress="")
//DISABLE BUTTON(->Contacts_EmailButton_i)
//Else 
//ENABLE BUTTON(->Contacts_EmailButton_i)
//End if 

// Disable the Web button if there is no email address.

If ([Contacts]Web Site="")
	DISABLE BUTTON(->Contacts_WebButton_i)
Else 
	ENABLE BUTTON(->Contacts_WebButton_i)
End if 

Fnd_IO_InputFormMethod