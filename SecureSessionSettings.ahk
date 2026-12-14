;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

#Include SecureUserSettings.ahk

class SecureSessionSettings extends SecureUserSettings {
	file => "SettingsTest.ini"
	__New() => Void(super.__New(),OnExit(ObjBindMethod(this,"CleanupSessionSettings")))
	Get(Key) => this.Decrypt(this.Read(this.SectionName(),"*" this.KeyName(Key)))
	Remove(Key:=unset) => (IsSet(Key) ? this.Delete(this.SectionName(),"*" this.KeyName(Key)) : this.Delete(this.SectionName()))
	Set(Key,Value) => this.Write(this.Encrypt(Value),this.SectionName(),"*" this.KeyName(Key))
	CleanupSessionSettings(*) => Void(content := FileRead(this.file),newContent := RegExReplace(content, "m)^[ \t]*\*.*\R?", ""),FileOpen(this.file, "w").Write(newContent))
}