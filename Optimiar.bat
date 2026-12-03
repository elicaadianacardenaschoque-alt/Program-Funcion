@echo off

REM  --> Check for permissions
    IF "%PROCESSOR_ARCHITECTURE%" EQU "amd64" (
>nul 2>&1 "%SYSTEMROOT%\SysWOW64\cacls.exe" "%SYSTEMROOT%\SysWOW64\config\system"
) ELSE (
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
)

REM --> If error flag set, we do not have admin.
if '%errorlevel%' NEQ '0' (
    goto UACPrompt
) else ( goto gotAdmin )

:UACPrompt
    echo Set UAC = CreateObject^("Shell.Application"^) > "%temp%\getadmin.vbs"
    set params= %*
    echo UAC.ShellExecute "cmd.exe", "/c ""%~s0"" %params:"=""%", "", "runas", 1 >> "%temp%\getadmin.vbs"

    "%temp%\getadmin.vbs"
    del "%temp%\getadmin.vbs"
    exit /B

:gotAdmin
    pushd "%CD%"
    CD /D "%~dp0"

:: Chequear si wget existe
where wget >nul 2>&1
if errorlevel 1 (
    echo ERROR: No existe WGET!
    pause
    exit /b 1
) else (
	set WGET=wget
)

title Bienvenido al programa de optimizacion
pause
title ¡OPTIMIZANDO! . . .
msg * Este "programa" te permitira optimizar tu PC/Laptop
pause
title Ejecutar cleanmgr
cls
echo Iniciaremos con cleanmgr para liberar espacio
pause
cleanmgr
pause
cls
title DISM y SFC
echo ejecutando DISM, (No funciona en windows 7 y anteriores
start dism /online /cleanup-image /restorehealth
pause
echo Ejecutando SFC . . .
start sfc /scannow
pause
cls
title Eliminar basura de Temp y %temp%
echo Eliminando basura . . .
echo Escriba "Y" o "S"
del C:\Windows\Temp
del %temp%
cls
pause
cls
title Reiniciar la interfaz grafica (explorer.exe)
echo Reiniciando la interfaz grafica
echo Osea reiniciar explorer.exe para los que saben
taskkill /f /im explorer.exe
cls
echo Iniciando la interfaz grafica . . .
pause
title Iniciadno interfaz grafica
start explorer.exe
cls
pause