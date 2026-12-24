//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Project_Methods","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Hook_Shell_Startup

// This hook is called while the startup dialog is displayed.

// Put your startup code here. You can also run startup code before or after
//   the call to Fnd_Shell_OnStartup in your On Startup database method.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Foundation on Dec 1, 2026.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

//MARK: Example code
// See https://foundation.open4dshell.com/docs/io

//If (Fnd_Pref_GetBoolean("Display My Table at Startup"; True))
//	Fnd_IO_DisplayTable(->[MyTable])
//End if 

//MARK:- Your code

// Place any startup code here that you want to run while the startup
//   dialog is displayed.
// You can also call your startup stuff before or after Fnd_Shell_OnStartup
//   is called from the On Startup database method.

// Modified by Dave Batton on Aug 29, 2004
//   Added some code to handle money formats.

var $i; $delayUntilTicks_i : Integer

Gen_InitStorage



Fnd_Shell_ExcludeFromQuit("AdminWorker")
For ($i; 0; 4)
	Fnd_Shell_ExcludeFromQuit("Spare Process "+String($i))
End for 

Fnd_Shell_ExcludeFromQuit("$DevQuickOpenListener")
Fnd_Shell_ExcludeFromQuit("$Fnd_Log_Writer")  // Constant: Fnd_Log_Writer
Fnd_Shell_ExcludeFromQuit("$Log Writer")
Fnd_Shell_ExcludeFromQuit("$Process Viewer")
Fnd_Shell_ExcludeFromQuit("$xx")
Fnd_Shell_ExcludeFromQuit("$zip worker")
Fnd_Shell_ExcludeFromQuit("4D Compiler")
Fnd_Shell_ExcludeFromQuit("4DIReport_SP_Scheduler")
Fnd_Shell_ExcludeFromQuit("4DIReport_W_CreateReportFile")
Fnd_Shell_ExcludeFromQuit("AdminWorker")
Fnd_Shell_ExcludeFromQuit("Application Process")
Fnd_Shell_ExcludeFromQuit("BackupProcess")
Fnd_Shell_ExcludeFromQuit("Debug Log Tidy")
Fnd_Shell_ExcludeFromQuit("DevQuickOpen_Worker")
Fnd_Shell_ExcludeFromQuit("DevQuickOpenWorker")
Fnd_Shell_ExcludeFromQuit("Fnd_Shell_Quitter")
Fnd_Shell_ExcludeFromQuit("Fnd_SqNo_Distributor process")
Fnd_Shell_ExcludeFromQuit("Internal Time Process")
Fnd_Shell_ExcludeFromQuit("Log Flusher")
Fnd_Shell_ExcludeFromQuit("Log Maintenance")
Fnd_Shell_ExcludeFromQuit("Log Writer")
Fnd_Shell_ExcludeFromQuit("Sched_Dispatch")
Fnd_Shell_ExcludeFromQuit("Sched_Loop")
Fnd_Shell_ExcludeFromQuit("Spare Process 0")
Fnd_Shell_ExcludeFromQuit("Spare Process 1")
Fnd_Shell_ExcludeFromQuit("Spare Process 2")
Fnd_Shell_ExcludeFromQuit("Spare Process 3")
Fnd_Shell_ExcludeFromQuit("Spare Process 4")
Fnd_Shell_ExcludeFromQuit("Spare Process 5")
Fnd_Shell_ExcludeFromQuit("Spare Process 6")
Fnd_Shell_ExcludeFromQuit("Spare Process 7")
Fnd_Shell_ExcludeFromQuit("Spare Process 8")
Fnd_Shell_ExcludeFromQuit("Spare Process 9")
Fnd_Shell_ExcludeFromQuit("Spare Process")
Fnd_Shell_ExcludeFromQuit("syn_ApplyUpdates")
Fnd_Shell_ExcludeFromQuit("Syn_PullFromServer")
Fnd_Shell_ExcludeFromQuit("Syn_PushToServer")
Fnd_Shell_ExcludeFromQuit("theStamper")

Fnd_Shell_ExcludeFromQuit("CA_ShowQuickLauncher")
Fnd_Shell_ExcludeFromQuit("Snippet_ShowSelectorWindow")
Fnd_Shell_ExcludeFromQuit("CA_ShowAnalysisWindow")



If (Records in table([Invoices])=0)
	Fnd_SqNo_Set("Invoice Number"; 1001)  // Start invoices at this number. Don't localize this.
End if 

// Every input form is shown with DIALOG, and so has a Form object, which included lists need.
Fnd_IO_UseDialog(True)

If (Fnd_Pref_GetBoolean("Display Contacts at Startup"; True))
	Fnd_IO_DisplayTable(->[Contacts])  // Display the Contacts table window.
End if 

If (Fnd_Pref_GetBoolean("Display Invoices at Startup"; True))
	Fnd_IO_DisplayTable(->[Invoices])  // Just for this demo.
End if 

//If there's no [Company Info] record, display the edit window so the user
//   can create a record.
If (Records in table([CompanyInfo])=0)
	// Delay for one second first, so this window will open up in front of the Contacts window.
	$delayUntilTicks_i:=Tickcount+60  // 60 ticks = 1 second
	Repeat 
		IDLE  // Can't use DELAY PROCESS since we're probably be in the User/Custom Menus process.
	Until (Tickcount>$delayUntilTicks_i)
	Company_EditSettings
End if 

ARRAY TEXT($Components_at; 0)
COMPONENT LIST($Components_at)

// Check for components, only if all four are present
If (Find in array($Components_at; "ORD - Code Analysis")>0)
	If (Find in array($Components_at; "Mainfest Generator")>0)
		If (Find in array($Components_at; "CodeSnippets")>0)
			If (Find in array($Components_at; "IH_Log")>0)
				EXECUTE METHOD("CA_OnStartup")
				EXECUTE METHOD("CA_ShowQuickLauncher")
				EXECUTE METHOD("Snippet_ShowSelectorWindow")
			End if 
		End if 
	End if 
End if 

Fnd_Dev_SchedStart  // Started last; Foundation excludes its watcher from quit

//MARK:- End of your code
