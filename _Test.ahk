;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

#Include DynamicObject.ahk
#Include Window.ahk
#Include WindowProc.ahk
#Include ShellHook.ahk
#Include Math.ahk
;#Include AutomationTarget_Control.ahk
;#Include AutomationTarget_Window.ahk

class AWindow extends DynamicObject {
	hwnd := ""
	__New(hwnd) {
		this.hwnd := hwnd
		super.__New()
	}
	__Imports => [Window,WindowProc,ShellHook,Math]

	WindowProc(*) => ""
	ShellMessage(*) => ""
}

Debug_Obj(Obj){
	Output := ""
	Count:=0
	For Name in Obj.OwnProps()
		Count++, Output .= "[" Count "]: " Name "`n"
	For Name in Obj.base.OwnProps()
		Count++, Output .= "[" Count "]: " Name "`n"
	MsgBox(Output)
}


Bar := AWindow(A_ScriptHwnd)

;Bar.Show()

;Debug_Obj(Bar)
;MsgBox(ListMembers(Bar))
;MsgBox("Floor: " Bar.Floor(1.25))
return

ListMembers(target) {
    ; Determine if target is a Class or an Instance
    isClass := (target is Class)
    proto := isClass ? target.Prototype : target
    clsObj := isClass ? target : ObjGetBase(target)

    out := "=== " proto.__Class " ===`n`n"

    ; 1. Static Methods & Properties (on the Class object)
    if (clsObj is Class) {
        out .= "[Static Members]`n"
        for name in clsObj.OwnProps() {
            if (name = "Prototype")
                continue
            desc := clsObj.GetOwnPropDesc(name)
            type := desc.HasOwnProp("Call") ? "Method" : "Property"
            out .= "  (" type ") " name "`n"
        }
        out .= "`n"
    }

    ; 2. Instance Methods & Properties (walking the Prototype chain)
    out .= "[Instance Members]`n"
    seen := Map()
    curr := proto
    while (curr && curr != Object.Prototype && curr != Any.Prototype) {
        owner := curr.HasOwnProp("__Class") ? curr.__Class : "Instance"
        for name in curr.OwnProps() {
            if (name = "__Class" || seen.Has(name))
                continue
            seen[name] := true

            desc := curr.GetOwnPropDesc(name)
            if desc.HasOwnProp("Call")
                kind := "Method"
            else if (desc.HasOwnProp("Get") || desc.HasOwnProp("Set"))
                kind := "Property (Getter/Setter)"
            else
                kind := "Property (Field)"

            out .= "  (" kind ") " name "  [" owner "]`n"
        }
        curr := ObjGetBase(curr)
    }

    return out
}


/*






#Requires AutoHotkey v2.0

class BaseItem {
    BaseProp := "Default"
    BaseMethod() => ""
}

class CustomItem extends BaseItem {
    InstanceVar := 42
    static StaticVar := "Shared"

    ; Dynamic Property (Getter/Setter)
    ComputedProp {
        get => this.InstanceVar * 2
        set => this.InstanceVar := value / 2
    }

    InstanceMethod() => ""
    static StaticMethod() => ""
}

; Inspect a class (or pass an instance like CustomItem())
MsgBox ListMembers(CustomItem)

ListMembers(target) {
    ; Determine if target is a Class or an Instance
    isClass := (target is Class)
    proto := isClass ? target.Prototype : target
    clsObj := isClass ? target : ObjGetBase(target)

    out := "=== " proto.__Class " ===`n`n"

    ; 1. Static Methods & Properties (on the Class object)
    if (clsObj is Class) {
        out .= "[Static Members]`n"
        for name in clsObj.OwnProps() {
            if (name = "Prototype")
                continue
            desc := clsObj.GetOwnPropDesc(name)
            type := desc.HasOwnProp("Call") ? "Method" : "Property"
            out .= "  (" type ") " name "`n"
        }
        out .= "`n"
    }

    ; 2. Instance Methods & Properties (walking the Prototype chain)
    out .= "[Instance Members]`n"
    seen := Map()
    curr := proto
    while (curr && curr != Object.Prototype && curr != Any.Prototype) {
        owner := curr.HasOwnProp("__Class") ? curr.__Class : "Instance"
        for name in curr.OwnProps() {
            if (name = "__Class" || seen.Has(name))
                continue
            seen[name] := true

            desc := curr.GetOwnPropDesc(name)
            if desc.HasOwnProp("Call")
                kind := "Method"
            else if (desc.HasOwnProp("Get") || desc.HasOwnProp("Set"))
                kind := "Property (Getter/Setter)"
            else
                kind := "Property (Field)"

            out .= "  (" kind ") " name "  [" owner "]`n"
        }
        curr := ObjGetBase(curr)
    }

    return out
}









#Requires AutoHotkey v2.0

class BaseItem {
    BaseProp := "Default"
    BaseMethod() => ""
}

class CustomItem extends BaseItem {
    InstanceVar := 42
    static StaticVar := "Shared"

    ; Dynamic Property (Getter/Setter)
    ComputedProp {
        get => this.InstanceVar * 2
        set => this.InstanceVar := value / 2
    }

    InstanceMethod() => ""
    static StaticMethod() => ""
}

; Inspect a class (or pass an instance like CustomItem())
MsgBox ListMembers(WindowProc())








ListMembers(target) {
    ; Determine if target is a Class or an Instance
    isClass := (target is Class)
    proto := isClass ? target.Prototype : target
    clsObj := isClass ? target : ObjGetBase(target)

    if (clsObj is Class) {
        for name in clsObj.OwnProps() {
            if (name = "Prototype")
                continue
            desc := clsObj.GetOwnPropDesc(name)
        }
    }

    ; 2. Instance Methods & Properties (walking the Prototype chain)
  ;  out .= "[Instance Members]`n"
    seen := Map()
    curr := proto
    while (curr && curr != Object.Prototype && curr != Any.Prototype) {
        owner := curr.HasOwnProp("__Class") ? curr.__Class : "Instance"
        for name in curr.OwnProps() {
            if (name = "__Class" || seen.Has(name))
                continue
            seen[name] := true

            desc := curr.GetOwnPropDesc(name)
            out .= "  (" kind ") " name "  [" owner "]`n"
        }
        curr := ObjGetBase(curr)
    }

    return out
}












