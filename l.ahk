; wip

EnableAutoHide() {
    k := "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StuckRects3"
    s := RegRead(k, "Settings", "REG_BINARY")
    b := Buffer(StrPut(s, "CP0"))  ; allocate buffer of correct size
    StrPut(s, b, "CP0")            ; copy binary string into buffer
    NumPut("UChar", 0x03, b, 8)
    RegWrite(b, "REG_BINARY", k, "Settings")
    ProcessClose("explorer.exe")
}

DisableAutoHide() {
    k := "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StuckRects3"
    s := RegRead(k, "Settings", "REG_BINARY")
    b := Buffer(StrPut(s, "CP0"))
    StrPut(s, b, "CP0")
    NumPut("UChar", 0x02, b, 8)
    RegWrite(b, "REG_BINARY", k, "Settings")
    ProcessClose("explorer.exe")
}


EnableAutoHide()   ; turn on auto-hide
Sleep 5000
DisableAutoHide()  ; turn it off
