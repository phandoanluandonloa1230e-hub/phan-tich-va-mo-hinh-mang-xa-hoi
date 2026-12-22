$ErrorActionPreference = "Stop"
Push-Location $PSScriptRoot
try {
    pdflatex -interaction=nonstopmode Slide.tex | Out-Null
    pdflatex -interaction=nonstopmode Slide.tex | Out-Null
    Remove-Item -ErrorAction SilentlyContinue Slide.aux, Slide.log, Slide.nav, Slide.out, Slide.snm, Slide.toc, Slide.vrb
    Write-Host "Biên dịch thành công: $PSScriptRoot\Slide.pdf" -ForegroundColor Green
} finally {
    Pop-Location
}
