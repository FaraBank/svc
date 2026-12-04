param(
    [string]$c
)

Clear-Host

$scripts = Join-Path (Split-Path -Parent $PSScriptRoot) "scripts"
$workspace = Split-Path -Parent $PSScriptRoot
$savedTag = $env:FAB_TAG
$null = @( & (Join-Path $scripts "env.ps1") -Repo $PSScriptRoot )
$env:FAB_TAG = & (Join-Path $scripts "tag.ps1") -Repo $PSScriptRoot
Write-Host "FAB_TAG: $env:FAB_TAG"

try {
    # Get container name
    if ($PSBoundParameters.ContainsKey('c')) {
        $container = $c
    }
    else {
        $container = Read-Host "Enter container name (of leave empty to build all)"
    }

    Copy-Item (Join-Path $workspace "+env") (Join-Path $PSScriptRoot ".env") -Force

    $requiredSecrets = @(
        "pg_password",
        "pg_fab_owner_password",
        "pg_fab_ddl_fw_password",
        "pg_fab_dml_api_password",
        "pg_kc_owner_password",
        "pgadmin_password",
        "kc_admin_password",
        "opensearch_password"
    )
    $missingSecrets = @()
    foreach ($name in $requiredSecrets) {
        $secretPath = Join-Path $PSScriptRoot ".secrets\$name"
        if (-not (Test-Path -LiteralPath $secretPath -PathType Leaf)) {
            $missingSecrets += $name
        }
    }
    if ($missingSecrets.Count -gt 0) {
        throw "Missing compose secrets: $($missingSecrets -join ', '). Add each value as a file under .secrets/."
    }

    ./OpenSearch/Engine/scripts/build-certificates.ps1
    Copy-Item .tls ./FaraBank/Api/ -Recurse -Force
    Copy-Item .tls ./OpenSearch/Engine/ -Recurse -Force
    Copy-Item .tls ./OpenSearch/UI/ -Recurse -Force

    $env:PRT_PFX = 1
    $env:FB_IMAGES_SUFFIX = "local"

    $env:KC_URL = $env:FAB_AUTH_REALM_URL -replace '/realms/[^/]+$', ''
    $env:KC_REALM = $env:FAB_AUTH_REALM_URL -replace '^.*/realms/', ''

    Write-Host "KC_URL: $env:KC_URL"
    Write-Host "KC_REALM: $env:KC_REALM"

    if ($container) {
        Write-Host "container $container"
        docker compose --profile api -f compose.yml up -d --build $container
    }
    else {
        Write-Host "No container"
        docker compose --profile api -f compose.yml down -v
        docker compose --profile api -f compose.yml build --no-cache
        docker compose --profile api -f compose.yml up -d
    }
}
finally {
    $env:TAG = $savedTag
}
