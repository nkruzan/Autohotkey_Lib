;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

#Include WindowPosition.ahk

class Control extends Object {

	hwnd := 0

	__New(hwnd){
		this.hwnd := hwnd
	}

	Parent {
		get{
			try DllCall("GetParent", "Ptr", this.hwnd, "Ptr")
		}
	}

	ClassNN {
		get{
			try ControlGetClassNN(this.hwnd)
		}
	}

	Items {
		get{
			try ControlGetItems(this.hwnd)
		}
	}

	CurrentCol {
		get{
			try EditGetCurrentCol(this.hwnd)
		}
	}

	CurrentLine {
		get{
			try EditGetCurrentLine(this.hwnd)
		}
	}

	GetLine(LineNumber){
		try return EditGetLine(LineNumber, this.hwnd)
	}

	LineCount{
		get{
			try EditGetLineCount(this.hwnd)
		}
	}

	SelectedText {
		get{
			try EditGetSelectedText(this.hwnd)
		}
	}

	Paste(String){
		try return EditPaste(String, this.hwnd)
	}

	Enabled{
		get{
			try ControlGetEnabled(this.hwnd)
		}
		set{
			try ControlSetEnabled(value, this.hwnd)
		}
	}

	Checked{
		get{
			try ControlGetChecked(this.hwnd)
		}
		set{
			try ControlSetChecked(value, this.hwnd)
		}
	}

	Choice{
		get{
			try ControlGetChoice(this.hwnd)
		}
		set{
			try ControlChooseString(value, this.hwnd)
		}
	}

	Index{
		get{
			try ControlGetIndex(this.hwnd)
		}
		set{
			try ControlChooseIndex(value, this.hwnd)
		}
	}

	Visible{
		get{
			try ControlGetVisible(this.hwnd)
		}
		set{
			try value ? ( !this.visible ? ControlShow(this.hwnd) : i:=0 ) : (this.visible ? ControlHide(this.hwnd): i:=0 )
		}
	}

	Text{
		get{
			try ControlGetText(this.hwnd)
		}
		set{
			try ControlSetText(value, this.hwnd)
		}
	}

	Style{
		get{
			try ControlGetStyle(this.hwnd)
		}
		set{
			try ControlSetStyle(value, this.hwnd)
		}
	}

	ExStyle{
		get{
			try ControlGetExStyle(this.hwnd)
		}
		set{
			try ControlSetExStyle(value, this.hwnd)
		}
	}

	Position{
		get {
			try ControlGetPos(&OutX, &OutY, &OutWidth, &OutHeight, this.hwnd)
			return WindowPosition(OutX,OutY,OutHeight,OutWidth)
		}
		set {
			try ControlMove(value.x, value.y, value.w, value.h, this.hwnd)
		}
	}

	Hide() => this.Visible := False

	Show() => this.Visible := True

	ShowDropDown(){
		try ControlShowDropDown(this.hwnd)
	}
	HideDropDown(){
		try ControlHideDropDown(this.hwnd)
	}

	AddItem(String){
		try ControlAddItem(String, this.hwnd)
	}

	FindItem(String){
		try ControlFindItem(String, this.hwnd)
	}

	DeleteItem(Index){
		try ControlDeleteItem(Index, this.hwnd)
	}

	Click(){
		try ControlClick(this.hwnd)
	}

	Send(Keys){
		try ControlSend(Keys,this.hwnd)
	}

	SendText(Keys){
		try ControlSendText(Keys,this.hwnd)
	}

	Focus(){
		try ControlFocus(this.hwnd)
	}
}
