$fabTag = & (Join-Path (Join-Path (Split-Path -Parent $PSScriptRoot) "scripts") "tag.ps1") -Repo $PSScriptRoot
$savedFabTag = $env:FAB_TAG
$env:FAB_TAG = $fabTag

$env:FAB_TAG

try {
	docker compose --profile api -f compose.yml down -v
}
finally {
	$env:FAB_TAG = $savedFabTag
}
