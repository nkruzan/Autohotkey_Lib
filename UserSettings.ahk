;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

#Include System.ahk
#Include IniFile.ahk
#Include DynamicObject.ahk

class UserSettings extends DynamicObject {
	file => "UserSettings.ini"
	__Imports => [IniFile]
	Get(Key) => this.Read(this.SectionName(),this.KeyName(Key))
	Remove(Key) => this.Delete(this.SectionName(),this.KeyName(Key))
	Set(Key,Value) => this.Write(Value,this.SectionName(),this.KeyName(Key))
	Hash(str) => System.Hash.MD5.String(str)
	SectionName() => this.Hash(A_UserName)
	KeyName(Key) => this.Hash(Key)
}
