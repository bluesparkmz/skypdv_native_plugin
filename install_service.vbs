Set shell = CreateObject("WScript.Shell")
shell.Run "cmd /c ""%~dp0install_service_silent.bat""", 0, False
