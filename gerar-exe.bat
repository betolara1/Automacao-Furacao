@echo off
REM Gera o executavel Windows com o Java embutido (nao precisa de Java instalado no PC que vai usar).
REM Resultado: build-exe\AutomatizarDobradicas\AutomatizarDobradicas.exe
REM Precisa do JDK 21 no PATH (o jpackage vem junto com o JDK).
cd /d "%~dp0"

call compilar.bat semPausa
if errorlevel 1 (
    pause
    exit /b 1
)

if exist build-exe rmdir /s /q build-exe
mkdir build-exe\input
copy /y automatizar-dobradicas.jar build-exe\input\ >nul

REM Localiza o jpackage.exe: PATH -> JAVA_HOME -> pasta do JDK do java em uso
set "JPKG="
where jpackage >nul 2>nul && set "JPKG=jpackage"
if not defined JPKG if defined JAVA_HOME if exist "%JAVA_HOME%\bin\jpackage.exe" set "JPKG=%JAVA_HOME%\bin\jpackage.exe"
if not defined JPKG for /f "tokens=2,* delims==" %%a in ('java -XshowSettings:properties -version 2^>^&1 ^| findstr /c:"java.home"') do for /f "tokens=*" %%h in ("%%a") do if exist "%%h\bin\jpackage.exe" set "JPKG=%%h\bin\jpackage.exe"
if not defined JPKG (
    echo ERRO: jpackage.exe nao encontrado. Instale o JDK 21 ou defina JAVA_HOME.
    pause
    exit /b 1
)

"%JPKG%" ^
  --type app-image ^
  --name AutomatizarDobradicas ^
  --app-version 1.0.0 ^
  --input build-exe\input ^
  --main-jar automatizar-dobradicas.jar ^
  --main-class dobradicas.App ^
  --add-modules java.base,java.desktop,java.xml,java.prefs ^
  --dest build-exe

if errorlevel 1 (
    echo.
    echo ERRO ao gerar o executavel.
    pause
    exit /b 1
)

rmdir /s /q build-exe\input
echo.
echo OK - build-exe\AutomatizarDobradicas\AutomatizarDobradicas.exe
echo Para levar para outro PC, copie a pasta build-exe\AutomatizarDobradicas inteira.
pause
