#Requires AutoHotkey v2.0

Persistent()
TraySetIcon("C:\Windows\System32\imageres.dll", 102)

A_TrayMenu.Delete()
A_TrayMenu.Add("Exit", (*) => ExitApp())
A_TrayMenu.Add()
A_TrayMenu.Add("Open Directory", OpenDirectory)
A_TrayMenu.Add()
A_TrayMenu.Add("Generate random number", GenerateRandom)
A_TrayMenu.Add()
A_TrayMenu.Add("Open Firefox Profile", OpenFirefox)

GenerateRandom(*) {
  A_Clipboard := Random(0, 32767)
}

OpenDirectory(*) {
  Run(A_MyDocuments "\AutoHotkey\")
}


OpenFirefox(*) {
  #Requires AutoHotkey v2.0

  ; WindowsRun
  Send "#r"
  Sleep 500
  SendText "firefox.exe -p"
  Send "{Enter}"
  Sleep 2000

  ; Create Profile inside FirefoxProfileManager
  Send "+{Tab 3}"
  Sleep 1000
  if WinActive("ahk_exe firefox.exe") {
    Send "{Enter}"
  }
  Sleep 1000
  if WinActive("ahk_exe firefox.exe") {
    Send "{Enter}"
  }
  value := Random(0, 32767)
  if WinActive("ahk_exe firefox.exe") {
    Send value
  }
  Sleep 1000
  Loop(3) {
    Send "{Tab}"
    Sleep 222
  }
  if WinActive("ahk_exe firefox.exe") {
    Send "{Enter}"
  }
  Sleep 1000
  Loop(2) {
    Send "+{Tab}"
    Sleep 222
  }
  if WinActive("ahk_exe firefox.exe") {
    Send "{Enter}"
  }
  Sleep 5000

  ; Open m365 admin center
  Run 'firefox.exe -new-tab "https://admin.microsoft.com"'
}
