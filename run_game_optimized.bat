@echo off
echo ========================================
echo Hero-Scape Server - Optimized Launcher
echo ========================================
echo.

REM Check if compiled classes exist
if not exist "bin\com\rs\GameLauncher.class" (
    echo ERROR: Server not compiled. Run compile_optimized.bat first.
    pause
    exit /b 1
)

REM Check for required data files
if not exist "data\cache\main_file_cache.dat2" (
    echo ERROR: Cache files not found in data\cache\
    echo Please ensure all cache files are present
    pause
    exit /b 1
)

if not exist "data\libs\FileStore.jar" (
    echo ERROR: FileStore.jar not found in data\libs\
    echo Please ensure all library files are present
    pause
    exit /b 1
)

REM Set optimized JVM parameters for server
set JAVA_OPTS=-XX:+UseG1GC -XX:MaxGCPauseMillis=200 -XX:+UseStringDeduplication
set JAVA_OPTS=%JAVA_OPTS% -XX:+OptimizeStringConcat -XX:+UseCompressedOops
set JAVA_OPTS=%JAVA_OPTS% -XX:+UseCompressedClassPointers -XX:+TieredCompilation
set JAVA_OPTS=%JAVA_OPTS% -XX:TieredStopAtLevel=1 -XX:+UseCondCardMark
set JAVA_OPTS=%JAVA_OPTS% -XX:+UseFastAccessorMethods -XX:+UseFastEmptyMethods
set JAVA_OPTS=%JAVA_OPTS% -XX:+UseFastJNIAccessors -XX:+UseFastEmptyMethods
set JAVA_OPTS=%JAVA_OPTS% -XX:+UseBiasedLocking -XX:+UseFastAccessorMethods
set JAVA_OPTS=%JAVA_OPTS% -XX:+UseFastEmptyMethods -XX:+UseFastAccessorMethods
set JAVA_OPTS=%JAVA_OPTS% -Djava.awt.headless=true -Dfile.encoding=UTF-8
set JAVA_OPTS=%JAVA_OPTS% -Dcom.sun.management.jmxremote
set JAVA_OPTS=%JAVA_OPTS% -Dcom.sun.management.jmxremote.port=9999
set JAVA_OPTS=%JAVA_OPTS% -Dcom.sun.management.jmxremote.authenticate=false
set JAVA_OPTS=%JAVA_OPTS% -Dcom.sun.management.jmxremote.ssl=false

REM Memory settings optimized for server
set MEMORY_OPTS=-Xms2048m -Xmx4096m -XX:NewRatio=2 -XX:SurvivorRatio=8
set MEMORY_OPTS=%MEMORY_OPTS% -XX:MaxMetaspaceSize=512m -XX:MetaspaceSize=256m
set MEMORY_OPTS=%MEMORY_OPTS% -XX:+UseLargePages -XX:+UseLargePagesInMetaspace

echo Starting optimized game server...
echo JVM Options: %JAVA_OPTS%
echo Memory Options: %MEMORY_OPTS%
echo Server Parameters: 1 false false false false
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
echo Starting game server with parameters: 1 false false false false
echo.

REM Start game server in background
start "Hero-Scape Game Server" cmd /c "java -XX:-OmitStackTraceInFastThrow -server -Xms2048m -Xmx4096m -cp bin;data/libs/*; com.rs.GameLauncher 1 false false false false"

echo.
echo Server terminated.
pause 