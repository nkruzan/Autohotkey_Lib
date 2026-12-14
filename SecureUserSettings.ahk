;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

#Include System.ahk
#Include UserSettings.ahk

class SecureUserSettings extends UserSettings {
	file => "UserSettings.ini"
	Get(Key) => this.Decrypt(this.Read(this.SectionName(),"$" this.KeyName(Key)))
	Remove(Key:=unset) => (IsSet(Key) ? this.Delete(this.SectionName(),"$" this.KeyName(Key)) : this.Delete(this.SectionName()))
	Set(Key,Value) => this.Write(this.Encrypt(Value),this.SectionName(),"$" this.KeyName(Key))
	Encrypt(str) => System.User.Encrypt(str)
	Decrypt(str) => System.User.Decrypt(str)
}

/*
; Example Test Script

;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

#Include SecureUserSettings.ahk
#Include Script.ahk
F7::Script.Exit()
SettingsFile := "SettingsTest.ini"

class SecureSettings extends SecureUserSettings {
	file => SettingsFile
}

Settings := SecureSettings()

Settings.Set("setting1","foobar1")
Settings.Set("setting2","foobar2")
Settings.Set("setting3","String3")
Settings.Set("Some Other Setting","Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value Some Other Value ")

MsgBox(Settings.Get("Some Other Setting"))

Settings.Remove("Some Other Setting")
Settings.Remove("setting1")
Settings.Remove("setting2")
Settings.Remove("setting3")

Script.ListLines()
*/