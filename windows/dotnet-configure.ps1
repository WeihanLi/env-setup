Write-Host "Setting up dotnet for Windows..." -ForegroundColor Green
Write-Host "------------------------------------" -ForegroundColor Green
[Environment]::SetEnvironmentVariable("DOTNET_PRINT_TELEMETRY_MESSAGE", "false", "User")
[Environment]::SetEnvironmentVariable("DOTNET_CLI_TELEMETRY_OPTOUT", "1", "User")

# https://learn.microsoft.com/en-us/dotnet/core/tools/dotnetup/getting-started
irm https://aka.ms/dotnetup/get-dotnetup.ps1 | iex

# dotnetup
dotnetup init

# dotnet sdk install
dotnetup install lastest

$dotnetToolsJson = Get-Content $PSScriptRoot\..\shared\dotnet-tools.json
$dotnetTools = $dotnetToolsJson | ConvertFrom-Json
Write-Host "Install dotnet tools" -ForegroundColor Green
foreach ($tool in $dotnetTools.tools) {
    Write-Output "dotnet tool update --global $tool"
    dotnet tool update --global $tool
}
