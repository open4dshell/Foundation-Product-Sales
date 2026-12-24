// ----------------------------------------------------

// Form Method: [Invoices].Invoice


// Created by 4D, Inc. on May 2, 2003

// ----------------------------------------------------


Case of 
	: (Form event code=On Load)
		OBJECT SET TITLE(*; "Invoices_PrintTitle"; Fnd_Loc_GetString("Loc_Invoices"; "PrintTitle"))
		OBJECT SET TITLE(*; "Invoices_PrintBillTo"; Fnd_Loc_GetString("Loc_Invoices"; "PrintBillTo"))
		OBJECT SET TITLE(*; "Invoices_PrintDate"; Fnd_Loc_GetString("Loc_Invoices"; "PrintDate"))
		OBJECT SET TITLE(*; "Invoices_PrintInvoiceNo"; Fnd_Loc_GetString("Loc_Invoices"; "PrintInvoiceNo"))
		OBJECT SET TITLE(*; "Invoices_PrintTerms"; Fnd_Loc_GetString("Loc_Invoices"; "PrintTerms"))
		
		READ ONLY([CompanyInfo])
		ALL RECORDS([CompanyInfo])
		Invoices_CompanyInfo_t:=[CompanyInfo]CompanyName+Char(Carriage return)
		Invoices_CompanyInfo_t:=Invoices_CompanyInfo_t+[CompanyInfo]Address+Char(Carriage return)
		Invoices_CompanyInfo_t:=Invoices_CompanyInfo_t+[CompanyInfo]Phone
		
		Invoices_ContactInfo_t:=Contacts_FullAddress(True; True)
End case 
