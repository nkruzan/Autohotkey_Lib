;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0

class StorageMedia extends Object {
	DriveLetter := ""
	__New(DriveLetter){
		this.DriveLetter := DriveLetter
	}
	Eject(){
		try DriveEject(this.DriveLetter)
	}
	Retract(){
		try DriveRetract(this.DriveLetter)
	}
	Lock(){
		try DriveLock(this.DriveLetter)
	}
	Unlock(){
		try DriveUnlock(this.DriveLetter)
	}
	Capacity{
		get{
			try DriveGetCapacity(this.DriveLetter)
		}
	}
	FileSystem{
		get{
			try DriveGetFileSystem(this.DriveLetter)
		}
	}
	Label{
		get{
			try DriveGetLabel(this.DriveLetter)
		}
		set{
			try DriveSetLabel(this.DriveLetter,value)
		}
	}
	Serial{
		get{
			try DriveGetSerial(this.DriveLetter)
		}
	}
	FreeSpace{
		get{
			try DriveGetSpaceFree(this.DriveLetter)
		}
	}
	Status{
		get{
			try DriveGetStatus(this.DriveLetter)
		}
	}
	StatusCD{
		get{
			try DriveGetStatusCD(this.DriveLetter)
		}
	}
	Type{
		get{
			try DriveGetType(this.DriveLetter)
		}
	}
}