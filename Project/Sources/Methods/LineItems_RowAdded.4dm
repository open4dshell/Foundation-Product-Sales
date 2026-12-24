//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: LineItems_RowAdded ($info_o : Object) --> Boolean

// The invoice form's line items list calls this with a new line before its first save.
//   It gives the line its ID and a quantity of 1.

// Access: Shared

// Parameters:
//   $info_o : Object : From Fnd_Incl: entity and list

// Returns:
//   $add_b : Boolean : False stops the line being added

// Created by Wayne Stewart on 2026-12-24
// ----------------------------------------------------

#DECLARE($info_o : Object)->$add_b : Boolean

$info_o.entity.LineItem_ID:=Fnd_SqNo_Get(Fnd_SqNo_TableSeqNoName(->[LineItems]))
$info_o.entity.Quantity:=1
$add_b:=True
