
#Requires AutoHotkey v2.0

Run "msedge.exe"
WinWaitActive "ahk_exe msedge.exe"

SendText "edge://settings/startHomeNTP"
Send "{Enter}"
