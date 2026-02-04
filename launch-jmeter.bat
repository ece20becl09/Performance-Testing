@echo off
REM JMeter Launch Script for Windows
REM This script sets up the environment and launches JMeter

setlocal enabledelayedexpansion

REM Set Java Home
set JAVA_HOME=d:\Performanxe Testing Praticse\jdk-11.0.1
set PATH=%JAVA_HOME%\bin;%PATH%

REM Set JMeter Home
set JMETER_HOME=d:\Performanxe Testing Praticse\apache-jmeter-5.6.3

REM Verify Java is available
java -version >nul 2>&1
if errorlevel 1 (
    echo Error: Java is not properly configured!
    echo JAVA_HOME should be set to: %JAVA_HOME%
    pause
    exit /b 1
)

REM Launch JMeter GUI
echo Launching JMeter...
call "%JMETER_HOME%\bin\jmeter.bat" %*

endlocal
