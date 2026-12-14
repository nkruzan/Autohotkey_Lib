;Author: Nicholas Kruzan [nickkruzan@gmail.com]12-5-26
#Requires AutoHotkey v2.0
/*
;example test script

; create the queue
Queue := MessageQueue.PRIORITY()
;submit messages to it
Queue.Submit({msg:"foo"}) ; default priority
Queue.Submit({msg:"foo3"},Priority := 3)
Queue.Submit({msg:"foo4"},Priority := 3)
Queue.Submit({msg:"foo5"},Priority := 4)
Queue.Submit({msg:"foo2"},Priority := 2)
;get next  message
Content := Queue.get()
;show the msg
Msgbox(Content.msg) ; foo3
;process the rest of the queue
; should see foo2 then foo
while(Queue.Available()){
	Content := Queue.get()
	;show the msg
	Msgbox(Content.msg)
}
*/

class MessageQueue extends Array {
	class Message {
		Header := MessageQueue.Message.Header()
		Content := ""
		__New(Content,Priority:=MessageQueue.Message.Priority.DEFAULT) => Void(this.Content := Content,this.Header.Priority := Priority)
		class Header {
			priority := 1
			uuid := ""
			__New(priority:=MessageQueue.Message.Priority.DEFAULT) => Void(this.priority := priority,this.uuid := System.GenerateUUID())
		}
		class Priority {
			static LOW := 0 
			static MED := 5 
			static HIGH := 9
			static ALERT := 999
			static DEFAULT := MessageQueue.Message.Priority.MED
		}
	}
	put(Content,Priority:=MessageQueue.Message.Priority.DEFAULT) => this.submit(Content,Priority)
	submit(Content,Priority:=MessageQueue.Message.Priority.DEFAULT) => this.Push(MessageQueue.Message(Content,Priority))
	get(EntireMessage:=False) => this.next(EntireMessage)
	available() => this.Length
	next(EntireMessage:=False) => (EntireMessage ? this.first() : this.content(this.first()))
	first() => this.Length ? this.RemoveAt(1) : ""
	last() => this.Length ? this.Pop() : ""
	content(msg) => msg.Content
	class FIFO extends MessageQueue {
		next(EntireMessage:=False) => (EntireMessage ? this.first() : this.content(this.first()))
	}
	class LIFO extends MessageQueue {
		next(EntireMessage:=False) => (EntireMessage ? this.last() : this.content(this.last()))
	}
	class PRIORITY extends MessageQueue {
		next(EntireMessage:=False){
			hk := hp := 0
			for k,v in this {
				p := v.Header.priority
				if( p >= hp ){
					if(p = hp)
						hk := (hk ? hk : k), hp := p
					else if(p > hp)
						hk := k, hp := p
				}
			}
			return hk ? (EntireMessage ? this.RemoveAt(hk) : this.content(this.RemoveAt(hk))) : ""
			
		}
	}
}