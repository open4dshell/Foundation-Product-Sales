// ----------------------------------------------------
// Object Method: Pref_NavPaletteCheckbox_i
// ----------------------------------------------------

Case of 
	: (Form event code=On Clicked)
		Fnd_Pref_SetBoolean("Fnd_Nav: Open at Startup"; (OBJECT Get value("Pref_NavPaletteCheckbox_i")=1))
End case 
