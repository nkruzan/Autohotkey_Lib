;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

class Position extends Object {
	x := 0
	y := 0
	__New(x:=0,y:=0){
		this.x := x
		this.y := y
	}
}