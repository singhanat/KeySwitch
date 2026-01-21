#Requires AutoHotkey v2.0
#SingleInstance Force
SendMode "Input"
SetTitleMatchMode 2

; =====================================
; KeySwitch TH-EN
; Full Thai Kedmanee Keyboard Mapping
; =====================================

global TH2EN := Map()
global EN2TH := Map()

InitMaps()

+Backspace::ConvertSelectionOrPrevWord()

; ---------- Core Logic ----------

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

    txt := A_Clipboard
    out := ConvertLayout(txt)

    SendText out
    A_Clipboard := clipSaved
}

ConvertLayout(s) {
    out := ""
    Loop Parse s {
        out .= MapChar(A_LoopField)
    }
    return out
}

MapChar(ch) {
    global TH2EN, EN2TH
    if TH2EN.Has(ch)
        return TH2EN[ch]
    if EN2TH.Has(ch)
        return EN2TH[ch]
    return ch
}

AddPair(th, en) {
    global TH2EN, EN2TH
    TH2EN[th] := en
    EN2TH[en] := th
}

; ---------- Keyboard Mapping ----------

InitMaps() {
    ; number row
    AddPair("ๅ","1")
    AddPair("+","!")
    AddPair("๑","@")
    AddPair("/","2")
    AddPair("-","3")
    AddPair("๒","#")
    AddPair("ภ","4")
    AddPair("๓","$")
    AddPair("ถ","5")
    AddPair("๔","%")
    AddPair("ุ","6")
    AddPair("ู","^")
    AddPair("ึ","7")
    AddPair("฿","&")
    AddPair("ค","8")
    AddPair("๕","*")
    AddPair("ต","9")
    AddPair("๖","(")
    AddPair("จ","0")
    AddPair("๗",")")
    AddPair("ข","-")
    AddPair("๘","_")
    AddPair("ช","=")
    AddPair("๙","+")

    ; qwerty row
    AddPair("ๆ","q")
    AddPair("๐","Q")
    AddPair("ไ","w")
    AddPair(Chr(34),"W")   ; "
    AddPair("ำ","e")
    AddPair("ฎ","E")
    AddPair("พ","r")
    AddPair("ฑ","R")
    AddPair("ะ","t")
    AddPair("ธ","T")
    AddPair("ั","y")
    AddPair("ํ","Y")
    AddPair("ี","u")
    AddPair("๊","U")
    AddPair("ร","i")
    AddPair("ณ","I")
    AddPair("น","o")
    AddPair("ฯ","O")
    AddPair("ย","p")
    AddPair("ญ","P")
    AddPair("บ","[")
    AddPair("ฐ","{")
    AddPair("ล","]")
    AddPair("ฃ","\\")
    AddPair("ฅ","|")

    ; asdf row
    AddPair("ฟ","a")
    AddPair("ฤ","A")
    AddPair("ห","s")
    AddPair("ฆ","S")
    AddPair("ก","d")
    AddPair("ฏ","D")
    AddPair("ด","f")
    AddPair("โ","F")
    AddPair("เ","g")
    AddPair("ฌ","G")
    AddPair("้","h")
    AddPair("็","H")
    AddPair("่","j")
    AddPair("๋","J")
    AddPair("า","k")
    AddPair("ษ","K")
    AddPair("ส","l")
    AddPair("ศ","L")
    AddPair("ว",";")
    AddPair("ซ",":")
    AddPair("ง","'")
    AddPair(".", Chr(34))  ; "

    ; zxcv row
    AddPair("ผ","z")
    AddPair("(","Z")
    AddPair("ป","x")
    AddPair(")","X")
    AddPair("แ","c")
    AddPair("ฉ","C")
    AddPair("อ","v")
    AddPair("ฮ","V")
    AddPair("ิ","b")
    AddPair("ฺ","B")
    AddPair("ท","n")
    AddPair("์","N")
    AddPair("ม",",")
    AddPair("ฒ","<")
    AddPair("ใ",".")
    AddPair("ฬ",">")
    AddPair("ฝ","/")
    AddPair("ฦ","?")
}
