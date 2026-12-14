#Requires AutoHotkey v2.0
#SingleInstance Force

#Include ../Dictionary.ahk
#Include ../Script.ahk
F7::Script.Exit()

app := "notepad.exe"
Run(app)
WinWaitActive("ahk_exe " app)
app_hwnd := WinActive("ahk_exe " app)

class Util {
    static p1(p*) => p[1]
    static eat(p*) => ""
}

class Test {
    static Foo => Util.p1("Foo","Bar","Baz")
    static Bar => Util.p1("Bar","Baz","Foo")
    static Baz => Util.p1("Baz","Foo","Bar")
    static Boo() => Util.eat("Baz","Foo","Bar")
}

MsgBox( (Test.Foo "`n`n" Test.Bar "`n`n" Test.Baz "`n`n" Test.Boo()) )

;MsgBox( (Void("Foo") "`n`n" Void.r("test","test2","test3")) )

WinClose(app_hwnd)

class WindowStealer {   
    hwnd := 0
    target := Dictionary()

    __New(hwnd) {
        this.hwnd := hwnd
    }

}
