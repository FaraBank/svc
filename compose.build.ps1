Clear-Host
Copy-Item .\+env .env -Force
./OpenSearch/Engine/scripts/build-certificates.ps1
Copy-Item .tls ./FaraBank/Api/ -Recurse -Force
Copy-Item .tls ./OpenSearch/Engine/ -Recurse -Force
Copy-Item .tls ./OpenSearch/UI/ -Recurse -Force
$env:PRT_PFX = 1
$env:FB_AP_VER = git branch --show-current
$env:FB_AP_VER = "main"
Write-Output "Version to build apidev is '$env:FB_AP_VER'"
docker compose --profile api -f compose.build.yml down -v
docker compose --profile api -f compose.build.yml build --no-cache
docker compose --profile api -f compose.build.yml up -d