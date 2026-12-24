// ----------------------------------------------------

// Object Method: Invoices_LookupLineItemButton_i


// Created by 4D, Inc. on May 2, 2003

// ----------------------------------------------------


var $productID_i : Integer
var $product_e; $line_e; $status_o : Object

ALL RECORDS([Products])
$productID_i:=LineItems_SelectProduct

If (OK=1)
	$product_e:=ds.Products.get($productID_i)
	
	If ($product_e#Null)
		$line_e:=ds.LineItems.new()
		LineItems_RowAdded(New object("entity"; $line_e))  // Its ID and quantity
		$line_e.Invoice_ID:=[Invoices]Invoice_ID
		$line_e.Product_ID:=$product_e.Product_ID
		$line_e.ProductNumber:=$product_e.ProductNumber
		$line_e.ListPrice:=$product_e.ListPrice
		$line_e.SellPrice:=$product_e.ListPrice
		$line_e.Extended:=Round($line_e.Quantity*$line_e.SellPrice; 2)
		$status_o:=$line_e.save()
		
		If ($status_o.success)
			Fnd_Incl_Update("Invoices-LineItems")
			Invoices_UpdateTotal
		Else 
			Fnd_Dlg_Alert($status_o.statusText)
		End if 
	End if 
End if 
