@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
title SalesApp APK Builder
color 0B
echo +------------------------------------------+
echo |  销售记录统计 - 一键构建 APK             |
echo +------------------------------------------+
echo.

:: ============ 1. Node.js ============
echo [1/4] 检查 Node.js...
where node >nul 2>&1
if %errorlevel% neq 0 (
  echo  - Node.js 未安装，尝试自动安装...
  winget install OpenJS.NodeJS.LTS --silent --accept-package-agreements >nul 2>&1
  if %errorlevel% neq 0 (
    echo  - 自动安装失败，请手动下载: https://nodejs.org/
    start https://nodejs.org/
    pause
    exit /b 1
  )
  set PATH=%PATH%;C:\Program Files\nodejs\;C:\Program Files (x86)\nodejs\
)
call node --version
echo [OK] Node.js 已就绪

:: ============ 2. Java ============
echo [2/4] 检查 Java JDK...
where java >nul 2>&1
if %errorlevel% neq 0 (
  echo  - Java 未安装，尝试自动安装...
  winget install EclipseAdoptium.Temurin.17.JDK --silent --accept-package-agreements >nul 2>&1
  if %errorlevel% neq 0 (
    echo  - 自动安装失败，请手动下载: https://adoptium.net/
    start https://adoptium.net/
    pause
    exit /b 1
  )
)
call java -version
echo [OK] Java JDK 已就绪

:: ============ 3. 进入目录 ============
cd /d %~dp0
echo [OK] 工作目录: %CD%

:: ============ 4. 构建 APK ============
echo [3/4] 正在下载 PWABuilder CLI（约50MB，2-5分钟）...
echo.

:: 方法A: npx 直接运行
echo  - 正在构建，请稍候...
npx @pwabuilder/cli package android --sign
if !errorlevel! equ 0 goto FOUND_APK

:: 方法B: 全局安装后运行
echo  - 方法A失败，尝试全局安装...
npm install -g @pwabuilder/cli
pwabuilder package android --sign
if !errorlevel! equ 0 goto FOUND_APK

goto FAILED

:FOUND_APK
echo [4/4] 查找 APK...
set APK_FILE=
for /r %%i in (*.apk) do (
  if not defined APK_FILE set APK_FILE=%%i
)
if defined APK_FILE (
  echo +------------------------------------------+
  echo [成功] APK 已生成!
  echo 文件位置: !APK_FILE!
  echo +------------------------------------------+
  copy /y "!APK_FILE!" "." >nul
  echo 已复制到当前目录
) else (
  echo [提示] APK 已生成，请搜索 .apk 文件
)
echo.
echo 将 APK 传到手机安装即可使用！
pause
goto END

:FAILED
echo +------------------------------------------+
echo [失败] APK 构建出错
echo 可能原因: 网络异常 / Java缺失 / 防火墙阻止
echo +------------------------------------------+
echo.
echo === 零安装替代方案: GitHub Actions ===
echo 1. https://github.com/signup 注册
echo 2. + -> New repository -> 填名字 -> Create
echo 3. Upload files -> 拖入全部文件 -> Commit
echo 4. Actions -> Build APK -> Run workflow
echo 5. 3分钟后下载 APK
pause

:END