;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

#Include Position.ahk
class WindowPosition extends Position {
	h := 0
	w := 0
	__New(x:=0,y:=0,h:=0,w:=0){
			super.__New(x,y)
			this.h := h
			this.w := w
	}
}