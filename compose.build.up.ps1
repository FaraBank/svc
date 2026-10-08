param(
    [string]$c
)

Clear-Host

# Get container name
if ($PSBoundParameters.ContainsKey('c')) {
    $container = $c
}
else {
    $container = Read-Host "Enter container name (of leave empty to build all)"
}

Copy-Item .\+env .env -Force
./OpenSearch/Engine/scripts/build-certificates.ps1
Copy-Item .tls ./FaraBank/Api/ -Recurse -Force
Copy-Item .tls ./OpenSearch/Engine/ -Recurse -Force
Copy-Item .tls ./OpenSearch/UI/ -Recurse -Force

$env:PRT_PFX = 1
$env:FB_AP_VER = git branch --show-current
$env:FB_AP_VER = "main"

Write-Output "Version to build apidev is '$env:FB_AP_VER'"

if ($container) {
    docker compose --profile api -f compose.build.yml up -d --build $container
}
else {
    docker compose --profile api -f compose.build.yml down -v
    docker compose --profile api -f compose.build.yml build --no-cache
    docker compose --profile api -f compose.build.yml up -d
}