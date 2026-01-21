#Requires AutoHotkey v2.0
#SingleInstance Force
SendMode "Input"

global ENG_LO := "qwertyuiop[]\asdfghjkl;'zxcvbnm,./"
global TH_LO  := "ๆไำพะัีรนยบลฃฟหกดเ้่าสวงานผปแอิืทมใฝ"

global ENG_UP := "QWERTYUIOP{}|ASDFGHJKL:" . Chr(34) . "ZXCVBNM<>?"
global TH_UP  := "๐" . Chr(34) . "ฎฑธํ๊ณฯญฐ,ฅฤฆฏโฌ็๋ษศซ.()ฉฮฺ์?ฒฬฦ"

+Backspace::ConvertSelectionOrPrevWord()

ConvertSelectionOrPrevWord() {
    clipSaved := ClipboardAll()
    A_Clipboard := ""
    Send "^c"
    if !ClipWait(0.1) {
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
        ch := A_LoopField
        out .= MapChar(ch)
    }
    return out
}

MapChar(ch) {
    global ENG_LO, TH_LO, ENG_UP, TH_UP

    if i := InStr(ENG_LO, ch, true)
        return SubStr(TH_LO, i, 1)
    if i := InStr(ENG_UP, ch, true)
        return SubStr(TH_UP, i, 1)
    if i := InStr(TH_LO, ch, true)
        return SubStr(ENG_LO, i, 1)
    if i := InStr(TH_UP, ch, true)
        return SubStr(ENG_UP, i, 1)

    return ch
}
