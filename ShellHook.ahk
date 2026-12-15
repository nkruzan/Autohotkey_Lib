;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0


class ShellHook extends Object {
	hookMsg := ""
	hookFn := Object()
	nopFn := Object()
	nop(*){
		return
	}

	EnableShellHook(){
		this.hookFn := ObjBindMethod(this, "ShellMessage")
		this.nopFn := ObjBindMethod(this, "nop")
		DllCall("RegisterShellHookWindow", "UInt", A_ScriptHwnd)
		this.hookMsg := DllCall("RegisterWindowMessage", "Str", "SHELLHOOK")
		OnMessage(this.hookMsg, this.hookFn)
		; Unregister the hook cleanly when the script exits
		;OnExit((*) => DllCall("DeregisterShellHookWindow", "Ptr", A_ScriptHwnd))
	}

	DisableShellHook(){
		if this.hookMsg
			OnMessage(this.hookMsg, this.nopFn)
	}

	; dummy example stub
	ShellMessage(wParam, lParam, msg, hwnd) {
		;static HSHELL_HIGHBIT        := 0x8000 ; 32768
		; Mask out the high-order bit (0x8000) to safely match the event code
		;event := wParam & ~HSHELL_HIGHBIT
	}
}
