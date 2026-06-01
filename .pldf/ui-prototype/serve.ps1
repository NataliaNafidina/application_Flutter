# Запуск локального сервера прототипа на порту 8000
Set-Location $PSScriptRoot
Write-Host "Прототип: http://localhost:8000/index.html"
python -m http.server 8000
