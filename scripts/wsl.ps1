$Stamp = (Get-Date).ToString('yyyyMMdd')
$User = "u$Stamp"

$tmp = [IO.Path]::GetTempFileName()
try {
    [IO.File]::WriteAllText($tmp, "$User`n$Stamp`n$Stamp`n")
    $p = Start-Process -FilePath 'wsl.exe' `
        -ArgumentList @('--install', '--name', $Stamp, '-d', 'Debian') `
        -RedirectStandardInput $tmp -NoNewWindow -Wait -PassThru -ErrorAction Stop
    if ($p.ExitCode -ne 0) {
        throw "wsl --install failed (exit $($p.ExitCode))"
    }
} finally {
    Remove-Item $tmp -Force -ErrorAction SilentlyContinue
}

Write-Output "OK name=$Stamp user=$User"
