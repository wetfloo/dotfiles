$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

$cargoHome = if ($env:CARGO_HOME) { $env:CARGO_HOME } else { Join-Path $HOME '.cargo' }
$env:PATH = (Join-Path $cargoHome 'bin') + [IO.Path]::PathSeparator + $env:PATH

function Test-CargoTool($Name, $Argument) {
	try {
		& $Name $Argument *> $null
		return $LASTEXITCODE -eq 0
	} catch {
		return $false
	}
}

$hasCargo = Test-CargoTool 'cargo.exe' '--version'
$hasBinstall = Test-CargoTool 'cargo-binstall.exe' '-V'
$hasCargoUpdate = Test-CargoTool 'cargo-install-update.exe' '--version'
$hasSccache = Test-CargoTool 'sccache.exe' '--version'
if ($hasCargo -and $hasBinstall -and $hasCargoUpdate -and $hasSccache) { return }

$workDir = New-Item -ItemType Directory -Path (Join-Path $env:TEMP ([guid]::NewGuid()))
try {
	if (-not $hasCargo) {
		if (Get-Command rustup.exe -ErrorAction SilentlyContinue) {
			rustup.exe toolchain install stable --profile minimal
			if ($LASTEXITCODE -ne 0) { throw "Toolchain install failed with exit code $LASTEXITCODE" }
			if (-not (Test-CargoTool 'rustup.exe' 'default')) { rustup.exe default stable }
		} else {
			$machine = if ($env:PROCESSOR_ARCHITEW6432) { $env:PROCESSOR_ARCHITEW6432 } else { $env:PROCESSOR_ARCHITECTURE }
			$arch = switch ($machine) {
				'AMD64' { 'x86_64' }
				'ARM64' { 'aarch64' }
				default { throw "Unsupported Windows architecture: $machine" }
			}
			$installer = Join-Path $workDir 'rustup-init.exe'
			$url = "https://static.rust-lang.org/rustup/dist/$arch-pc-windows-msvc/rustup-init.exe"
			Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $installer
			& $installer -y --profile minimal
		}
		if ($LASTEXITCODE -ne 0) { throw "Rustup failed with exit code $LASTEXITCODE" }
		cargo.exe --version
		if ($LASTEXITCODE -ne 0) { throw 'Cargo failed after installation' }
	}

	if (-not $hasBinstall) {
		$installer = Join-Path $workDir 'install-from-binstall-release.ps1'
		$url = 'https://raw.githubusercontent.com/cargo-bins/cargo-binstall/main/install-from-binstall-release.ps1'
		Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $installer
		& $installer
		cargo-binstall.exe -V
		if ($LASTEXITCODE -ne 0) { throw 'cargo-binstall failed after installation' }
	}

	if (-not $hasCargoUpdate) {
		cargo-binstall.exe --no-confirm --disable-strategies compile --force cargo-update
		if ($LASTEXITCODE -ne 0) { throw "cargo-update install failed with exit code $LASTEXITCODE" }
		cargo-install-update.exe --version
		if ($LASTEXITCODE -ne 0) { throw 'cargo-update failed after installation' }
	}

	if (-not $hasSccache) {
		cargo-binstall.exe --no-confirm --disable-strategies compile --force sccache
		if ($LASTEXITCODE -ne 0) { throw "sccache install failed with exit code $LASTEXITCODE" }
		sccache.exe --version
		if ($LASTEXITCODE -ne 0) { throw 'sccache failed after installation' }
	}
} finally {
	Remove-Item -LiteralPath $workDir -Recurse -Force
}