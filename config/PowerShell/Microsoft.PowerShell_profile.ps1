$env:EDITOR = 'nvim'

# keep-sorted start
$env:BINSTALL_DISABLE_TELEMETRY = 'true'
$env:CAVEMAN_TELEMETRY = '0'
$env:DISABLE_ERROR_REPORTING = '1'
$env:DISABLE_TELEMETRY = '1'
$env:DOTNET_CLI_TELEMETRY_OPTOUT = '1'
$env:DO_NOT_TRACK = '1'
$env:HOMEBREW_NO_ANALYTICS = '1'
$env:POWERSHELL_TELEMETRY_OPTOUT = '1'
$env:YARN_ENABLE_TELEMETRY = '0'
# keep-sorted end

# PowerShell checks the opt-out before loading the profile,
# so persist it for future sessions using Windows environment variables.
if ($IsWindows -and [Environment]::GetEnvironmentVariable('POWERSHELL_TELEMETRY_OPTOUT', 'User') -ne '1') {
	[Environment]::SetEnvironmentVariable('POWERSHELL_TELEMETRY_OPTOUT', '1', 'User')
}

"test" | gpg --local-user (git config user.signingkey) --clearsign | Out-Null

Invoke-Expression (& { (zoxide init powershell | Out-String) })