;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0


class Clipboard extends Object {
	All(Data?,Size?) => ClipboardAll(Data,Size)
	Wait(Timeout?,WaitFor?) => ClipWait(Timeout,WaitFor)
	Read() => A_Clipboard
}