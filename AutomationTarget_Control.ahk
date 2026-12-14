;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

#Include DynamicObject.ahk
#Include Control.ahk
class AutomationTarget_Control extends DynamicObject {

;TODO - rework to eliminate the first 2 of these
	static Win32Types := List("Static","Button","Combobox","SysMonthCal32","SysTabControl32","SysDateTimePick32","msctls_statusbar32","msctls_progress32","msctls_trackbar32","msctls_hotkey32","msctls_updown32","SysTreeView32","SysListView32","Edit","ListBox")

	static BaseTypes := List("Picture","Text","Radio","CheckBox","GroupBox","Button","Combobox","DropDownList","MonthCal","Tab2","DateTime","StatusBar","Progress","Slider","Hotkey","UpDown","TreeView","ListView","Edit","ListBox")

	static TypeList := Dictionary(
		"Static",["Text","Picture"],
		"Button",["Button","Radio","Checkbox","GroupBox"],
		"Combobox",["Combobox","DropDownList"],
		"SysMonthCal32","MonthCal",
		"SysTabControl32","Tab2",
		"SysDateTimePick32","DateTime",
		"msctls_statusbar32","StatusBar",
		"msctls_progress32","Progress",
		"msctls_trackbar32","Slider",
		"msctls_hotkey32","Hotkey",
		"msctls_updown32","UpDown",
		"SysTreeView32","TreeView",
		"SysListView32","ListView",
		"Edit","Edit",
		"ListBox","ListBox"
		)
	hwnd := 0

	__Imports => [Control]
	__New(hwnd){
		super.__New()
		this.hwnd := hwnd
	}

	Type => this.GetAHKType(this.ClassNN)

	GetAHKType(ClassNN){
		undef := "__undefined__"
		ambiguous_types := List("Button","Combobox","Static")
		if(!AutomationTarget_Control.Win32Types.contains(ClassNN))
			return undef
		If ambiguous_types.contains(ClassNN)
			Style := this.Style & 0x0f
		switch(ClassNN){
			Case "Button":
				Switch(Style){
					Case 0x9,0x4:
						return "Radio"
					Case 0x2,0x3,0x6:
						return "CheckBox"
					Case 0x7:
						return "GroupBox"
					Default:
						return "Button"
				}
			Case "ComboBox":
				Switch(Style){
					Case 0x1,0x2:
						return "ComboBox"
					Case 0x3:
						return "DropDownList"
					Default:
						return undef
				}
			Case "Static":
				Switch(Style){
					Case 0xe,0x3,0xF:
						return "Picture"
					Case 0xC,0x0,0x1,0x2,0xB:
						return "Text"
					Default:
						return undef
				}
			Default:
				return AutomationTarget_Control.TypeList[ClassNN]
		}
	}
}
