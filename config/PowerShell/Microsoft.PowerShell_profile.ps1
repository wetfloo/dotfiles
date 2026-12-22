$env:EDITOR = 'nvim'

$env:DO_NOT_TRACK = '1'
$env:HOMEBREW_NO_ANALYTICS = '1'
$env:DOTNET_CLI_TELEMETRY_OPTOUT = '1'
$env:POWERSHELL_TELEMETRY_OPTOUT = '1'
$env:YARN_ENABLE_TELEMETRY = '0'
$env:BINSTALL_DISABLE_TELEMETRY = 'true'

Invoke-Expression (& { (zoxide init powershell | Out-String) })