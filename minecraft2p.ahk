Persistent()
OnExit(Cleanup)

; Create desktop shortcut from profile on curseforge, then copy url from shortcut's properties
; Can be any way of launching minecraft
Run("curseforge://launch-game?instanceId=312f70eb-3e4d-4eaa-b8b9-a62de13bd74e&gameId=432")
WinWaitActive("Minecraft NeoForge* 1.21.11") ; Must match the prefix of your final window title 
Sleep(15000) ; Depends on speed of your pc (mine is a slow and old gaming laptop)
WinSetTitle("Minecraft - Player1") ; Change the window title, important for WinMove later
Send "#+{Left}"
Send "#+{Right}"

; Second player, can repeat for more players, just have to adjust WinMove below
Run("curseforge://launch-game?instanceId=8b961df9-4592-4156-95fd-21563d0b36af&gameId=432")
WinWaitActive("Minecraft NeoForge* 1.21.11")
Sleep(20000)
WinSetTitle("Minecraft - Player2")

; Get hwnd of both minecraft instances
mc1 := WaitForWindow("Minecraft - Player1")
mc2 := WaitForWindow("Minecraft - Player2")

; Minimize CurseForge or your minecraft launcher of choice 
cf := WaitForWindow("CurseForge")
WinWait("CurseForge")
WinMinimize()

RemoveBorders(mc1)
RemoveBorders(mc2)
Sleep(1000)
WinHide("ahk_class Shell_TrayWnd")

; Position Two Windows on 4K screen (3840 x 2160)
; left, right, horizontal size, vertical size
WinWait("Minecraft - Player1")
WinMove(0, 0, 1280, 1440)
WinWait("Minecraft - Player2")
WinMove(1280, 0, 1280, 1440)


WaitForWindow(title, excludeID := "") {
    start := A_TickCount
    while (A_TickCount - start < 5000) { ; 5 second fail-safe max
        ids := WinGetList(title)
        for id in ids {
            if (id != excludeID) {
                return id
            }
        }
        Sleep(200)
    }

    MsgBox("Could not find window: " title)
    ExitApp
}

RemoveBorders(hwnd) {
    WinSetStyle("-0xC40000", hwnd) ; WS_CAPTION + WS_THICKFRAME + WS_BORDER
}

Cleanup(*) {
    global mc1, mc2, cf

    if mc1
        WinClose(mc1)
    if mc2
        WinClose(mc2)
    if cf
        WinClose(cf)

    ExitApp
}
