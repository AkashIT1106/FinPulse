# PowerShell Script to Create Desktop Shortcuts for FinPulse Pro SciLab App

$Shell = New-Object -ComObject WScript.Shell
$SciLabDir = "c:\Users\AKASH\OneDrive\Desktop\SciLab"
$VbsTarget = "$SciLabDir\FinPulse_Pro.vbs"
$BatTarget = "$SciLabDir\FinPulse_Pro.bat"

# Paths for Desktop
$Desktops = @(
    [System.Environment]::GetFolderPath("Desktop"),
    "C:\Users\AKASH\OneDrive\Desktop"
)

foreach ($DesktopPath in $Desktops) {
    if (Test-Path $DesktopPath) {
        # 1-Click Silent App Shortcut
        $ShortcutPath = Join-Path $DesktopPath "FinPulse Pro.lnk"
        $Shortcut = $Shell.CreateShortcut($ShortcutPath)
        $Shortcut.TargetPath = "wscript.exe"
        $Shortcut.Arguments = "`"$VbsTarget`""
        $Shortcut.WorkingDirectory = $SciLabDir
        $Shortcut.Description = "FinPulse Pro - Executive Financial Intelligence Suite"
        $Shortcut.IconLocation = "C:\Program Files\scilab-2026.1.0\bin\WScilex.exe,0"
        $Shortcut.Save()
        Write-Host "Created Desktop Shortcut: $ShortcutPath"
    }
}
