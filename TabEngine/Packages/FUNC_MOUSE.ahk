#Requires AutoHotkey v2.0

;Dlls required
#DllLoad Mouse_Move

;Config
RobloxCurrentSensitivity := 1 ; This is RCS
;Static
RobloxOffset := 2

FUNC_MOUSE_init(RCS){
    global RobloxCurrentSensitivity

    RobloxCurrentSensitivity := RCS
}

Mouse_Move(x, y) {
    DllCall("mouse_event", "UInt", 1, "Int", x, "Int", y, "UInt", 0, "UInt", 0)
}

