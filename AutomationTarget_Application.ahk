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
	__Imports => [ShellHook]

	exe := ""
	ahk_exe => "ahk_exe " this.exe
	Instances := Dictionary()
	ActiveInstance => this.GetActiveInstance()
	LastInstance := ""
	
	start() => this.exe ? Run(this.exe) : Void()

	close(){
		for key,instance in this.Instances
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
		this.GetRunningInstances()
	}

	GetActiveInstance(){
		;TODO get active instance
		;this.LastInstance := this.ActiveInstance
		this.Instances.Get(WinActive(this.ahk_exe))
	}

	GetRunningInstances(){
		For hwnd in WinGetList(this.ahk_exe)
			if(!this.Instances.Has(hwnd))
				this.Instances[hwnd] := AutomationTarget_Window(hwnd)
	}

	ShellMessage(wParam, lParam, msg, hwnd) {
		HSHELL_WINDOWACTIVATED := 0x0004
		HSHELL_RUDEAPPACTIVATED := 0x8004
		; 0x8004 = HSHELL_RUDEAPPACTIVATED (e.g., fullscreen apps, taskbar, or certain system windows)
		if (wParam = HSHELL_WINDOWACTIVATED || wParam = HSHELL_RUDEAPPACTIVATED) {
			if (lParam = 0) {
				ToolTip("All windows deactivated (Desktop / Taskbar focused)")
				return
			}

			try {
				winTitle := WinGetTitle("ahk_id " lParam)
				winProc  := WinGetProcessName("ahk_id " lParam)
				ToolTip("Activated: " winTitle "`nProcess: " winProc "`nHWND: " lParam)
			} catch {
				; Window may have closed immediately after activation
				ToolTip("Activated HWND: " lParam " (Window no longer exists)")
			}
		}
	}


}
