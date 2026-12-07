#SingleInstance Force

^F3::
	Loop {	
		
		
		Send  {esc}
		
		Sleep, 1000 * 60 * 1		
		
	}


^+F3::
	MsgBox "Periodic escapes stopping..."
	run AutoHotkey.exe "%A_ScriptFullPath%" ; create newss
	