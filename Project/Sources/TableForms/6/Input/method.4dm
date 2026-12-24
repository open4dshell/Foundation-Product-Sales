// ----------------------------------------------------
// Form Method: [Invoices].Input

// Created by 4D, Inc. on May 2, 2003
// Modified by Dave Batton on May 22, 2004
//   Now checks that <>Contacts_AddRecordNumber_i is >0 rather than #0 to fix a bug.
// Modified by Dave Batton on Aug 29, 2004
//   Money formats are now handled procedurally.
// Wayne Stewart, 2026-12-24 - shown with DIALOG; the line items are a Foundation included list
// ----------------------------------------------------

C_LONGINT($move_i)
C_LONGINT($left_i; $top_i; $right_i; $bottom_i; $width_i; $height_i)
C_TEXT($windowTitle_t)

Case of 
	: (Form event code=On Load)
		OBJECT SET TITLE(*; "Invoices_NumberLabel"; Fnd_Loc_GetString("Loc_Invoices"; "NumberLabel"))
		OBJECT SET TITLE(*; "Invoices_DateLabel"; Fnd_Loc_GetString("Loc_Invoices"; "DateLabel"))
		OBJECT SET TITLE(*; "Invoices_ContactLabel"; Fnd_Loc_GetString("Loc_Invoices"; "ContactLabel"))
		Gen_SetLabel("Invoices_TermsLabel"; Fnd_VS_FieldName(->[Invoices]Terms))
		
		// Properly size the "Number:" label
		OBJECT GET COORDINATES(*; "Invoices_NumberLabel"; $left_i; $top_i; $right_i; $bottom_i)
		OBJECT GET BEST SIZE(*; "Invoices_NumberLabel"; $width_i; $height_i)
		OBJECT MOVE(*; "Invoices_NumberLabel"; $left_i; $top_i; $left_i+$width_i; $bottom_i; *)
		OBJECT MOVE([Invoices]InvoiceNumber; $width_i-($right_i-$left_i); 0)  // Adjust the position of the Invoice Number field.
		
		// Do the same to the "Terms:" label
		OBJECT GET COORDINATES(*; "Invoices_TermsLabel"; $left_i; $top_i; $right_i; $bottom_i)
		OBJECT GET BEST SIZE(*; "Invoices_TermsLabel"; $width_i; $height_i)
		OBJECT MOVE(*; "Invoices_TermsLabel"; $left_i; $top_i; $left_i+$width_i; $bottom_i; *)
		OBJECT MOVE(Invoices_TermsPopup_at; $width_i-($right_i-$left_i); 0)  // Adjust the position of the Terms combo box.
		
		// We can use a Foundation routine for the "Customer:" label and field,
		//   since we want to maintain the overall width of the two objects.
		Fnd_Loc_FixLabelWidths("Invoices_ContactLabel"; ->Invoices_ContactName_t)
		
		// Localize the form.
		$move_i:=Fnd_Gen_ButtonText(->Invoices_ViewContactButton_i; Fnd_Loc_GetString("Loc_Invoices"; "ViewButton"); Align right)
		OBJECT MOVE(Invoices_ClearContactButton_i; $move_i; 0)
		OBJECT MOVE(Invoices_SelectContactButton_i; $move_i; 0)
		OBJECT MOVE(Invoices_NewContactButton_i; $move_i; 0)
		
		$move_i:=Fnd_Gen_ButtonText(->Invoices_ClearContactButton_i; Fnd_Loc_GetString("Loc_Invoices"; "ClearButton"); Align right)
		OBJECT MOVE(Invoices_SelectContactButton_i; $move_i; 0)
		OBJECT MOVE(Invoices_NewContactButton_i; $move_i; 0)
		
		$move_i:=Fnd_Gen_ButtonText(->Invoices_SelectContactButton_i; Fnd_Loc_GetString("Loc_Invoices"; "SelectButton"); Align right)
		OBJECT MOVE(Invoices_NewContactButton_i; $move_i; 0)
		
		Fnd_Gen_ButtonText(->Invoices_NewContactButton_i; Fnd_Loc_GetString("Loc_Invoices"; "NewButton"); Align right)
		
		Fnd_Gen_ButtonText(->Invoices_LookupLineItemButton_i; Fnd_Loc_GetString("Loc_Invoices"; "LookupItemButton"); Align left)
		
		Fnd_Gen_ButtonText(->Invoices_PrintButton_i; Fnd_Loc_GetString("Loc_Invoices"; "PrintButton"); Align left)
		
		$move_i:=Fnd_Gen_ButtonText(->Invoices_OKButton_i; Fnd_Loc_GetString("Loc_Invoices"; "OKButton"); Align right)
		OBJECT MOVE(Invoices_CancelButton_i; $move_i; 0)
		
		Fnd_Gen_ButtonText(->Invoices_CancelButton_i; Fnd_Loc_GetString("Loc_Invoices"; "CancelButton"); Align right)
		
		OBJECT SET FORMAT([Invoices]Subtotal; Gen_MoneyFormat)  // DB040829 - Added
		OBJECT SET FORMAT([Invoices]Tax; Gen_MoneyFormat)
		OBJECT SET FORMAT([Invoices]Shipping; Gen_MoneyFormat)
		OBJECT SET FORMAT([Invoices]Total; Gen_MoneyFormat)
		
		Gen_SetLabel("Invoices_SubtotalLabel"; Fnd_VS_FieldName(->[Invoices]Subtotal))
		Gen_SetLabel("Invoices_TaxLabel"; Fnd_VS_FieldName(->[Invoices]Tax))
		Gen_SetLabel("Invoices_ShippingLabel"; Fnd_VS_FieldName(->[Invoices]Shipping))
		Gen_SetLabel("Invoices_TotalLabel"; Fnd_VS_FieldName(->[Invoices]Total))
		
		// These last for one record. Form lasts for the whole visit, so set them each time.
		Form.invoiceIsNew:=Is new record([Invoices])
		Form.invoiceKeep:=False  // Fnd_Hook_IO_InputFormButton sets it when the invoice is to be kept
		Form.contactsReadOnly:=Read only state([Contacts])  // Put back at On Unload
		
		START TRANSACTION  // So we can undo changes to the line items.
		
		If (Is new record(Current form table->))
			// Unlike the other tables, we must assign an ID immediately for use by the line item records.
			Fnd_SqNo_SetRecordID
			
			[Invoices]InvoiceNumber:=Fnd_SqNo_Get("Invoice Number")  // Don't localize this.
			
			[Invoices]InvoiceDate:=Current date
			READ ONLY([CompanyInfo])
			ALL RECORDS([CompanyInfo])
			[Invoices]Terms:=[CompanyInfo]DefaultTerms
			
			If (Storage.FPS=Null)
				Gen_InitStorage
			End if 
			Use (Storage.FPS)
				Storage.FPS.newContactRecord:=No current record
			End use 
			
			SAVE RECORD([Invoices])  // A line item can only be added to a saved invoice. Cancelling takes it out again.
		End if 
		
		//SET WINDOW TITLE("Invoice "+String([Invoices]Invoice Number;"|Invoices_InvoiceNumberFormat"))
		
		Case of 
			: (Fnd_Loc_LanguageCode="FR")
				LIST TO ARRAY("Invoice Terms (FR)"; Invoices_TermsPopup_at)
			Else 
				LIST TO ARRAY("Invoice Terms (EN)"; Invoices_TermsPopup_at)
		End case 
		Invoices_TermsPopup_at{0}:=[Invoices]Terms
		
		// Update the variable that displays the related [Contacts] record.
		Invoices_UpdateContactInfo
		
		Fnd_Incl_Attach("Invoices-LineItems"; "lineItem"; Null; New object("orderBy"; "LineItem_ID asc"; "buttons"; "add delete"; "onCellChange"; "LineItems_CellChanged"; "onAddRow"; "LineItems_RowAdded"; "onDeleteRow"; "LineItems_RowDeleted"))
		Fnd_Incl_Table(->[LineItems])
		Fnd_Incl_AddField(->[LineItems]Quantity; 50; Fnd_Loc_GetString("Loc_Invoices"; "QuantityLabel"); Align right; ""; True)
		Fnd_Incl_AddField(->[LineItems]ProductNumber; 90; Fnd_Loc_GetString("Loc_Invoices"; "ProductNumberLabel"); Align left; ""; True)
		Fnd_Incl_AddField("product.ProductName"; 151; Fnd_VS_FieldName(->[Products]ProductName))
		Fnd_Incl_AddField(->[LineItems]SellPrice; 85; Fnd_VS_FieldName(->[LineItems]SellPrice); Align right; Gen_MoneyFormat; True)
		Fnd_Incl_AddField(->[LineItems]Extended; 95; Fnd_VS_FieldName(->[LineItems]Extended); Align right; Gen_MoneyFormat)
		
		Fnd_Menu_Window_Add
		
		
	: (Form event code=On Outside Call)
		// If the user clicked the New button to add a new contact, we'll get
		//   get an Outside Call when (if) the record gets saved.
		If (Storage.FPS.newContactRecord>0)  // DB040522 - Changed from #0 to >0 to fix a bug.
			READ ONLY([Contacts])
			GOTO RECORD([Contacts]; Storage.FPS.newContactRecord)
			[Invoices]Contact_ID:=[Contacts]Contact_ID
			Use (Storage.FPS)
				Storage.FPS.newContactRecord:=0
			End use 
		End if 
		// Update the variable that displays the related [Contacts] record.
		// It may have just been updated.
		Invoices_UpdateContactInfo
		
	: (Form event code=On Unload)
		If (Bool(Form.invoiceKeep))
			VALIDATE TRANSACTION
		Else 
			If (Bool(Form.invoiceIsNew))
				Fnd_SqNo_Put("Invoice Number"; [Invoices]InvoiceNumber)
			End if 
			CANCEL TRANSACTION
		End if 
		
		If (Not(Bool(Form.contactsReadOnly)))
			READ WRITE([Contacts])  // This form makes it read-only, and it can be opened over a contact
		End if 
End case 

Fnd_IO_InputFormMethod

If ((Form event code=On Load) && (Bool(Form.invoiceIsNew)))
	OBJECT SET ENABLED(*; "Fnd_IO_FirstButton_i"; False)  // Already saved, so Foundation takes it for an existing record
	OBJECT SET ENABLED(*; "Fnd_IO_PrevButton_i"; False)
	OBJECT SET ENABLED(*; "Fnd_IO_NextButton_i"; False)
	OBJECT SET ENABLED(*; "Fnd_IO_LastButton_i"; False)
End if 
