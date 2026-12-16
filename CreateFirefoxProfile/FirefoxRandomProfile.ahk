#Requires AutoHotkey v2.0


Send "#r"
Sleep 500
SendText "firefox.exe -p"
Send "{Enter}"
Sleep 2000


Send "+{Tab 3}"
Sleep 1000
Send "{Enter}"
Sleep 1000
Send "{Enter}"
value := Random(0, 32767)
Send value
Sleep 1000
Loop(3){
 Send "{Tab}"
 Sleep 222
}
Send "{Enter}"
Sleep 1000
Loop(2){
 Send "+{Tab}"
 Sleep 222
}
Send "{Enter}"
Sleep 5000


Run 'firefox.exe -new-tab "https://admin.microsoft.com"'
