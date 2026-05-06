@echo off
chcp 65001 >nul
echo 正在配置 RK3506 ADB 环境...

mkdir "%USERPROFILE%\.android" 2>nul
echo 0x2207 > "%USERPROFILE%\.android\adb_usb.ini"

:: 使用脚本所在目录下的 adb.exe（相对路径，无需修改）
"%~dp0adb.exe" kill-server 2>nul
"%~dp0adb.exe" start-server

echo.
echo 配置完成，设备列表：
"%~dp0adb.exe" devices
echo.
pause