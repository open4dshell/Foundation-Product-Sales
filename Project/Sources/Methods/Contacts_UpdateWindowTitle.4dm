//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Contacts_UpdateWindowTitle

// Updates the window title and the item in the Window menu.

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Feb 23, 2005
// Wayne Stewart, 2026-12-24 - sets the title of the open window; it only set the next one
// ----------------------------------------------------

var $title_t : Text

// M: or N: shows which form is on trial, as in Fnd_Hook_IO_DisplayRecord
$title_t:=Choose(Current form name="Input_Modern"; "M: "; "N: ")+"Contact: "+Contacts_FullName

SET WINDOW TITLE($title_t; Current form window)
Fnd_Menu_Window_Add
