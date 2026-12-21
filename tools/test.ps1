param([string]$Godot = "godot")
Push-Location (Join-Path $PSScriptRoot "..")
function Invoke-GodotCheck([string[]]$Arguments) {
    $output = & $Godot @Arguments 2>&1
    $status = $LASTEXITCODE
    $output | Write-Output
    if ($status -ne 0 -or ($output | Out-String) -match '(?m)^(SCRIPT ERROR:|ERROR:)') {
        throw "Godot check failed: $Arguments"
    }
}
try {
    Invoke-GodotCheck @("--headless", "--import")
    Invoke-GodotCheck @("--headless", "--script", "tests/foundation.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/prologue.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/run.gd")
    Invoke-GodotCheck @("--headless", "--resolution", "1156x697", "--script", "tests/ink_check.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/origins.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/economy.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/recovery.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/loyalty.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/state_council.gd")
    Invoke-GodotCheck @("--headless", "--resolution", "784x473", "--script", "tests/briefing.gd")
}
finally {
    Pop-Location
}
