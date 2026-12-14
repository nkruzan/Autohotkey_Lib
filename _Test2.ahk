;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0
#include Window.ahk

class Functions extends Object {

}

class TestClass1 {
	Method1() => ""
	Method2() => MsgBox(A_ThisFunc "`nfoo" this.Foo)
}

class TestClass2 {
	Method3() => MsgBox(A_ThisFunc "`nfoo" this.Foo)
	Method4() => ""
}
class TestClass3 {
	Method5() => ""
	Method6() => MsgBox(A_ThisFunc "`nfoo" this.Foo)
}
class TestClass4 {
	Method7() => ""
	Method8() => MsgBox(A_ThisFunc "`nfoo" this.Foo)
}
class TestClass5 {
	Method9() => ""
	Method10() => MsgBox(A_ThisFunc "`nfoo" this.Foo)
}

class ComboBox extends DynamicObject_v2 {
	__Imports => ["TestClass1.Method2","TestClass2.Method3",TestClass3,"TestClass4"]
}

class TestDynamicObject extends DynamicObject_v2 {
	Foo := "BAR"
	__Imports => ["TestClass1.Method2","TestClass2.Method3",TestClass3,"TestClass4"]
	__New(){
		super.__New()
		this.__Import(TestClass5)
		this.__Import(Window)
	}
}

class DynamicObject_v2 extends Object {
	__Imports => Array()
	__New_NO_WORKS(){
		For z in this.__Imports
			this.__Import(z)
	}
	__Import_NO_WORKS(ClassInstances*){
		Import(Target,Item){
			ImportMethod(Target,ClassName,MethodName){
				DefProp := {}.DefineProp
				name := ClassName
				ClassName := %ClassName%()
				if ClassName.base.HasOwnProp(MethodName){
					MsgBox("Importing: " name "." MethodName)
					Desc := ClassName.base.GetOwnPropDesc(MethodName)
					DefProp( Target.base, MethodName, Desc )
				}
			}
			if(Item is Class){
				Target.__Import(Item)
				return
			}
			If(Item is String) && InStr(Item, "."){
				c := StrSplit(Item,".")
				ImportMethod(Target,c[1],c[2])
			}else{
				try {
					Item := %Item%
					Target.__Import(Item)
				}
			}
		}
		ProcessImports(Target,&Collection){
			For ClassName in Collection
				Import(Target,ClassName)
		}
		imp := ClassInstances
		ProcessImports(this,&imp)
	}

__New(){
		Import(Target,Item){
			ImportMethod(Target,ClassName,MethodName){
				DefProp := {}.DefineProp
				name := ClassName
				ClassName := %ClassName%()
				if ClassName.base.HasOwnProp(MethodName){
					;MsgBox("Importing: " name "." MethodName)
					Desc := ClassName.base.GetOwnPropDesc(MethodName)
					DefProp( Target.base, MethodName, Desc )
				}
			}
			if(Item is Class){
				Target.__Import(Item)
				return
			}
			If(Item is String) && InStr(Item, "."){
				c := StrSplit(Item,".")
				ImportMethod(Target,c[1],c[2])
			}else{
				try {
					Item := %Item%
					Target.__Import(Item)
				}
			}
		}
		ProcessImports(Target,&Collection){
			For ClassName in Collection
				Import(Target,ClassName)
		}
		imp := this.__Imports
		ProcessImports(this,&imp)
	}

	__Import(ClassInstances*){
		DefProp := {}.DefineProp
		errors := Array()
		For c in ClassInstances {
			target := c
			isClass := (target is Class)
			proto := isClass ? target.Prototype : target
			clsObj := isClass ? target : ObjGetBase(target)
			if (clsObj is Class) {
				for name in clsObj.OwnProps() {
					if (name = "Prototype")
						continue
					desc := clsObj.GetOwnPropDesc(name)
					DefProp( this.base, Name, Desc )
				}
			}
			seen := Map()
			curr := proto
			while (curr && curr != Object.Prototype && curr != Any.Prototype) {
				owner := curr.HasOwnProp("__Class") ? curr.__Class : "Instance"
				for name in curr.OwnProps() {
					if (name = "__Class" || seen.Has(name))
						continue
					seen[name] := true

					desc := curr.GetOwnPropDesc(name)
					DefProp( this.base, Name, Desc )
				}
				curr := ObjGetBase(curr)
			}
		}
	}

}


MyObject := TestDynamicObject()

MsgBox(ListMembers(MyObject))

MyObject.Method2()
MyObject.Method3()
MyObject.Method6()
MyObject.Method8()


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


