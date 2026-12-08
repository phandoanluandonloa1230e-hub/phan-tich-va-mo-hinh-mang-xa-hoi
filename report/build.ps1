$ErrorActionPreference = "Stop"
Push-Location $PSScriptRoot
try {
    tectonic -X compile main.tex
    Write-Host "Biên dịch thành công: $PSScriptRoot\main.pdf" -ForegroundColor Green
} finally {
    Pop-Location
}
