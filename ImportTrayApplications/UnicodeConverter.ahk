#Requires AutoHotkey v2.0
#SingleInstance Force

TraySetIcon(A_WinDir "\System32\imageres.dll", 16)

!PrintScreen:: {
    result := InputBox(
        "Enter Unicode decimal value:",
        "Unicode to character",
        "w300 h120"
    )

    if (result.Result = "OK" && IsInteger(result.Value)) {
        code := Integer(result.Value)

        if (code >= 0 && code <= 0x10FFFF)
            SendText Chr(code)
    }
}