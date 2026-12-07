@echo off
chcp 65001 >nul
set /p day=请输入第几天（1-30）:
if "%day%"=="" goto end
set "dir=day%day%"
if not exist "%dir%" mkdir "%dir%"
if not exist "%dir%\index.html" copy "day01\index.html" "%dir%\index.html" >nul
echo 已创建 %dir%，正在浏览器打开...
start "" "%dir%\index.html"
:end
pause