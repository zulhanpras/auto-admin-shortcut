$desktop = [Environment]::GetFolderPath("Desktop")

$watcher = New-Object System.IO.FileSystemWatcher
$watcher.Path = $desktop
$watcher.Filter = "*.lnk"
$watcher.EnableRaisingEvents = $true

$action = {

    Start-Sleep -Milliseconds 500

    $file = $Event.SourceEventArgs.FullPath

    try {
        $bytes = [System.IO.File]::ReadAllBytes($file)

        if ($bytes.Length -gt 0x15) {
            $bytes[0x15] = $bytes[0x15] -bor 0x20
            [System.IO.File]::WriteAllBytes($file, $bytes)

            Write-Host "Updated: $file"
        }
    }
    catch {}
}

Register-ObjectEvent $watcher Created -Action $action | Out-Null

while ($true) {
    Start-Sleep 5
}