;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0


class List extends Array{
	__New(params*){
		super.__New()
		for p in params
			this.push(p)
	}

	contains(value,opt:=False){
		for k,v in this
			if (v == value)
				return (opt ? k : True)
		return (opt ? -1 : False)
	}
}
