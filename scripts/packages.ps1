#!/usr/bin/env pwsh
# Restore Windows packages: scoop buckets/apps, winget apps and global mise tools.
#
# Usage: irm <url>/packages.ps1 | iex
#
# Every line below is shown and prompted before it runs; answer 'n' to skip it.
# Requires scoop to be installed already. Bucket clones are relative to
# .\scoop\, so the script switches to the user's home directory first.

Set-Location $env:USERPROFILE

$Packages = @'
# scoop buckets
git clone --depth 1 https://github.com/ScoopInstaller/Main.git .\scoop\buckets\main\
git clone --depth 1 https://github.com/ScoopInstaller/Extras.git .\scoop\buckets\extras\
git clone --depth 1 https://github.com/ScoopInstaller/Versions.git .\scoop\buckets\versions\

# scoop apps
scoop install main/7zip
scoop install main/aria2-next
scoop install extras/dbx
scoop install versions/deepseek-harness-pre
scoop install extras/easytier
scoop install extras/flclash
scoop install main/git
scoop install https://script.seros.me/helium.json
scoop install extras/hibit-uninstaller
scoop install extras/idea
scoop install versions/llama.cpp-vulkan
scoop install extras/localsend
scoop install main/mise
scoop install extras/mpv
scoop install extras/rufus
scoop install extras/snipaste
scoop install extras/ventoy
scoop install extras/vscode
scoop install https://github.com/serosme/jindao/releases/download/latest/jindao.json
scoop install https://github.com/serosme/luozi/releases/download/latest/luozi.json

# winget apps
winget install -e --id Microsoft.VCRedist.2015+.x64
winget install -e --id Rime.Weasel

# global mise tools
mise use -g gh
mise use -g github:zsuroy/ctty
mise use -g java@temurin-25
mise use -g node@24
mise use -g npm:@dbx-app/cli
mise use -g npm:@deepseek-ai/dsh
mise use -g npm:agent-browser
mise use -g npm:agent-desktop
mise use -g npm:markdownlint-cli2
mise use -g npm:taze
mise use -g pnpm
mise use -g uv
'@

$Packages -split "`r?`n" | Where-Object { $_ -notmatch '^\s*(#|$)' } | ForEach-Object {
    Write-Host "Execute '$_'? [Y/n] " -NoNewline
    if ([Console]::ReadKey($true).Key -eq 'N') {
        Write-Host "n"
        return
    }
    Write-Host "y"

    try { Invoke-Expression $_ } catch { Write-Warning "Command failed: $_" }
}
