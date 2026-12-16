# Builds the release and puts the plugin's folder and its zip into target\release\dist:
#   dist\viewer\viewer.spl + lang\ + CHANGELOG.md          (copy it into the plugins folder next to rustysalamander.exe)
#   dist\viewer-<version>-api<interface>.zip              (the release asset the program installs and updates from)
# Usage: .\package.ps1
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
. .\env.ps1
cargo build --release
if ($LASTEXITCODE -ne 0) { throw "build failed" }
$version = (Select-String -Path Cargo.toml -Pattern '^version = "(.+)"').Matches[0].Groups[1].Value
$dist = "target\release\dist"
if (Test-Path $dist) { Remove-Item -Recurse -Force $dist }
$plugin = "$dist\viewer"
New-Item -ItemType Directory -Force "$plugin\lang" | Out-Null
Copy-Item target\release\sal_plugin_viewer.dll "$plugin\viewer.spl"
Copy-Item lang\*.toml "$plugin\lang\"
# the program shows the changelog of the plugin's folder
Copy-Item CHANGELOG.md $plugin

# the plugin interface it is built for, from the program's sal-plugin-api
$api = cargo metadata --format-version 1 | ConvertFrom-Json | ForEach-Object { $_.packages } | Where-Object { $_.name -eq "sal-plugin-api" } | Select-Object -First 1
$abi = Join-Path (Split-Path $api.manifest_path) "src\abi.rs"
$interface = (Select-String -Path $abi -Pattern 'pub const VERSION: u32 = (\d+)').Matches[0].Groups[1].Value
Compress-Archive -Path $plugin -DestinationPath "$dist\viewer-$version-api$interface.zip"
Get-ChildItem -Recurse $dist | Where-Object { -not $_.PSIsContainer } | ForEach-Object { "{0,10:N0}  {1}" -f $_.Length, $_.FullName.Substring((Resolve-Path $dist).Path.Length + 1) }
