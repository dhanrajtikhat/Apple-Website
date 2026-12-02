@REM ----------------------------------------------------------------------------
@REM Maven Wrapper for Windows
@REM ----------------------------------------------------------------------------
@echo off
setlocal

set "MVNW_REPOURL="
set "MVNW_VERBOSE=false"

set "BASEDIR=%~dp0"
@REM Remove trailing backslash to avoid quote-escaping issues ( ...\" )
if "%BASEDIR:~-1%"=="\" set "BASEDIR=%BASEDIR:~0,-1%"

if exist "%BASEDIR%\.mvn\wrapper\maven-wrapper.jar" goto JarPresent

set "WRAPPER_JAR=%BASEDIR%\.mvn\wrapper\maven-wrapper.jar"
set "PROPS_FILE=%BASEDIR%\.mvn\wrapper\maven-wrapper.properties"

if not exist "%PROPS_FILE%" (
  echo Missing "%PROPS_FILE%".
  exit /b 1
)

for /f "usebackq tokens=1,* delims==" %%A in ("%PROPS_FILE%") do (
  if "%%A"=="wrapperUrl" set "WRAPPER_URL=%%B"
)

if "%WRAPPER_URL%"=="" (
  echo Missing wrapperUrl in "%PROPS_FILE%".
  exit /b 1
)

echo Downloading Maven Wrapper jar...
powershell -NoProfile -Command ^
  "$ProgressPreference='SilentlyContinue';" ^
  "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12;" ^
  "Invoke-WebRequest -Uri '%WRAPPER_URL%' -OutFile '%WRAPPER_JAR%'" || exit /b 1

:JarPresent

set "JAVA_EXE=java"
if defined JAVA_HOME set "JAVA_EXE=%JAVA_HOME%\bin\java.exe"

"%JAVA_EXE%" -Dmaven.multiModuleProjectDirectory="%BASEDIR%" -classpath "%BASEDIR%\.mvn\wrapper\maven-wrapper.jar" org.apache.maven.wrapper.MavenWrapperMain %*
endlocal
