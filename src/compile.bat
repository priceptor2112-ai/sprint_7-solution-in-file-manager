@echo off
echo Компиляция проекта...
javac -d out src\model\*.java src\manager\*.java src\util\*.java Main.java
if %errorlevel% == 0 (
    echo Компиляция завершена успешно!
) else (
    echo Ошибка компиляции! Код ошибки: %errorlevel%
)
pause