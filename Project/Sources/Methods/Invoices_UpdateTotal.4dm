//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------

// Project Method: Invoices_UpdateTotal


// Updates the invoice total based on all of the line items, the sales tax,

//   and the shipping charges.


// Parameters: None


// Returns: Nothing


// Created by 4D, Inc. on May 2, 2003

// ----------------------------------------------------


var $subtotal_r; $total_r : Real

$subtotal_r:=Round(ds.LineItems.query("Invoice_ID = :1"; [Invoices]Invoice_ID).sum("Extended"); 2)
$total_r:=$subtotal_r+[Invoices]Tax+[Invoices]Shipping

If (([Invoices]Subtotal#$subtotal_r) | ([Invoices]Total#$total_r))  // Assigning the same value would still mark the invoice as changed
	[Invoices]Subtotal:=$subtotal_r
	[Invoices]Total:=$total_r
End if 
