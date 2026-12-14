;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

class WindowProc extends Object {
	hwnd := ""
	AppWindowProc := ""
	OurWindowProc := ""

	EnableWindowProc(){
		static GWL_WNDPROC := -4
		SetWindowLong := A_PtrSize=8 ? "SetWindowLongPtr" : "SetWindowLong"
		this.OurWindowProc := CallbackCreate(ObjBindMethod(this, "WindowProc"))  ; Avoid fast-mode for subclassing.
		this.AppWindowProc := DllCall(SetWindowLong, "Ptr", this.hwnd, "Int", GWL_WNDPROC, "Ptr", this.OurWindowProc, "Ptr")
	}

	DisableWindowProc(){
		static GWL_WNDPROC := -4
		if(!this.AppWindowProc)
			return
		SetWindowLong := A_PtrSize=8 ? "SetWindowLongPtr" : "SetWindowLong"
		DllCall(SetWindowLong, "Ptr", this.hwnd, "Int", GWL_WNDPROC, "Ptr", this.AppWindowProc, "Ptr")
		CallbackFree(this.OurWindowProc)
		this.OurWindowProc := ""
	}

	WindowProc(hwnd, uMsg, wParam, lParam){
		Critical
		if(this.AppWindowProc)
			return DllCall("CallWindowProc", "Ptr", this.AppWindowProc, "Ptr", hwnd, "UInt", uMsg, "Ptr", wParam, "Ptr", lParam)
	}
}
