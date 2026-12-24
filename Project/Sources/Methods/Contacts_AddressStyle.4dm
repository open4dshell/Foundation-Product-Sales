//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Contacts_AddressStyle ($country_t : Text) --> Text

// Says how a country writes the last line of an address.

// Access: Shared

// Parameters:
//   $country_t : Text : The country, in English or French

// Returns:
//   $style_t : Text : One of:
//      "US"         City, State Zip: the USA, and a blank country
//      "Canada"     the same, with a province
//      "Australia"  Suburb  State  Postcode
//      "British"    City  Region  Postcode: the UK, Ireland and New Zealand
//      "Other"      Postcode City (Province)

// Created by Wayne Stewart on 2026-12-24
// ----------------------------------------------------

#DECLARE($country_t : Text)->$style_t : Text

Case of 
	: (($country_t="") | (Contacts_IsUSA($country_t)) | ($country_t="Etats-Unis"))
		$style_t:="US"
		
	: ($country_t="Canada")
		$style_t:="Canada"
		
	: (($country_t="Australia") | ($country_t="Australie"))
		$style_t:="Australia"
		
	: (($country_t="United Kingdom") | ($country_t="Royaume-Uni"))
		$style_t:="British"
		
	: (($country_t="Ireland") | ($country_t="Irelande") | ($country_t="Irlande"))  // Irelande is the spelling in Countries (FR)
		$style_t:="British"
		
	: (($country_t="New Zealand") | ($country_t="Nouvelle-Zélande"))
		$style_t:="British"
		
	Else 
		$style_t:="Other"
End case 
