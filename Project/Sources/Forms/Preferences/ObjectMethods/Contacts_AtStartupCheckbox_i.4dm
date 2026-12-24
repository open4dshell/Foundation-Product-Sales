// ----------------------------------------------------

// Object Method: Contacts_AtStartupCheckbox_i

// ----------------------------------------------------


Case of 
	: (Form event code=On Clicked)
		Fnd_Pref_SetBoolean("Display Contacts at Startup"; (OBJECT Get value("Contacts_AtStartupCheckbox_i")=1))
End case 
