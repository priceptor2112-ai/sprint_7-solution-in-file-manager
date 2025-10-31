@echo off
chcp 65001 > nul
title Task Manager - Запуск

echo ================================
echo      Запуск Task Manager
echo ================================
echo.

:: Проверяем скомпилирован ли проект
if not exist "out" (
    echo ОШИБКА: Папка 'out' не найдена!
    echo Сначала запустите compile.bat
    pause
    exit /b 1
)

:: Проверяем существует ли главный класс
if not exist "out\Main.class" (
    echo ОШИБКА: Главный класс не найден!
    echo Сначала запустите compile.bat
    pause
    exit /b 1
)

echo Запускаем программу...
echo.
java -cp out Main

echo.
echo ================================
echo    Программа завершена
echo ================================
pause