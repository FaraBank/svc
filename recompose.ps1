# Recreates one service (-c name) or asks which. The work is done by scripts/recompose.ps1 in the workspace folder.
param(
	[string]$c
)

$service = @{}
if ($PSBoundParameters.ContainsKey("c")) { $service.Service = $c }
& (Join-Path (Split-Path -Parent $PSScriptRoot) "scripts/recompose.ps1") -Compose $PSScriptRoot @service
exit $LASTEXITCODE
