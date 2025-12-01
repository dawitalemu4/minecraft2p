Persistent()
OnExit(Cleanup)

; Create desktop shortcut from profile on curseforge, then copy url from shortcut's properties
; Can be any way of launching minecraft
Run("curseforge://launch-game?instanceId=bb36a89c-d695-43c2-8850-43e55660aaaa&gameId=432")
WinWaitActive("Minecraft* Forge") ; Must match the prefix of your final window title 
Sleep(25000) ; Depends on speed of your pc (mine is a slow and old gaming laptop)
WinSetTitle("Minecraft - Player1") ; Change the window title, important for WinMove later

; Second player, can repeat for more players, just have to adjust WinMove below
Run("curseforge://launch-game?instanceId=acd41d93-1360-43e8-9fdd-7e81e5d7f4ce&gameId=432")
WinWaitActive("Minecraft* Forge")
Sleep(25000)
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
Sleep(5000)

; Position Two Windows on 4K screen (3840 x 2160)
; left, right, horizontal size, vertical size
WinWait("Minecraft - Player1")
WinMove(0, 0, 1920, 2160)
WinWait("Minecraft - Player2")
WinMove(1920, 0, 1920, 2160)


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
