;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0


class DynamicObject extends Object {
	__Imports => Array()
	__New(){
		this.__InitImports()
	}
	__InitImports(){
		ImportMethods(Target,Source){
			ImportMethod(Target,ClassName,MethodName){
				AddMethod := {}.DefineProp, ClassName := %ClassName%()
				if ClassName.base.HasOwnProp(MethodName)
					MethodDescriptor := ClassName.base.GetOwnPropDesc(MethodName),AddMethod(Target.base,MethodName,MethodDescriptor)
			}
			if(Source is Class){
				Target.__Import(Source)
				return
			}
			If(Source is String) && InStr(Source, "."){
				src := StrSplit(Source,".")
				ImportMethod(Target,src[1],src[2])
			}else{
				try {
					Source := %Source%
					Target.__Import(Source)
				}
			}
		}
		For Source in this.__Imports
			ImportMethods(this,Source)
	}
	__Import(ClassInstance){
		AddMethod := {}.DefineProp
		;errors := Array()
;		For c in ClassInstances {
			Source := ClassInstance
			SourceIsClass := (Source is Class)
			ClassProto := SourceIsClass ? Source.Prototype : Source
			ClassObject := SourceIsClass ? Source : ObjGetBase(Source)
			if (ClassObject is Class) {
				for MethodName in ClassObject.OwnProps() {
					if (MethodName = "Prototype")
						continue
					MethodDescriptor := ClassObject.GetOwnPropDesc(MethodName)
					AddMethod(this.base, MethodName, MethodDescriptor)
				}
			}
			ProcessedClasses := Map()
			while (ClassProto && ClassProto != Object.Prototype && ClassProto != Any.Prototype) {
				for MethodName in ClassProto.OwnProps() {
					if (MethodName = "__Class" || ProcessedClasses.Has(MethodName))
						continue
					ProcessedClasses[MethodName] := true
					MethodDescriptor := ClassProto.GetOwnPropDesc(MethodName)
					AddMethod( this.base, MethodName, MethodDescriptor )
				}
				ClassProto := ObjGetBase(ClassProto)
			}
		;}
	}
	
	__AddMethod(Name,Function){
		DefProp := {}.DefineProp
		if(!this.base.HasOwnProp(Name))
			DefProp( this.base, Name, {call:Function})
	}

}