# Find Steam installation directory via Registry
$SteamDir = (Get-ItemProperty -Path "HKCU:\Software\Valve\Steam" -ErrorAction SilentlyContinue).SteamPath
if (-not $SteamDir) { 
    Write-Host "Steam installation not found!"
    exit 
}
$SteamExe = Join-Path $SteamDir "steam.exe"

# Universal Desktop path (works on any Windows language)
$DesktopPath = [Environment]::GetFolderPath("Desktop")

$WshShell = New-Object -ComObject WScript.Shell
$ReportText = ""

Get-ChildItem $DesktopPath -Filter *.url | ForEach-Object {
    $UrlFilePath = $_.FullName
    $Shortcut = $WshShell.CreateShortcut($UrlFilePath)
    $Url = $Shortcut.TargetPath

    if ($Url -match 'steam://rungameid/(\d+)') {
        $GameID = $matches[1]
        $NewName = $_.BaseName
        $NewShortcutPath = Join-Path $DesktopPath "$NewName.lnk"

        # Extract original game icon from .url file
        $IconLine = Get-Content $UrlFilePath | Where-Object { $_ -match '^IconFile=' }
        $GameIcon = if ($IconLine) { ($IconLine -replace '^IconFile=', '').Trim() } else { "$SteamExe,0" }

        if (!(Test-Path $NewShortcutPath)) {
            $NewShortcut = $WshShell.CreateShortcut($NewShortcutPath)
            $NewShortcut.TargetPath = $SteamExe
            $NewShortcut.Arguments = "-applaunch $GameID"
            $NewShortcut.WorkingDirectory = $SteamDir
            $NewShortcut.IconLocation = $GameIcon
            $NewShortcut.Save()

            $ReportText += "✔ $NewName`n"
            Remove-Item $UrlFilePath -Force
        }
    }
}

# Force Windows Desktop refresh (F5 emulation)
if ($ReportText -ne "") {
    $sub = '[DllImport("shell32.dll")] public static extern void SHChangeNotify(uint wEventId, uint uFlags, IntPtr dwItem1, IntPtr dwItem2);'
    $type = Add-Type -MemberDefinition $sub -Name "Win32API" -Namespace "Win32" -PassThru
    $type::SHChangeNotify(0x08000000, 0x0000, [IntPtr]::Zero, [IntPtr]::Zero)

    Write-Host "Converted shortcuts:`n`n$ReportText"
} else {
    Write-Host "No Steam .url shortcuts found on Desktop!"
}