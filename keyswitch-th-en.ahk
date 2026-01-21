#Requires AutoHotkey v2.0
#SingleInstance Force
SendMode "Input"

global TH2EN := Map()
global EN2TH := Map()

InitMaps()
+Backspace::ConvertSelectionOrPrevWord()

ConvertSelectionOrPrevWord() {
    clipSaved := ClipboardAll()
    A_Clipboard := ""
    Send "^c"
    if !ClipWait(0.12) {
        A_Clipboard := ""
        Send "^+{Left}"
        Sleep 10
        Send "^c"
        if !ClipWait(0.12) {
            A_Clipboard := clipSaved
            return
        }
    }
    SendText ConvertLayout(A_Clipboard)
    A_Clipboard := clipSaved
}

ConvertLayout(s) {
    out := ""
    Loop Parse s
        out .= MapChar(A_LoopField)
    return out
}

MapChar(ch) {
    if TH2EN.Has(ch)
        return TH2EN[ch]
    if EN2TH.Has(ch)
        return EN2TH[ch]
    return ch
}

AddPair(th, en) {
    TH2EN[th] := en
    EN2TH[en] := th
}

InitMaps() {
    AddPair("จ","0")
    AddPair("้","h")
    AddPair("า","k")
    AddPair("ส","l")
    AddPair("ว",";")
    AddPair("ั","y")
    AddPair("ด","f")
    AddPair("ี","u")
}
