Set WshShell = CreateObject("WScript.Shell")
Dim fso, scriptDir, scilabExe, appScript
Set fso = CreateObject("Scripting.FileSystemObject")
scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)

scilabExe = "C:\Program Files\scilab-2026.1.0\bin\WScilex.exe"
appScript = scriptDir & "\business_recommendation_app.sce"

If fso.FileExists(scilabExe) Then
    cmdStr = """" & scilabExe & """" & " -e ""cd '" & Replace(scriptDir, "\", "/") & "'; exec('" & Replace(appScript, "\", "/") & "', -1);"""
    WshShell.Run cmdStr, 0, False
Else
    MsgBox "SciLab 2026.1.0 was not found at " & scilabExe, 16, "FinPulse Pro - Launch Error"
End If
