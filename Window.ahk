;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

#Include WindowPosition.ahk

class Window extends Object {
	hwnd := 0
	__New(hwnd){
		this.hwnd := hwnd
	}

	Active(){
			try return WinActive("ahk_id " this.hwnd)
	}
	Activate(){
			try WinActivate("ahk_id " this.hwnd)
	}
	ActivateBottom(){
			try WinActivateBottom("ahk_id " this.hwnd)
	}
	Close(){
			try WinClose("ahk_id " this.hwnd)
	}
	Exist(){
			try return WinExist("ahk_id " this.hwnd)
	}
	Class{
		get{
			try WinGetClass("ahk_id " this.hwnd)
		}
	}
	ClientPos{
		get{
			try WinGetClientPos("ahk_id " this.hwnd)
		}
	}
	ControlsClassNN{
		get{
			try WinGetControls("ahk_id " this.hwnd)
		}
	}
	ControlsHwnd{
		get{
			try WinGetControlsHwnd("ahk_id " this.hwnd)
		}
	}
	ControlGetFocus{
		get{
			try ControlGetFocus("ahk_id " this.hwnd)
		}
	}
	Enabled{
		get => !(this.Style & 0x8000000)
		set{
			try WinSetEnabled(value, this.hwnd)
		}
	}
	AlwaysOnTop{
		get => (this.ExStyle & 0x8)
		set{
			try WinSetAlwaysOnTop(value, this.hwnd)
		}
	}
	;Count => try WinGetCount("ahk_id " this.hwnd)
	MinMax{
		get{
			try WinGetControlsHwnd("ahk_id " this.hwnd)
		}
	}
	PID{
		get{
			try WinGetPID("ahk_id " this.hwnd)
		}
	}
	Position{
		get {
			try WinGetPos(&OutX, &OutY, &OutWidth, &OutHeight, "ahk_id " this.hwnd)
			return WindowPosition(OutX,OutY,OutHeight,OutWidth)
		}
		set{
			try WinMove(value.x, value.y, value.w, value.h, "ahk_id " this.hwnd)
		}
	}
	ProcessName{
		get{
			try WinGetProcessName("ahk_id " this.hwnd)
		}
	}
	ProcessPath{
		get{
			try WinGetProcessPath("ahk_id " this.hwnd)
		}
	}
	Style{
		get{
			try WinGetStyle("ahk_id " this.hwnd)
		}
		set{
			try WinSetStyle("ahk_id " value, this.hwnd)
		}
	}
	ExStyle{
		get{
			try WinGetExStyle("ahk_id " this.hwnd)
		}
		set{
			try WinSetExStyle("ahk_id " value, this.hwnd)
		}
	}
	Text{
		get{
			try WinGetText("ahk_id " this.hwnd)
		}
	}
	Title{
		get{
			try WinGetTitle("ahk_id " this.hwnd)
		}
		set{
			try WinSetTitle(value, "ahk_id " this.hwnd)
		}
	}
	TransColor{
		get{
			try WinGetTransColor("ahk_id " this.hwnd)
		}
		set{
			try WinSetTransColor(value, "ahk_id " this.hwnd)
		}
	}
	Transparent{
		get{
			try WinGetTransparent("ahk_id " this.hwnd)
		}
		set{
			try WinSetTransparent(value, "ahk_id " this.hwnd)
		}
	}
	Hide(){
			try WinHide("ahk_id " this.hwnd)
	}
	Kill(){
		try WinKill("ahk_id " this.hwnd)
	}
	CloseWait(){
		try {
			this.Close()
			this.WaitClose()
		}
	}
	KillWait(){
		try {
			this.Kill()
			this.WaitClose()
		}
	}
	Maximize(){
		try WinMaximize("ahk_id " this.hwnd)
	}
	Minimize(){
		try WinMinimize("ahk_id " this.hwnd)
	}
	MoveBottom(){
		try WinMoveBottom("ahk_id " this.hwnd)
	}
	MoveTop(){
		try WinMoveTop("ahk_id " this.hwnd)
	}
	Redraw(){
		try WinRedraw("ahk_id " this.hwnd)
	}
	Region(Options){
		try WinSetRegion(Options,"ahk_id " this.hwnd)
	}
	Restore(){
		try WinRestore("ahk_id " this.hwnd)
	}
	Show(){
		try WinShow("ahk_id " this.hwnd)
	}
	Wait(){
		try WinWait("ahk_id " this.hwnd)
	}
	WaitActive(){
		try WinWaitActive("ahk_id " this.hwnd)
	}
	WaitClose(){
		try WinWaitClose("ahk_id " this.hwnd)
	}
}