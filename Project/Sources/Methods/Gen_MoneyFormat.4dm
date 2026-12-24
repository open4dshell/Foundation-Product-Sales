//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Gen_MoneyFormat --> Text

// The display format for amounts of money, with the currency sign.

//   OBJECT SET FORMAT([Invoices]Total; Gen_MoneyFormat)

// Access: Shared

// Parameters: None

// Returns:
//   $format_t : Text : The format

// Created by Wayne Stewart on 2026-12-24
// ----------------------------------------------------

#DECLARE()->$format_t : Text

If (Storage.FPS=Null)  // A form opened before Foundation has started
	Gen_InitStorage
End if 

$format_t:=Storage.FPS.moneyFormat
