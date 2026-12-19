$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    & java -jar diagrams/plantuml.jar -charset UTF-8 -tpng 'diagrams/*.puml'
    if ($LASTEXITCODE -ne 0) { throw 'PlantUML không tạo được hình.' }
    $latexCommand = Get-Command pdflatex -ErrorAction SilentlyContinue
    $latexPath = if ($latexCommand) { $latexCommand.Source } else { Join-Path $env:LOCALAPPDATA 'Programs/MiKTeX/miktex/bin/x64/pdflatex.exe' }
    if (-not (Test-Path -LiteralPath $latexPath)) { throw 'Chưa tìm thấy pdflatex của MiKTeX.' }
    1..3 | ForEach-Object {
        & $latexPath -interaction=nonstopmode -halt-on-error main.tex
        if ($LASTEXITCODE -ne 0) { throw 'LaTeX biên dịch thất bại. Kiểm tra main.log.' }
    }
} finally { Pop-Location }
