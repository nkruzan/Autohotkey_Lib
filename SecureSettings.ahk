;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

#Include System.ahk
#Include IniFile.ahk
#Include DynamicObject.ahk

class SecureUserSettings extends DynamicObject {
	file => "UserSettings.ini"
	__Imports => [IniFile]
	Get(Key) => this.Decrypt(this.Read(this.SectionName(),"s" this.KeyName(Key)))
	Remove(Key) => this.Delete(this.SectionName(),"s" this.KeyName(Key))
	Set(Key,Value) => this.Write(this.SectionName(),"s" this.KeyName(Key),this.Encrypt(Value))
	Encrypt(str) => System.User.Encrypt(str)
	Decrypt(str) => System.User.Decrypt(str)
	Hash(str) => System.Hash.MD5.String(str)
	SectionName() => this.Hash(A_UserName)
	KeyName(Key) => this.Hash(Key)
}

/*
; Example Test Script

#Requires AutoHotkey v2.0
#Include SecureUserSettings.ahk

SettingsFile := "SettingsTest.ini"

class SettingsSecure extends SecureSettings {
	file => SettingsFile
}

sSettings := SettingsSecure()

sSettings.Set("setting1","foobar1")
sSettings.Set("setting2","foobar2")
sSettings.Set("setting3","String3")
sSettings.Set("Some Other Setting","Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value ")

MsgBox(sSettings.Get("Some Other Setting"))
*/