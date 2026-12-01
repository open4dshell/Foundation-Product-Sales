//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Hook_List_SetEditableLists

// Foundation calls this hook to learn which lists the List Editor window offers.

// Call Fnd_List_AddToListEditor once for each list to make available in the List Editor.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Foundation on Dec 1, 2026.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

//MARK: Example code
// See https://foundation.open4dshell.com/docs/list

//Fnd_List_AddToListEditor("My List")

//MARK:- Your code

// Use this method to specify the names of the editable lists.  The lists

Case of 
	: (Fnd_Loc_LanguageCode="FR")
		Fnd_List_AddToListEditor("Countries (FR)")
		Fnd_List_AddToListEditor("Invoice Terms (FR)")
	Else 
		Fnd_List_AddToListEditor("Countries (EN)")
		Fnd_List_AddToListEditor("Invoice Terms (EN)")
End case 

//MARK:- End of your code
