// ----------------------------------------------------
// Object Method: State

// Puts an abbreviation, such as VIC or OR, in capitals. A full name is left as typed.

// Created by Wayne Stewart on 2026-12-24
// ----------------------------------------------------

If (Length(Self->)<=3)
	Self->:=Uppercase(Self->)
End if 
