#Requires AutoHotkey v2.0

Persistent()
TraySetIcon("C:\Windows\System32\cmd.exe", 1)

A_TrayMenu.Delete()
A_TrayMenu.Add("Exit", (*) => ExitApp())
A_TrayMenu.Add()
A_TrayMenu.Add("Generate random number", GenerateRandom)
A_TrayMenu.Add()
A_TrayMenu.Add("Open Directory", OpenDirectory)


GenerateRandom(*) {
    A_Clipboard := Random(0, 32767)
}

OpenDirectory(*) {
  Run(A_MyDocuments "\AutoHotkey\")
}
