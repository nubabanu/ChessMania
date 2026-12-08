# Import the project, then run the headless rule tests. Requires Godot 4.4.
# Set GODOT to the console executable, for example Godot_v4.4.1-stable_win64_console.exe.
$ErrorActionPreference = 'Stop'
if (-not $env:GODOT) { throw 'Set GODOT to the Godot 4.4 console executable.' }
$root = $PSScriptRoot
& $env:GODOT --headless --import --path $root --quit
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
foreach ($script in @('res://tests/test_standard_castling.gd', 'res://tests/test_tamerlane_check.gd')) {
    & $env:GODOT --headless --path $root -s $script
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
