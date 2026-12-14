;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

#Include DynamicObject.ahk

class Dictionary extends Map {
	static __NoResult := ""
	
	Size => this.Count
	
	__Set(Key,Value) => this[Key] := Value
	__Get(Key) => this.has(key) ? this[key] : Dictionary.__NoResult

	Set(Key,Value) => this[key] := Value
	Add(Key,Value) => this[key] := Value
	
	Get(Key) => this.has(key) ? this[key] : Dictionary.__NoResult
	haskey(key) => this.Has(key)
	hasval(value,opt:=False) => this.contains(value,opt)
	
	contains(value,opt:=False){
		for k,v in this
			if (v == value)
				return (opt ? k : True)
		return (opt ? Dictionary.__NoResult : False)
	}
}
