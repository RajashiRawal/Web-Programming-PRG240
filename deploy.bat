@echo off

call mvn clean package
if %ERRORLEVEL% neq 0 (
    echo Build failed!
    pause
    exit /b 1
)

copy /Y "target\SpringMvcHelloWorld-1.0-SNAPSHOT.war" "apache-tomcat-10.1.52\webapps\SpringMvcHelloWorld.war"

call "apache-tomcat-10.1.52\bin\catalina.bat" run
