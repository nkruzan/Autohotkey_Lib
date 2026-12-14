;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0


#Include DynamicObject.ahk
#Include Dictionary.ahk
#Include Window.ahk
#Include WindowProc.ahk
#Include ShellHook.ahk
#Include Void.ahk
#Include AutomationTarget_Control.ahk

class AutomationTarget_Window extends DynamicObject {
	hwnd := ""
	controls := Dictionary()
	__New(hwnd){
		this.hwnd := hwnd
		super.__New()
		this.Update()
		this.EnableShellHook()
	}
	__Imports => [Window,ShellHook,WindowProc]

	__Get(Key) => (this.controls.Has(Key)?this.controls[Key]:"")

	Update(){
		this.controls := Dictionary()
		index := 0
		For hwnd in this.ControlsHwnd() {
			index++
			c := AutomationTarget_Control(hwnd)
			this.controls[index] := c
			this.controls[c.ClassNN] := c
			this.controls[hwnd] := c
		}
	}

	WindowProc(*) => Void

	ShellMessage(wParam, lParam, msg, hwnd) {
		static HSHELL_WINDOWDESTROYED := 2
		static HSHELL_WINDOWACTIVATED := 4
		static HSHELL_ENDTASK := 10
		static HSHELL_MONITORCHANGED := 16
		static HSHELL_MONITORCHANGEDH := 32784
		if !(lParam == this.hwnd)
			return
		Switch(wParam){
			Case HSHELL_WINDOWDESTROYED,HSHELL_ENDTASK:
				this.DisableShellHook()
				this.controls := Dictionary()
			Case HSHELL_WINDOWACTIVATED,HSHELL_MONITORCHANGED,HSHELL_MONITORCHANGEDH:
				this.Update()
		}
	}

	Display {
		get {
			static MONITOR_DEFAULTTONEAREST := 2
			if !hMonitor := DllCall("MonitorFromWindow", "Ptr", this.hwnd, "UInt", MONITOR_DEFAULTTONEAREST, "Ptr")
				return 0
			MonitorInfo := Buffer(40,0)
		    NumPut("UInt", 40, MonitorInfo, 0)
			if !DllCall("GetMonitorInfo", "Ptr", hMonitor, "Ptr", MonitorInfo)
				return 0
			rLeft   := NumGet(MonitorInfo, 4, "Int")
			rTop    := NumGet(MonitorInfo, 8, "Int")
			rRight  := NumGet(MonitorInfo, 12, "Int")
			rBottom := NumGet(MonitorInfo, 16, "Int")
			Loop MonitorGetCount() {
				MonitorGet(A_Index, &l, &t, &r, &b)
				if (l=rLeft && t=rTop && r=rRight && b=rBottom)
					return A_Index
			}
			return 0
		}
	}
}
