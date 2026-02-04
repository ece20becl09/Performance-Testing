@echo off
REM JMeter Application Health Check Script
REM This script checks if an application is running on localhost:8080 using JMeter

setlocal enabledelayedexpansion

set JAVA_HOME=d:\Performanxe Testing Praticse\jdk-11.0.1
set PATH=%JAVA_HOME%\bin;%PATH%
set JMETER_HOME=d:\Performanxe Testing Praticse\apache-jmeter-5.6.3
set WORKDIR=d:\Performanxe Testing Praticse

echo.
echo ========================================
echo  JMeter Application Status Checker
echo ========================================
echo.
echo Testing Application: localhost:8080
echo.

REM Test 1: Check if port is accessible
echo Step 1: Checking connectivity...
powershell -NoProfile -Command "try { $resp = Invoke-WebRequest -Uri 'http://localhost:8080/' -TimeoutSec 5 -UseBasicParsing -ErrorAction Stop; Write-Host 'SUCCESS: Application is running!' -ForegroundColor Green; Write-Host 'Status Code: ' $resp.StatusCode -ForegroundColor Green; exit 0 } catch { Write-Host 'FAILED: Application is NOT running!' -ForegroundColor Red; Write-Host 'Error: ' $_.Exception.Message -ForegroundColor Red; exit 1 }" 

if errorlevel 1 (
    echo.
    echo ========================================
    echo Application is NOT running on port 8080
    echo ========================================
    echo.
    echo Please start your application on port 8080 and try again.
    echo.
    pause
    exit /b 1
)

echo.
echo Application is RUNNING - Running JMeter test...
echo.

REM Create a minimal JMeter test
echo Step 2: Creating JMeter test plan...
(
echo ^<?xml version="1.0" encoding="UTF-8"?^>
echo ^<jmeterTestPlan version="1.2" properties="5.0" jmeter="5.6.3"^>
echo   ^<hashTree^>
echo     ^<TestPlan guiclass="TestPlanGui" testclass="TestPlan" testname="App Check" enabled="true"^>
echo       ^<elementProp name="TestPlan.user_defined_variables" elementType="Arguments" guiclass="ArgumentsPanel" testclass="Arguments" testname="User Defined Variables" enabled="true"^>
echo         ^<collectionProp name="Arguments.arguments"/^>
echo       ^</elementProp^>
echo       ^<boolProp name="TestPlan.functional_mode"^>false^</boolProp^>
echo       ^<hashTree^>
echo         ^<ThreadGroup guiclass="ThreadGroupGui" testclass="ThreadGroup" testname="TG" enabled="true"^>
echo           ^<elementProp name="ThreadGroup.main_controller" elementType="LoopController" guiclass="LoopControlPanel" testclass="LoopController" testname="Loop Controller" enabled="true"^>
echo             ^<boolProp name="LoopController.continue_forever"^>false^</boolProp^>
echo             ^<stringProp name="LoopController.loops"^>1^</stringProp^>
echo           ^</elementProp^>
echo           ^<stringProp name="ThreadGroup.num_threads"^>1^</stringProp^>
echo           ^<stringProp name="ThreadGroup.ramp_time"^>1^</stringProp^>
echo           ^<boolProp name="ThreadGroup.scheduler"^>false^</boolProp^>
echo           ^<hashTree^>
echo             ^<HTTPSamplerProxy guiclass="HttpTestSampleGui" testclass="HTTPSamplerProxy" testname="GET /" enabled="true"^>
echo               ^<elementProp name="HTTPsampler.Arguments" elementType="Arguments" guiclass="HTTPArgumentsPanel" testclass="Arguments" testname="User Defined Variables" enabled="true"^>
echo                 ^<collectionProp name="Arguments.arguments"/^>
echo               ^</elementProp^>
echo               ^<stringProp name="HTTPSampler.domain"^>localhost^</stringProp^>
echo               ^<stringProp name="HTTPSampler.port"^>8080^</stringProp^>
echo               ^<stringProp name="HTTPSampler.protocol"^>http^</stringProp^>
echo               ^<stringProp name="HTTPSampler.path"^>/^</stringProp^>
echo               ^<stringProp name="HTTPSampler.method"^>GET^</stringProp^>
echo             ^</HTTPSamplerProxy^>
echo             ^<hashTree/^>
echo           ^</hashTree^>
echo         ^</ThreadGroup^>
echo         ^<hashTree/^>
echo       ^</hashTree^>
echo     ^</TestPlan^>
echo     ^<hashTree/^>
echo   ^</hashTree^>
echo ^</jmeterTestPlan^>
) > "%WORKDIR%\app_test.jmx"

echo Test plan created: app_test.jmx
echo.

REM Run JMeter test
echo Step 3: Running JMeter test in non-GUI mode...
call "%JMETER_HOME%\bin\jmeter.bat" -n -t "%WORKDIR%\app_test.jmx" -l "%WORKDIR%\results.jtl" -j "%WORKDIR%\jmeter_run.log"

if errorlevel 1 (
    echo.
    echo JMeter test encountered an error.
    goto :error
)

echo.
echo ========================================
echo SUCCESS: Test completed!
echo ========================================
echo Results: %WORKDIR%\results.jtl
echo Log: %WORKDIR%\jmeter_run.log
echo.
pause
exit /b 0

:error
echo.
echo ========================================
echo ERROR: JMeter test failed
echo ========================================
echo Check the log for details: %WORKDIR%\jmeter_run.log
echo.
pause
exit /b 1
