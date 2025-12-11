:: !FastFlags!
@echo off
:: ===============================================
:: Roblox ClientAppSettings.json Auto Replacer
:: ===============================================

:: Ruta del archivo fuente (JSON en escritorio de OneDrive)
set "source=%userprofile%\OneDrive\Desktop\ClientAppSettings.json"

:: Carpeta base de Roblox
set "roblox=%userprofile%\AppData\Local\Roblox\Versions"

echo Buscando la ultima version de Roblox...

:: Buscar la carpeta más reciente que empiece con "version-"
for /f "delims=" %%i in ('dir "%roblox%" /b /ad /o-d') do (
    set "latest=%%i"
    goto :found
)

:found
set "destination=%roblox%\%latest%\PlatformContent\pc\textures"

echo Carpeta encontrada: %latest%
echo Ruta destino: %destination%

:: Validar archivo fuente
if not exist "%source%" (
    echo ERROR: No se encontro ClientAppSettings.json en OneDrive Desktop.
    pause
    exit /b
)

:: Validar carpeta de destino
if not exist "%destination%" (
    echo ERROR: La carpeta de destino no existe.
    pause
    exit /b
)

:: Borrar el archivo JSON anterior si existe
if exist "%destination%\ClientAppSettings.json" (
    echo Borrando JSON anterior...
    del "%destination%\ClientAppSettings.json"
)

:: Copiar el nuevo archivo JSON
copy "%source%" "%destination%" /Y


color 0A

echo.
echo ===============================================
echo        FAST FLAGS APLICADAS CORRECTAMENTE
echo              by @Hikashivt
echo ===============================================
echo.

pause
Start https://www.roblox.com/es/users/1207981259/profile
::Fast Flags created by @HikashiVT