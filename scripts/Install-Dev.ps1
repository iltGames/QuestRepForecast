[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$AddOnsPath
)

$ErrorActionPreference = 'Stop'
$source = Split-Path -Parent $PSScriptRoot
$addons = Get-Item -LiteralPath $AddOnsPath
if (!$addons.PSIsContainer -or $addons.Name -ne 'AddOns') {
    throw 'AddOnsPath must point to the game client''s existing Interface/AddOns directory.'
}

$target = Join-Path $addons.FullName 'ForeverQuestRepDev'
if (Test-Path -LiteralPath $target) {
    $directory = Get-Item -LiteralPath $target -Force
    if (!$directory.PSIsContainer -or ($directory.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        throw "The dev destination must be a regular directory: $target"
    }
} else {
    New-Item -ItemType Directory -Path $target | Out-Null
}

$toc = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $source 'ForeverQuestRep.toc')
$devToc = $toc.Replace('## Title: Quest Rep Forecast', '## Title: Quest Rep Forecast (Dev)').
    Replace('ForeverQuestRepDB', 'ForeverQuestRepDevDB').
    Replace('ForeverQuestRep.lua', 'ForeverQuestRepDev.lua')

$settings = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $source 'ForecastSettings.lua')
$devSettings = $settings.Replace('local title = "Quest Rep Forecast"', 'local title = "Quest Rep Forecast (Dev)"').
    Replace('ForeverQuestRepDB', 'ForeverQuestRepDevDB').
    Replace('QUESTREPFORECASTCONFIG', 'QUESTREPFORECASTDEVCONFIG').
    Replace('"/qrfconfig"', '"/qrfconfigdev"')

Copy-Item -LiteralPath (Join-Path $source 'TurnInData.lua'), (Join-Path $source 'SessionStats.lua') -Destination $target
Copy-Item -LiteralPath (Join-Path $source 'ForeverQuestRep.lua') -Destination (Join-Path $target 'ForeverQuestRepDev.lua')
[IO.File]::WriteAllText((Join-Path $target 'ForecastSettings.lua'), $devSettings)
[IO.File]::WriteAllText((Join-Path $target 'ForeverQuestRepDev.toc'), $devToc)

Write-Host "Installed Quest Rep Forecast (Dev) in $target"
