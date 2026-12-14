;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

class IniFile extends Object {
	static UNDEFINED => "__undefined__"
	file := ""
	Delete(Section,Key:=unset){
		return (IsSet(Key) ? IniDelete(this.file,Section,Key) : IniDelete(this.file,Section))
	}
	Read(Section:=unset,Key:=unset,Default:=unset){
		If(!IsSet(Section))
			return IniRead(this.file)
		If(!IsSet(Key))
			return IniRead(this.file,Section)
		If(!IsSet(Default))
			Default := IniFile.UNDEFINED
		return IniRead(this.file,Section,Key,Default)
	}
	Write(Value,Section,Key:=unset){
		If(!IsSet(Key))
			return IniWrite(Value,this.file,Section)
		return IniWrite(Value,this.file,Section,Key)
	}
}