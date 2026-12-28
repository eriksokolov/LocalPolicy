#Requires AutoHotkey v2.0


; open settings

Run "ms-settings:taskbar"
Sleep 3000

; Disable Search

Send "{Tab}"
Send "{Space}"
Loop(5){
  Send "{Up}"
}
Send "{Enter}"
Sleep 500


; select desktop

Send "{Tab}"
Send "{Space}"
Sleep 500


; disable widgets

Send "{Tab}"
Send "{Space}"
Sleep 500
