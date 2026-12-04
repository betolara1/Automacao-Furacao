@echo off
REM Compila o projeto e gera automatizar-dobradicas.jar (precisa do JDK 21 no PATH)
REM Uso: compilar.bat            -> pausa no final
REM      compilar.bat semPausa   -> usado pelo gerar-exe.bat
cd /d "%~dp0"

if exist out rmdir /s /q out
mkdir out

pushd src\main\java
javac -encoding UTF-8 -d ..\..\..\out dobradicas\App.java dobradicas\model\*.java dobradicas\service\*.java dobradicas\ui\*.java
if errorlevel 1 (
    popd
    echo.
    echo ERRO na compilacao.
    if not "%1"=="semPausa" pause
    exit /b 1
)
popd

REM Localiza o jar.exe: PATH -> JAVA_HOME -> pasta do JDK do java em uso
set "JAR_CMD="
where jar >nul 2>nul && set "JAR_CMD=jar"
if not defined JAR_CMD if defined JAVA_HOME if exist "%JAVA_HOME%\bin\jar.exe" set "JAR_CMD=%JAVA_HOME%\bin\jar.exe"
if not defined JAR_CMD for /f "tokens=2,* delims==" %%a in ('java -XshowSettings:properties -version 2^>^&1 ^| findstr /c:"java.home"') do for /f "tokens=*" %%h in ("%%a") do if exist "%%h\bin\jar.exe" set "JAR_CMD=%%h\bin\jar.exe"
if not defined JAR_CMD (
    echo ERRO: jar.exe nao encontrado. Instale o JDK 21 ou defina JAVA_HOME.
    if not "%1"=="semPausa" pause
    exit /b 1
)

"%JAR_CMD%" --create --file automatizar-dobradicas.jar --main-class dobradicas.App -C out .
if errorlevel 1 (
    echo ERRO ao gerar o jar.
    if not "%1"=="semPausa" pause
    exit /b 1
)

echo.
echo OK - automatizar-dobradicas.jar gerado.
if not "%1"=="semPausa" pause
exit /b 0
