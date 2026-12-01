//%attributes = {"invisible":false,"shared":true,"folder":"Fnd_Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Host_GetIntegerValue ($variableName_t) --> Integer

// Allows a component to get the value of a host integer variable, such as OK,
//   which the component cannot see from its own namespace.

// Access: Shared

// Parameters: 
//   $variableName_t : Text : The variable name

// Returns:
//   $value_i : Integer : The variable's value

// Created by Foundation on 2026-12-01.
//   Foundation needs this method to reach your database. Do not edit it; Foundation replaces it when it changes.
// ----------------------------------------------------

#DECLARE($variableName_t : Text)->$value_i : Integer

$value_i:=Formula from string($variableName_t).call()  // Created here, so it reads the host's variable
