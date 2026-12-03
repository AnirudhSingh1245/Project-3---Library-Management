@echo off
rmdir /s /q out build dist 2>nul
mkdir out build
javac -cp "lib/*" -d out Project3.java || goto :err
jar --create --file build\LibraryManager.jar -C out .
copy lib\*.jar build\ >nul
jpackage --type app-image --name LibraryManager --input build ^
  --main-jar LibraryManager.jar --main-class question.company.Project3 --dest dist || goto :err
echo.
echo DONE: dist\LibraryManager\LibraryManager.exe
goto :eof
:err
echo BUILD FAILED