Clear-Host
$env:PRT_PFX = 1
$env:FB_AP_VER = git branch --show-current
$env:FB_AP_VER = "main"
Write-Output "Version to build apidev is '$env:FB_AP_VER'"
docker compose --profile api -f compose.build.yml down -v