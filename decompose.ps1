$fabTag = & (Join-Path (Join-Path (Split-Path -Parent $PSScriptRoot) "scripts") "tag.ps1") -Repo $PSScriptRoot
$envFile = Join-Path (Split-Path -Parent $PSScriptRoot) "+env"
$savedFabTag = $env:FAB_TAG
$env:FAB_TAG = $fabTag

$env:FAB_TAG

try {
	docker compose --env-file $envFile -f (Join-Path $PSScriptRoot "compose.yml") down -v
}
finally {
	$env:FAB_TAG = $savedFabTag
}
