# Kit skill ZOCLA - Windows (PowerShell)
#   Per tutti i progetti:        .\installa.ps1 -Globale
#   Solo nel sito di un cliente: apri PowerShell nella cartella del sito e lancia .\percorso\installa.ps1
param([switch]$Globale)
$ErrorActionPreference = "Continue"
$lista = Join-Path $PSScriptRoot "skills.txt"
$g = if ($Globale) { "-g" } else { "" }
Get-Content $lista | Where-Object { $_ -and -not $_.StartsWith("#") } | ForEach-Object {
  Write-Host "==> $_" -ForegroundColor Yellow
  Invoke-Expression "npx -y skills add $_ $g -a claude-code -y"
}
if (Get-Command claude -ErrorAction SilentlyContinue) {
  $scope = if ($Globale) { "user" } else { "project" }
  claude mcp get playwright >$null 2>&1; if ($LASTEXITCODE -ne 0) { claude mcp add playwright -s $scope -- npx -y @playwright/mcp@latest }
}
npx -y skills ls $g
Write-Host "Fatto. Riapri Claude Code per caricare le skill." -ForegroundColor Green
