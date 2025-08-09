@echo off
@title RUN Hero-Scape LOGIN SERVER
echo Starting Hero-Scape Login Server...
echo.

REM Check if cache files exist in the expected location
if not exist "data\cache\main_file_cache.dat2" (
    echo Error: Cache files not found in data\cache\
    echo Please ensure the cache files are present in the data\cache\ directory
    pause
    exit /b 1
)

REM Check if required library files exist
if not exist "data\libs\FileStore.jar" (
    echo Error: FileStore.jar not found in data\libs\
    echo Please ensure all required library files are present
    pause
    exit /b 1
)

if not exist "data\libs\minifs_v1.jar" (
    echo Error: minifs_v1.jar not found in data\libs\
    echo Please ensure all required library files are present
    pause
    exit /b 1
)

echo Starting login server with parameters: false true
echo.
echo Note: First parameter is DEBUG mode (false = production)
echo Second parameter is HOSTED mode (true = hosted, false = local)
echo.

java -XX:-OmitStackTraceInFastThrow -server -Xms512m -Xmx1024m -cp bin;data/libs/*; com.rs.LoginLauncher false true

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo Login server exited with error code %ERRORLEVEL%
    echo Check the error messages above for details.
)

pause