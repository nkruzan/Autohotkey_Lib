;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

class Callback extends Object {
	Address := 0
	Function := 0
	Options := ""
	ParamCount := ""
	__New(Function,Options:=unset,ParamCount:=unset){
		this.Function := Function
		this.Options := Options
		this.ParamCount := ParamCount
		this.Address := this.Create()
	}
	Create(){
		return CallbackCreate(this.Function,this.Options,this.ParamCount)
	}
	Free(){
		CallbackFree(this.Address)
	}
}