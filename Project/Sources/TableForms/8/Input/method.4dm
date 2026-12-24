// ----------------------------------------------------

// Form Method: [Company Info].Input


// Created by 4D, Inc. on May 2, 2003

// Modified by Dave Batton on Jun 8, 2004

//   Added localization code.

// ----------------------------------------------------


Case of 
	: (Form event code=On Load)
		Case of 
			: (Fnd_Loc_LanguageCode="FR")
				LIST TO ARRAY("Invoice Terms (FR)"; Company_TermsPopup_at)
			Else 
				LIST TO ARRAY("Invoice Terms (EN)"; Company_TermsPopup_at)
		End case 
		
		
		OBJECT SET TITLE(*; "Company_NameLabel"; Fnd_Loc_GetString("Loc_Company"; "NameLabel"))
		OBJECT SET TITLE(*; "Company_VoiceLabel"; Fnd_Loc_GetString("Loc_Company"; "VoiceLabel"))
		OBJECT SET TITLE(*; "Company_InvoiceLabel"; Fnd_Loc_GetString("Loc_Company"; "InvoicesLabel"))
		Gen_SetLabel("Company_AddressLabel"; Fnd_VS_FieldName(->[CompanyInfo]Address))
		Gen_SetLabel("Company_PhoneLabel"; Fnd_VS_FieldName(->[CompanyInfo]Phone))
		Gen_SetLabel("Company_EmailLabel"; Fnd_VS_FieldName(->[CompanyInfo]EmailAddress))
		Gen_SetLabel("Company_WebSiteLabel"; Fnd_VS_FieldName(->[CompanyInfo]WebSite))
		Gen_SetLabel("Company_TermsLabel"; Fnd_VS_FieldName(->[CompanyInfo]DefaultTerms))
		
		Fnd_Loc_FixLabelWidths("Company_NameLabel"; ->[CompanyInfo]CompanyName; "Company_AddressLabel"; ->[CompanyInfo]Address; "Company_PhoneLabel"; ->[CompanyInfo]Phone; "Company_EmailLabel"; ->[CompanyInfo]EmailAddress; "Company_WebSiteLabel"; ->[CompanyInfo]WebSite)
		
		// Move the "Voice" label back under the Phone field.
		
		OBJECT GET COORDINATES([CompanyInfo]Phone; $fieldLeft_i; $top_i; $right_i; $bottom_i)
		OBJECT GET COORDINATES(*; "Company_VoiceLabel"; $left_i; $top_i; $right_i; $bottom_i)
		OBJECT MOVE(*; "Company_VoiceLabel"; $fieldLeft_i; $top_i; $right_i; $bottom_i; *)
		
		Fnd_Loc_FixLabelWidths("Company_TermsLabel"; ->Company_TermsPopup_at)
		
		If (Is new record(Current form table->))
			Fnd_SqNo_SetRecordID
			[CompanyInfo]CompanyName:=Fnd_Loc_GetString("Loc_Company"; "YourCompanyNameHere")
			If (Size of array(Company_TermsPopup_at)>=1)
				[CompanyInfo]DefaultTerms:=Company_TermsPopup_at{1}
			End if 
		End if 
		
		Company_TermsPopup_at{0}:=[CompanyInfo]DefaultTerms
End case 

Fnd_IO_InputFormMethod