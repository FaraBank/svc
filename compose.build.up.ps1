param(
    [string]$c
)

Clear-Host

$envFile = Join-Path $PSScriptRoot "docker.tag"
$tagLine = Get-Content $envFile | Where-Object { $_ -match '^\s*TAG\s*=' } | Select-Object -First 1
$tag = if ($tagLine) { ($tagLine -replace '^\s*TAG\s*=\s*', '').Trim().Trim('"').Trim("'") } else { "" }

if ([string]::IsNullOrWhiteSpace($tag)) {
    throw "TAG is not set in docker.tag"
}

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
$env:FB_AP_VER = $tag
$env:FB_IMAGES_SUFFIX = "local"

$env:KC_URL = $env:FB_AUTH_REALM_URL -replace '/realms/[^/]+$', ''
$env:KC_REALM = $env:FB_AUTH_REALM_URL -replace '^.*/realms/', ''

Write-Host "KC_URL: $env:KC_URL"
Write-Host "KC_REALM: $env:KC_REALM"

if ($container) {
	Write-Host "container $container"
    docker compose --profile api -f compose.build.yml up -d --build $container
}
else {
	Write-Host "No container"
    docker compose --profile api -f compose.build.yml down -v
    docker compose --profile api -f compose.build.yml build --no-cache
    docker compose --profile api -f compose.build.yml up -d
}