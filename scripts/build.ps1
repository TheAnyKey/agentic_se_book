param(
    [switch]$Clean
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$buildDir = Join-Path $root 'build'

if ($Clean) {
    if (Test-Path -LiteralPath $buildDir) {
        Remove-Item -LiteralPath $buildDir -Recurse -Force
    }
    Write-Host 'Build directory removed.'
    exit 0
}

if (-not (Get-Command pdflatex -ErrorAction SilentlyContinue)) {
    throw 'pdflatex was not found. Install MiKTeX, make sure it is on PATH, and open a new PowerShell session.'
}

New-Item -ItemType Directory -Force -Path $buildDir | Out-Null
# LaTeX writes an auxiliary file for each included chapter.
New-Item -ItemType Directory -Force -Path (Join-Path $buildDir 'chapters'), (Join-Path $buildDir 'frontmatter') | Out-Null
Push-Location $root
try {
    for ($pass = 1; $pass -le 2; $pass++) {
        Write-Host "LaTeX pass $pass of 2"
        & pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build main.tex
        if ($LASTEXITCODE -ne 0) {
            throw "pdflatex failed on pass $pass (exit code $LASTEXITCODE). See build/main.log."
        }
    }
    Write-Host "PDF created: $(Join-Path $buildDir 'main.pdf')"
}
finally {
    Pop-Location
}
