;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0
#Include ../System.ahk
#Include ../Script.ahk
#Include ../Void.ahk

#Include ../SecureUserSettings.ahk
#Include ../SecureSessionSettings.ahk

Script.Globals["SettingsFile"] := "SettingsTest.ini"

class UserConfig extends SecureUserSettings {
	file => Script.Globals["SettingsFile"]
}

class SessionConfig extends SecureSessionSettings {
	file => Script.Globals["SettingsFile"]
}

Config := UserConfig()
;these were previously set, so can be read
Config.Set("1","One")
Config.Set("2","Two")
Config.Set("3","Three")
Config.Set("4","Four")
Config.Set("5","Five")

; these dissapear when script close
Session := SessionConfig()
Session.Set("1",System.GenerateUUID())
Session.Set("SettingsFile",Script.Globals["SettingsFile"])
Session.Set("3","Three")
Session.Set("4","Four")
Session.Set("5","Five")
Session.Set(5,"Six") ; note this overwrites the previous value of 5, which was "Five"

MsgBox(
	"SM_...:`t" System.Get("SM_CXICONSPACING") "`n`n"
	"file:`t" Script.Globals["SettingsFile"] "`n`n"
	"cfg4:`t" Config.Get("4") "`n`n"
	"sess2:`t" Session.Get("SettingsFile") "`n`n"
	"sess5:`t" Session.Get("5") "`n`n"
	"uuid1:`t" System.GenerateUUID() "`n`n"
	)

Script.Exit()
