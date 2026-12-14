;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

#Include DynamicObject.ahk
#Include Dictionary.ahk
#Include ShellHook.ahk
#Include Script.ahk
#Include Void.ahk
#Include List.ahk
#Include AutomationTarget_Window.ahk



class AutomationTarget_Application extends DynamicObject {
	exe := ""
	ahk_exe => "ahk_exe " this.exe
	Instances := Dictionary()
	ActiveInstance => this.GetActiveInstance()
	LastInstance := ""
	
	start() => this.exe ? Run(this.exe) : Void()
	close(){
		for instance in this.Instances
			instance.Close()
	}
	wait(){
		while(this.Instances.Size == 0){
			Script.Sleep(100)
			this.GetRunningInstances()
		}
	}

	__New(exe:=""){
		super.__New()
		if(!exe)
			exe := "Autohotkey64.exe"
		this.exe := exe
		this.EnableShellHook()
		;this.GetRunningInstances()
	}

	__Imports => [ShellHook]

	GetActiveInstance(){
		;TODO get active instance
		this.LastInstance := this.ActiveInstance
	}

	GetRunningInstances(){
		For hwnd in WinGetList(this.ahk_exe)
			if(!this.Instances.Has(hwnd))
				this.Instances[hwnd] := AutomationTarget_Window(hwnd)
	}

	ShellMessage(*) => Void() ; TODO - handle new and closed instances here

}