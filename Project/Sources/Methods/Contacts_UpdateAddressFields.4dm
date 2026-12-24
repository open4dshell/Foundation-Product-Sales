//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------

// Project Method: Contacts_UpdateAddressFields


// Displays the proper set of address fields based on the selected country.


// Parameters: None


// Returns: Nothing


// Created by Dave Batton on Jul 13, 2004
// Wayne Stewart, 2026-12-24 - State is shown for every country and no longer blanked; Australian and British order

// ----------------------------------------------------


var $style_t; $city_t; $state_t; $postalCode_t : Text

$style_t:=Contacts_AddressStyle([Contacts]Country)

// Two sets of the same three fields, so the Tab key follows the order shown
OBJECT SET VISIBLE(*; "Contacts_US@"; $style_t#"Other")  // City, state, postal code
OBJECT SET VISIBLE(*; "Contacts_Other@"; $style_t="Other")  // Postal code, city, province

$city_t:=Fnd_VS_FieldName(->[Contacts]City)
$state_t:=Fnd_VS_FieldName(->[Contacts]State)
$postalCode_t:=Fnd_VS_FieldName(->[Contacts]PostalCode)

Case of 
	: ($style_t="US")
		$state_t:=Fnd_Loc_GetString("Loc_Contacts"; "StateLabel")
		$postalCode_t:=Fnd_Loc_GetString("Loc_Contacts"; "ZipCodeLabel")
		
	: ($style_t="Australia")
		$city_t:=Fnd_Loc_GetString("Loc_Contacts"; "SuburbLabel")
		$state_t:=Fnd_Loc_GetString("Loc_Contacts"; "StateLabel")
		$postalCode_t:=Fnd_Loc_GetString("Loc_Contacts"; "PostcodeLabel")
		
	: ($style_t="British")
		$postalCode_t:=Fnd_Loc_GetString("Loc_Contacts"; "PostcodeLabel")
		
	Else   // Canada and the rest
		$state_t:=Fnd_Loc_GetString("Loc_Contacts"; "ProvinceLabel")
End case 

OBJECT SET TITLE(*; "Contacts_USCityLabel"; $city_t)
OBJECT SET TITLE(*; "Contacts_OtherStateLabel"; $state_t)
Contacts_StateLabel_t:=$state_t
Contacts_PostalCodeLabel_t:=$postalCode_t
