#Requires AutoHotkey v2.0
#SingleInstance Force

global ClipSlot := Map()
Loop 11
    ClipSlot[A_Index - 1] := ""

CopyToSlot(n) {
    global ClipSlot
    saved := A_Clipboard          ; save current clipboard TEXT
    A_Clipboard := ""
    Send "^c"

    if !ClipWait(0.7) {
        A_Clipboard := saved
        return
    }

    ClipSlot[n] := A_Clipboard
    A_Clipboard := saved
    ToolTip "Copied to Slot " n
    SetTimer () => ToolTip(), -600
}

PasteFromSlot(n) {
    global ClipSlot
    if !ClipSlot.Has(n) || (ClipSlot[n] = "")
        return

    saved := A_Clipboard
    A_Clipboard := ClipSlot[n]
    Sleep 30
    Send "^v"
    Sleep 30
    A_Clipboard := saved
    ToolTip "Pasted from Slot " n
    SetTimer () => ToolTip(), -600
}

#HotIf !GetKeyState("NumLock", "T")

^NumpadIns::CopyToSlot(0)
!NumpadIns::PasteFromSlot(0)

^NumpadEnd::CopyToSlot(1)
!NumpadEnd::PasteFromSlot(1)

^NumpadDown::CopyToSlot(2)
!NumpadDown::PasteFromSlot(2)

^NumpadPgDn::CopyToSlot(3)
!NumpadPgDn::PasteFromSlot(3)

^NumpadLeft::CopyToSlot(4)
!NumpadLeft::PasteFromSlot(4)

^NumpadClear::CopyToSlot(5)
!NumpadClear::PasteFromSlot(5)

^NumpadRight::CopyToSlot(6)
!NumpadRight::PasteFromSlot(6)

^NumpadHome::CopyToSlot(7)
!NumpadHome::PasteFromSlot(7)

^NumpadUp::CopyToSlot(8)
!NumpadUp::PasteFromSlot(8)

^NumpadPgUp::CopyToSlot(9)
!NumpadPgUp::PasteFromSlot(9)

; Slot 10 on numpad "."
^NumpadDel::CopyToSlot(10)
!NumpadDel::PasteFromSlot(10)

#HotIf
