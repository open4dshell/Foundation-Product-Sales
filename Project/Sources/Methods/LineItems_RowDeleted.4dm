//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: LineItems_RowDeleted ($info_o : Object) --> Boolean

// The invoice form's line items list calls this with a line before it is deleted, so the
//   invoice total follows.

// Access: Shared

// Parameters:
//   $info_o : Object : From Fnd_Incl: entity and list

// Returns:
//   $delete_b : Boolean : False keeps the line

// Created by Wayne Stewart on 2026-12-24
// ----------------------------------------------------

#DECLARE($info_o : Object)->$delete_b : Boolean

CALL FORM(Current form window; "Invoices_UpdateTotal")  // Runs once the line has gone
$delete_b:=True
