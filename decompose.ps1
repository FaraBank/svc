Clear-Host

$scripts = Join-Path (Split-Path -Parent $PSScriptRoot) "scripts"
$savedFabTag = $env:FAB_TAG
$null = @( & (Join-Path $scripts "env.ps1") -Repo $PSScriptRoot )
$env:FAB_TAG = & (Join-Path $scripts "tag.ps1") -Repo $PSScriptRoot
Write-Host "FAB_TAG: $env:FAB_TAG"

try {
    docker compose --profile api -f compose.yml down -v
}
finally {
    if ($null -eq $savedFabTag) {
        Remove-Item Env:FAB_TAG -ErrorAction SilentlyContinue
    }
    else {
        $env:FAB_TAG = $savedFabTag
    }
}
