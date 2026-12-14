;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0
#Include Dictionary.ahk
#Include System.ahk

class Script extends Object {
	static Edit() => Edit()
	static Reload() => Reload()
	static Suspend() => Suspend()
	static Pause() => Pause()
	static KeyHistory() => KeyHistory()
	static ListHotkeys() => ListHotkeys()
	static ListLines() => ListLines()
	static ListVars() => ListVars()
	static Exit() => ExitApp()
	static Globals := Dictionary()
	static ID := System.Hash.MD5.String(A_ScriptName)
	static UUID := System.GenerateUUID()
	static UNDEF := '__undefined__'
	static Sleep(ms) => Sleep(ms)
}