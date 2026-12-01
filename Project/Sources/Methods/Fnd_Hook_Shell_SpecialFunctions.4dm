//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Hook_Shell_SpecialFunctions

// This hook is called to build the shell's Special Functions dialog.

// Add your own methods by calling Fnd_List_AddItem. Foundation shows the dialog once the method has run.

// The method you name must be shared ("Shared by components and host database"):
//   Foundation runs it from the component, which cannot see a method that is not.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Foundation on Dec 1, 2026.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

//MARK: Example code
// See https://foundation.open4dshell.com/docs/list

//Fnd_List_AddItem("My Special Function"; "MyMethod")
//Fnd_List_SortList("asc")  // Sort the commands: "asc", "desc" or "none" (the order they were added)

//MARK:- Your code

// Your previous code, kept so you can move it into the lines above by hand. Foundation does not run it.
// Add your own methods here by calling the Fnd_List_AddItem method.

Fnd_List_AddItem("Run Test"; "aaa_Test")

//MARK:- End of your code
