#Requires AutoHotkey v2.0

MoveMouseRelative(x, y) {
    DllCall("mouse_event", "UInt", 1, "Int", x, "Int", y, "UInt", 0, "UInt", 0)
}

REDO()
{
    PLACEHOLDER := InputBox("Please enter a number and press Enter:", "NewRpmWizard")
    PLACEHOLDER := PLACEHOLDER.Value

    if RegExMatch(PLACEHOLDER, "^\d{1,5}$")
        {
            return PLACEHOLDER/10
        }
}

^NumpadAdd::
{
    MsgBox("Script has been reloaded", "Reload Master","T1")
    Reload
}

;Variables
Config := A_ScriptDir . "\config.ini"

; Config INI
CURRENTROBLOXSENS := IniRead(Config, "General", "RobloxSensitivty", 1)
global WishDegree := IniRead(Config, "General", "WishDegree", 180)

CURRENTROBLOXSENS += 0
WishDegree := 0

RPM := 600
global macro := false

; Hot keys
WallClipKey := "XButton2"


ROBLOXOFFSETAT1 := 2
RPMFIX := RPM*.9

global Offset := ROBLOXOFFSETAT1/CURRENTROBLOXSENS
global ClickMS := 60000/RPMFIX
global RECOILWAIT := ClickMS*.91
global RECOILADJUST := ClickMS*.1
global RECOILREDUCX := 8
global RECOILREDUCY := 57

~*$LButton::
{

    if macro = false{
        return
    } 

    while GetKeyState("RButton", "P") ; Aim Check
    {
        while GetKeyState("LButton", "P") ; Holding full auto check
        {

        Click()
        Sleep(RECOILWAIT)
        MoveMouseRelative(-RECOILREDUCX, RECOILREDUCY)
        Sleep(RECOILADJUST)
        }
    }
}

Hotkey("~*$" . WallClipKey, CrossWall)

CrossWall(n){
    MoveMouseRelative(Offset*WishDegree, 0)
}



; 18948 = 360 1600 DPI 0.038 ROBLOX (25 CM / 360)
; 52.63 = 1 Degree


#Requires AutoHotkey v2.0
#SingleInstance Force

ProgramPath := "C:\Users\ChugChugCharles\AppData\Local\Fishstrap\Versions\version-df7528517c6849f7\RobloxPlayerBeta.exe"
lagGActive := false

~$XButton2::{
    global lagGActive
    if lagGActive {
        SetTimer LagOff3, 0
        LagOff3()
    } else {
        LagToggle3()
    }
}

global SFX := A_ScriptDir . "\SFX"

LagToggle3() {
    global ProgramPath, lagGActive, SFX
    Run('cmd.exe /c netsh advfirewall firewall add rule name="BlockRobloxOutbound" dir=out action=block program="' . ProgramPath . '" enable=yes', , "Hide")
    Run('cmd.exe /c netsh advfirewall firewall add rule name="BlockRobloxInbound" dir=in action=block program="' . ProgramPath . '" enable=yes', , "Hide")
    lagGActive := true
    SetTimer LagOff3, -11000
    if FileExist(SFX . "\ZA WARDUO.mp3")
        SoundPlay(SFX . "\ZA WARDUO.mp3")
    else
        MsgBox("File not found: " . SFX . "\ZA WARDUO.mp3")
}

LagOff3() {
    global lagGActive, SFX
    Run('cmd.exe /c netsh advfirewall firewall delete rule name="BlockRobloxOutbound"', , "Hide")
    Run('cmd.exe /c netsh advfirewall firewall delete rule name="BlockRobloxInbound"', , "Hide")
    lagGActive := false
    if FileExist(SFX . "\Time resumes.mp3")
        SoundPlay(SFX . "\Time resumes.mp3")
    else
        MsgBox("File not found: " . SFX . "\Time resumes.mp3")
}