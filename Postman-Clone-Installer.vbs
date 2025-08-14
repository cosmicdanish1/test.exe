' Postman Clone Installer Launcher
' This VBScript launches the Postman Clone installer

Option Explicit

Dim objShell, objFSO, currentDir, nodePath, electronPath
Dim installerJs, installerHtml

' Create objects
Set objShell = CreateObject("WScript.Shell")
Set objFSO = CreateObject("Scripting.FileSystemObject")

' Get current directory
currentDir = objFSO.GetParentFolderName(WScript.ScriptFullName)

' Change to script directory
objShell.CurrentDirectory = currentDir

' Check if installer files exist
installerJs = currentDir & "\installer.js"
installerHtml = currentDir & "\installer.html"

If Not objFSO.FileExists(installerJs) Then
    MsgBox "Error: installer.js not found!" & vbCrLf & "Please make sure all installer files are present.", vbCritical, "Postman Clone Installer"
    WScript.Quit 1
End If

If Not objFSO.FileExists(installerHtml) Then
    MsgBox "Error: installer.html not found!" & vbCrLf & "Please make sure all installer files are present.", vbCritical, "Postman Clone Installer"
    WScript.Quit 1
End If

' Check if Node.js is installed
On Error Resume Next
nodePath = objShell.RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\Node.js\InstallPath\")
If Err.Number <> 0 Then
    nodePath = objShell.RegRead("HKEY_CURRENT_USER\SOFTWARE\Node.js\InstallPath\")
End If
On Error GoTo 0

If nodePath = "" Then
    MsgBox "Error: Node.js is not installed!" & vbCrLf & "Please install Node.js from https://nodejs.org/", vbCritical, "Postman Clone Installer"
    WScript.Quit 1
End If

' Run the installer
objShell.Run "npx electron installer.js", 1, False

' Clean up
Set objShell = Nothing
Set objFSO = Nothing

