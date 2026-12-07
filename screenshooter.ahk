#SingleInstance Force

^F3::
	Loop {	
		
		text=%Clipboard%
		Send  {PrintScreen}
		Clipboard = %text%
		Sleep, 1000 * 60 * 4
		
		Random, randomValue, 1000, 15000
		Sleep, %randomValue%
	}


^+F3::
	MsgBox "Periodic screenshots stopping..."
	run AutoHotkey.exe "%A_ScriptFullPath%" ; create new	