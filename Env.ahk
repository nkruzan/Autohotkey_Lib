;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

class Env extends Object {
	__Get(Key) => EnvGet(Key)
	__Set(Key,Value) => EnvSet(Key,Value)
}