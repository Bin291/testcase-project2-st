param(
    [Parameter(Mandatory=$false)]
    [ValidateSet("game", "rule", "server", "list")]
    [string]$type = "game"
)

# 1. Setup Classpath
$root = Get-Location
$binPath = "$root\bin"
$libPath = "$root\nullpomino-core\lib"
$cp = "$binPath"

# Find all JARs in lib and add to CP
Get-ChildItem -Path $libPath -Filter *.jar -Recurse | ForEach-Object {
    $cp += ";$($_.FullName)"
}

# 2. Execution logic
switch ($type) {
    "game" {
        Write-Host "Launching Main Game (Smoke/Functional Tests)..." -ForegroundColor Cyan
        Set-Location "$root\nullpomino-run"
        java -cp $cp mu.nu.nullpo.gui.swing.NullpoMinoSwing
    }
    "rule" {
        Write-Host "Launching Rule Editor (Configuration/Functional Tests)..." -ForegroundColor Cyan
        Set-Location "$root\nullpomino-run"
        java -cp $cp mu.nu.nullpo.tool.ruleeditor.RuleEditor
    }
    "server" {
        Write-Host "Launching Net Server (Multiplayer Tests)..." -ForegroundColor Cyan
        Set-Location "$root\nullpomino-run"
        java -cp $cp mu.nu.nullpo.game.net.NetServer
    }
    "list" {
        Write-Host "--- Test Categories & Commands ---" -ForegroundColor Yellow
        Write-Host "1. Smoke/Functional (NM-SMK, NM-FNC): .\run_test.ps1 game"
        Write-Host "2. Config/Rule (NM-CFG, NM-FNC):      .\run_test.ps1 rule"
        Write-Host "3. Multiplayer (NM-MP):               .\run_test.ps1 server"
        Write-Host "`nRefer to EASY_TEST_GUIDE.md for more details."
    }
}
Set-Location $root
