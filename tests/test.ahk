#Requires AutoHotkey v2
#Include %A_ScriptDir%\..\src\keyswitch-th-en.ahk

DllCall("AttachConsole", "int", -1)

total := 0
pass := 0

; ล้างไฟล์ Log เก่า
if FileExist("result.log")
    FileDelete("result.log")

; --- เริ่มการทดสอบ ---
RunTest(ConvertLayout("abc"), "ฟิแ", "Basic EN to TH")
RunTest(ConvertLayout("test"), "ะำหะ", "Word EN to TH")
RunTest(ConvertLayout("ABC"), "ฤฺฉ", "Uppercase EN to TH")
RunTest(ConvertLayout("white space"), "ไ้ระำ หยฟแำ", "White space test")
; RunTest(ConvertLayout("abc"), "WRONG", "Intentional Fail Test") ; อันนี้จะทำให้ Exit 1

; --- สรุปผล ---
summary := "`nTotal test: " total "`nPass test: " pass "`nFail test: " (total - pass) "`n"
FileAppend(summary, "result.log")
FileAppend(summary, "*") ; ส่งออกหน้าจอ CMD (stdout)

if (total != pass) {
    FileAppend("CI/CD STATUS: FAILED`n", "*")
    ExitApp 1
}

FileAppend("CI/CD STATUS: SUCCESS`n", "*")
ExitApp 0

RunTest(actual, expected, testName) {
    global total, pass
    total++
    
    if (actual = expected) {
        pass++
        FileAppend("[PASS] " testName "`n", "*")
    } else {
        msg := "[FAIL] " testName " | Expected: " expected " | Actual: " actual "`n"
        FileAppend(msg, "result.log")
        FileAppend(msg, "*")
    }
}