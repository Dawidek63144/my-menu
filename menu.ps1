$ProgressPreference = 'SilentlyContinue'

$url = "https://raw.githubusercontent.com/Dawidek63144/my-menu/refs/heads/main/pliki/test.txt"
$sciezkaZapisu = "$env:USERPROFILE\AppData\Local\Temp\test.txt"

try {
    Invoke-WebRequest -Uri $url -OutFile $sciezkaZapisu
    Write-Host "Pobrano pomyslnie do: $sciezkaZapisu" -ForegroundColor Green
}
catch {
    Write-Host "Blad pobierania: $($_.Exception.Message)" -ForegroundColor Red
}
