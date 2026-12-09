@echo off
cd /d "%~dp0"

if not exist .venv\Scripts\python.exe (
    echo Criando ambiente virtual...
    py -m venv .venv
    if errorlevel 1 python -m venv .venv
    if errorlevel 1 (
        echo Nao foi possivel criar o ambiente. Instale o Python em https://www.python.org/downloads/
        echo e marque a opcao "Add python.exe to PATH" na instalacao.
        pause
        exit /b 1
    )
)

.venv\Scripts\python.exe -c "import PyQt6.QtWebEngineWidgets" 2>nul
if errorlevel 1 (
    echo Instalando dependencias na primeira vez, aguarde...
    .venv\Scripts\python.exe -m pip install -r requirements.txt
    if errorlevel 1 (
        echo Falha na instalacao das dependencias.
        pause
        exit /b 1
    )
)

.venv\Scripts\python.exe -m neoplanet %*
