Set WshShell = CreateObject("WScript.Shell") 
' El 0 al final es el código mágico para ocultar la ventana completamente
WshShell.Run "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File ""C:\Scripts\saludo de voz.ps1""", 0, False