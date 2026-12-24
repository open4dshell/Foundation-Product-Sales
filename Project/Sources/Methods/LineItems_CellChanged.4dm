//%attributes = {"invisible":true,"shared":true,"folder":"Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: LineItems_CellChanged ($info_o : Object) --> Boolean

// The invoice form's line items list calls this when a cell has been typed into, before
//   the line is saved. It looks up the product and works out the extended price.

// Access: Shared

// Parameters:
//   $info_o : Object : From Fnd_Incl: entity, attribute, oldValue and list

// Returns:
//   $save_b : Boolean : False puts the old value back

// Created by Wayne Stewart on 2026-12-24
// ----------------------------------------------------

#DECLARE($info_o : Object)->$save_b : Boolean

var $line_e; $product_e : Object
var $products_es : 4D.EntitySelection
var $productID_i : Integer

$line_e:=$info_o.entity
$save_b:=True

Case of 
	: (($info_o.attribute="ProductNumber") & ($line_e.ProductNumber=""))
		$line_e.Product_ID:=0
		$line_e.ListPrice:=0
		$line_e.SellPrice:=0
		
	: ($info_o.attribute="ProductNumber")
		$products_es:=ds.Products.query("ProductNumber = :1"; $line_e.ProductNumber+"@")
		If ($products_es.length=0)
			$products_es:=ds.Products.all()
		End if 
		
		If ($products_es.length=1)
			$product_e:=$products_es.first()
		Else   // None or several match: let the user choose
			USE ENTITY SELECTION($products_es)
			$productID_i:=LineItems_SelectProduct
			If (OK=1)
				$product_e:=ds.Products.get($productID_i)
			End if 
		End if 
		
		$save_b:=($product_e#Null)
		If ($save_b)
			$line_e.Product_ID:=$product_e.Product_ID
			$line_e.ProductNumber:=$product_e.ProductNumber
			$line_e.ListPrice:=$product_e.ListPrice
			$line_e.SellPrice:=$product_e.ListPrice
		End if 
		
	: ($info_o.attribute="SellPrice")
		$line_e.SellPrice:=Round($line_e.SellPrice; 2)  // In case a fraction of a cent gets entered by mistake.
End case 

If ($save_b)
	$line_e.Extended:=Round($line_e.Quantity*$line_e.SellPrice; 2)
	CALL FORM(Current form window; "Invoices_UpdateTotal")  // Runs once the line has been saved
End if 
