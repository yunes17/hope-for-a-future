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
    Invoke-GodotCheck @("--headless", "--check-only", "--script", "court.gd")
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
    Invoke-GodotCheck @("--headless", "--script", "tests/cabinet.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/panel_bounds.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/dispatches.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/development.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/living.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/charter.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/clarity.gd")
    Invoke-GodotCheck @("--headless", "--resolution", "1920x1080", "--script", "tests/cards.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/continuity.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/estate.gd")
    Invoke-GodotCheck @("--headless", "--script", "tests/mandate.gd")
    Invoke-GodotCheck @("--headless", "--script", "tools/check_handoff.gd")
}
finally {
    Pop-Location
}
