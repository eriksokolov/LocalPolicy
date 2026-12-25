#Requires AutoHotkey v2.0
#SingleInstance Force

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
A_TrayMenu.Add()
A_TrayMenu.Add("Open Daily Briefing", OpenBriefing)

GenerateRandom(*) {
  A_Clipboard := Random(0, 32767)
}

OpenDirectory(*) {
  Run(A_MyDocuments "\AutoHotkey\")
}


SendFirefox(value) {
    if WinActive("ahk_exe firefox.exe") {
        Send(value)
    }
}

OpenFirefox(*) {
    ; Open Firefox Profile Manager
    Run('firefox.exe -P')

    ; Wait for Profile Manager
    if WinWaitActive("ahk_exe firefox.exe",, 10) {
        Sleep(1000)

        ; Navigate to profile creation
        Send("+{Tab 3}")
        Sleep(1000)
        Send("{Enter}")
    }

    Sleep(1000)
    SendFirefox("{Enter}")

    Sleep(1000)
    SendFirefox("{Enter}")

    ; Generate random profile name
    value := Random(0, 32767)
    SendFirefox(value)

    Sleep(2000)

    ; Navigate through profile manager
    Loop 3 {
        SendFirefox("{Tab}")
        Sleep(222)
    }

    SendFirefox("{Enter}")

    Sleep(1000)

    Loop 2 {
        SendFirefox("+{Tab}")
        Sleep(222)
    }

    SendFirefox("{Enter}")

    Sleep(5000)

    ; Open Microsoft 365 Admin Center
    if WinActive("ahk_exe firefox.exe") {
        Run('firefox.exe -new-tab "https://admin.microsoft.com"')
    }
}

    OpenBriefing(*) {
      Run "https://borncity.com/blog/"
      Run "https://winfuture.de/"
      Run "https://www.heise.de/"
      Run "https://www.reddit.com/r/dfir/"
    }
}
