//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------

// Project Method: Contacts_FullAddress (with name; with country)


// Builds a complete mailing address on-the-fly based on the currently

//   loaded [Contacts] record.

// Returns a blank string if there's no address.


// Parameters: None


// Returns:

//   $0 : Text : The full mailing address.


// Created by 4D, Inc. on May 2, 2003
// Wayne Stewart, 2026-12-24 - Australian and British layouts; State shown in brackets where the postal code comes first

// ----------------------------------------------------


C_BOOLEAN($1; $2; $withName; $withCountry)
C_TEXT($0; $fullAddress)

var $cityLine; $style_t : Text

$withName:=$1
$withCountry:=$2

$fullAddress:=""

If ($withName)
	If ([Contacts]Company="")
		$fullAddress:=$fullAddress+Contacts_FullName+Char(Carriage return)
	Else 
		$fullAddress:=[Contacts]Company+Char(Carriage return)
		$fullAddress:=$fullAddress+Fnd_Loc_GetString("Loc_Invoices"; "Attn")+" "+Contacts_FullName+Char(Carriage return)
	End if 
End if 

// We don't add anything unless there's something to add.

// The goal is to return a blank string if there's no address information.

If ([Contacts]Address#"")
	$fullAddress:=$fullAddress+[Contacts]Address+Char(Carriage return)
End if 

$style_t:=Contacts_AddressStyle([Contacts]Country)

Case of 
	: (($style_t="Australia") | ($style_t="British"))  // Wallington  VIC  3222
		$cityLine:=New collection([Contacts]City; [Contacts]State; [Contacts]PostalCode).join("  "; ck ignore null or empty)
		
	: (($style_t="US") | ($style_t="Canada"))  // Portland, OR 97201
		$cityLine:=[Contacts]City
		If (([Contacts]City#"") & ([Contacts]State#""))
			$cityLine:=$cityLine+","
		End if 
		$cityLine:=Fnd_Text_StripSpaces($cityLine+" "+[Contacts]State+" "+[Contacts]PostalCode; 1+2+4)  // Any part may be blank
		
	Else   // 33012 Oviedo (Asturias)
		$cityLine:=[Contacts]PostalCode+" "+[Contacts]City
		If ([Contacts]State#"")
			$cityLine:=$cityLine+" ("+[Contacts]State+")"
		End if 
		$cityLine:=Fnd_Text_StripSpaces($cityLine; 1+2+4)
End case 

$fullAddress:=$fullAddress+$cityLine

If (([Contacts]City#"") | ([Contacts]State#"") | ([Contacts]PostalCode#""))
	$fullAddress:=$fullAddress+Char(Carriage return)
End if 

If ($withCountry)
	$fullAddress:=$fullAddress+[Contacts]Country+Char(Carriage return)
End if 

$0:=$fullAddress
