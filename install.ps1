$claudeDir = "$env:USERPROFILE\.claude"
$home = $env:USERPROFILE
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

New-Item -ItemType Directory -Force -Path "$claudeDir\skills" | Out-Null

Copy-Item "$scriptDir\settings.json"       "$claudeDir\settings.json"      -Force
Copy-Item "$scriptDir\settings.local.json" "$claudeDir\settings.local.json" -Force
Copy-Item "$scriptDir\CLAUDE.md"           "$home\CLAUDE.md"               -Force
Copy-Item "$scriptDir\skills\*"            "$claudeDir\skills\"            -Recurse -Force

Write-Host "Done. Claude Code 재시작 후 플러그인이 자동 설치됩니다."
