@echo off
@title Hero-Scape Server Startup
echo ========================================
echo    Hero-Scape Server Startup Script
echo ========================================
echo.

REM Check if Java is installed
java -version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Java is not installed or not in PATH
    echo Please install Java and try again
    pause
    exit /b 1
)

echo Java found, checking server files...
echo.

REM Check if cache files exist
if not exist "data\cache\main_file_cache.dat2" (
    echo ERROR: Cache files not found in data\cache\
    echo Please ensure the cache files are present in the data\cache\ directory
    pause
    exit /b 1
)

REM Check if required library files exist
if not exist "data\libs\FileStore.jar" (
    echo ERROR: FileStore.jar not found in data\libs\
    echo Please ensure all required library files are present
    pause
    exit /b 1
)

if not exist "data\libs\minifs_v1.jar" (
    echo ERROR: minifs_v1.jar not found in data\libs\
    echo Please ensure all required library files are present
    pause
    exit /b 1
)

REM Check if accounts data file exists for Admin
if not exist "data\accounts_data_Admin.data" (
    echo Creating accounts data file for Admin...
    copy "data\server_data_Admin.data" "data\accounts_data_Admin.data" /Y >nul
    echo Accounts data file created successfully.
    echo.
)

REM Check if accounts data file exists for current user
if not exist "data\accounts_data_%USERNAME%.data" (
    echo Creating accounts data file for user %USERNAME%...
    copy "data\accounts_data_Admin.data" "data\accounts_data_%USERNAME%.data" /Y >nul
    echo User accounts data file created successfully.
    echo.
)

REM Check if the current user's accounts data file is empty and fix it
for %%A in ("data\accounts_data_%USERNAME%.data") do (
    if %%~zA==0 (
        echo Warning: User accounts data file is empty, copying from Admin data...
        copy "data\accounts_data_Admin.data" "data\accounts_data_%USERNAME%.data" /Y >nul
        echo User accounts data file fixed successfully.
        echo.
    )
)

REM Check if server data file exists for current user
if not exist "data\server_data_%USERNAME%.data" (
    echo Creating server data file for user %USERNAME%...
    copy "data\server_data_Admin.data" "data\server_data_%USERNAME%.data" /Y >nul
    echo Server data file created successfully.
    echo.
)

REM Check if the current user's server data file is empty and fix it
for %%A in ("data\server_data_%USERNAME%.data") do (
    if %%~zA==0 (
        echo Warning: User server data file is empty, copying from Admin data...
        copy "data\server_data_Admin.data" "data\server_data_%USERNAME%.data" /Y >nul
        echo User server data file fixed successfully.
        echo.
    )
)

echo All server files verified successfully!
echo.

echo ========================================
echo    Starting Login Server
echo ========================================
echo.
echo Starting login server with parameters: true false
echo.

REM Start login server in background
start "Hero-Scape Login Server" cmd /c "java -XX:-OmitStackTraceInFastThrow -server -cp bin;data/libs/netty-3.7.0.Final.jar;data/libs/FileStore.jar;data/libs/minifs_v1.jar; com.rs.LoginLauncher true false"

REM Wait a moment for login server to start
timeout /t 3 /nobreak >nul

echo ========================================
echo    Starting Game Server
echo ========================================
echo.
echo Starting game server with parameters: 1 true false false false
echo.

REM Start game server in background
start "Hero-Scape Game Server" cmd /c "java -XX:-OmitStackTraceInFastThrow -server -Xms2048m -Xmx4096m -cp bin;data/libs/*; com.rs.GameLauncher 1 true false false false"

echo.
echo ========================================
echo    Server Startup Complete
echo ========================================
echo.
echo Both login and game servers are now running!
echo.
echo Login Server: Running on port 43594
echo Game Server: Running on port 43593
echo.
echo To stop the servers, close the respective command windows
echo or use the shutdown commands in the login server console.
echo.
pause 