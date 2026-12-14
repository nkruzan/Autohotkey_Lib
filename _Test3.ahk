;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

#Include System.ahk
#Include Script.ahk
#Include Void.ahk
#Include List.ahk
#Include MessageQueue.ahk
#Include SecureUserSettings.ahk
#Include SecureSessionSettings.ahk
F7::Script.Exit()
#SingleInstance Force

class SuperString extends DynamicObject_v2 {
	__New() => "".base.Prototype := SuperString
}

class _Gui extends Gui {
}


class ClassLab {
	class ClassList extends List {
	}
	class FunctionList extends Dictionary {
	}
	class InitList extends ClassLab.FunctionList {
	}
	class MethodList extends ClassLab.FunctionList {
	}
	class PropertyList extends Dictionary {
	}
	class BaseClass {
		__Type => "ClassLab.BaseClass"

		__InitList := ClassLab.InitList()
		__AddInit(name,fname) => this.__InitList.Add(name,ObjBindMethod(this,fname))
		__TypeList := ClassLab.ClassList()
		__HasType(name) => this.__TypeList.contains(name)
		__InitType() => this.__TypeList.Push(this.__Type)
		__Properties := ClassLab.PropertyList()
		__HasProperty(name) => this.__Properties.Has(name)
		__AddProperty(name,value?) => this.__Properties.Add(name,IsSet(value) ? value : True)
		__Methods := ClassLab.FunctionList()
		__HasMethod(name) => this.__Methods.Has(name)
		__AddMethod(name,fname?) => this.__Methods.Add(name,IsSet(fname) ? fname : True)
;		__Extend(SourceObj,MethodName) => Void()

		__ClassInit() => this.__AddInit("InitType","__InitType")

		__New() => this.__types.Push(this.__type)
	}

	static extend(Target,Source) => Void()

}

class AutomationTarget_UI extends Gui {
	__Imports => [_Gui]
	__New(Name:=Script.UNDEF) => Void(super.__New(),this.Title := Name)
}

ui := AutomationTarget_UI("Some Title")
ui.SetFont("s24")
ui.Add("Text","w400 Center","Some Text")
ui.Show()
Script.Pause()

Script.Globals["SettingsFile"] := "SettingsTest.ini"
;SettingsFile := Script.Globals["SettingsFile"]

class UserConfig extends SecureUserSettings {
	file => Script.Globals["SettingsFile"]
}

class SessionConfig extends SecureSessionSettings {
	file => Script.Globals["SettingsFile"]
}

Queue := MessageQueue.PRIORITY()
Queue.Submit("QueueItem1") ; default priority
Queue.Submit("QueueItem2",Priority:=MessageQueue.Message.Priority.HIGH)
Queue.Submit("Alert!!",Priority:=MessageQueue.Message.Priority.ALERT)
Queue.Submit("QueueItem3",Priority:=MessageQueue.Message.Priority.HIGH)
Queue.Submit("QueueItem4",Priority:=MessageQueue.Message.Priority.LOW)

Config := UserConfig()
;these were previously set, so can be read
Config.Set("1","One")
Config.Set("2","Two")
Config.Set("3","Three")
Config.Set("4","Four")
Config.Set("5","Five")

; these dissapear when script close
Session := SessionConfig()
Session.Set("1","One")
Session.Set("2","Two")
Session.Set("3","Three")
Session.Set("4","Four")
Session.Set("5","Five")

MsgBox(
	"SM_CXICONSPACING: " System.Get("SM_CXICONSPACING") "`n`n"
	"script.globals:" Script.Globals["SettingsFile"] "`n`n"
	"config4:" Config.Get("4") "`n`n"
	"session5:" Session.Get("5") "`n`n"
	"uuid1:" System.GenerateUUID() "`n`n"
	"uuid2:" System.GenerateUUID() "`n`n"
	"uuid3:" System.GenerateUUID() "`n`n"
	"QueueMessage1:" Queue.get() "`n`n"
	"QueueMessage2:" Queue.get() "`n`n"
	"QueueMessage3:" Queue.get() "`n`n"
	"QueueMessage4:" Queue.get() "`n`n"
	"QueueMessage5:" Queue.get() "`n`n"
	)

;Config.Remove("3")

;Script.ListVars()
;Script.Pause()
Script.Exit()
