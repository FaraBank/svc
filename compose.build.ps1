clear
$env:FB_AP_VER = git branch --show-current
Write-Output "Version to build apidev is '$env:FB_AP_VER'"
docker compose -f compose.build.yml up -d --build