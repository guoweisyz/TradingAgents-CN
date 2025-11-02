@echo off
chcp 65001 >nul
title 智能投资平台 - 启动脚本

echo =========================================
echo   智能投资平台 - 启动脚本
echo =========================================
echo.

:: 检查Python
python --version >nul 2>&1
if errorlevel 1 (
    echo [错误] 未找到Python
    pause
    exit /b 1
)

:: 检查Node.js
node --version >nul 2>&1
if errorlevel 1 (
    echo [错误] 未找到Node.js
    pause
    exit /b 1
)

echo [✓] 环境检查通过
echo.

:: 启动后端
echo [1/2] 启动后端服务...
cd backend
start "后端服务" cmd /k "python main.py"
echo [✓] 后端服务已启动
echo   API地址: http://localhost:8000
echo   API文档: http://localhost:8000/docs
echo.

:: 等待后端启动
timeout /t 3 /nobreak >nul

:: 启动前端
echo [2/2] 启动前端应用...
cd ..\frontend

:: 检查是否已安装依赖
if not exist "node_modules\" (
    echo [提示] 首次运行，正在安装依赖...
    call npm install
)

start "前端应用" cmd /k "npm run dev"
echo [✓] 前端应用已启动
echo   前端地址: http://localhost:3000
echo.

echo =========================================
echo   所有服务已成功启动！
echo =========================================
echo.
echo 访问地址:
echo   🌐 前端应用: http://localhost:3000
echo   🔌 后端API:  http://localhost:8000
echo   📚 API文档:  http://localhost:8000/docs
echo.
echo 提示: 可以关闭此窗口，服务将在后台运行
echo.
pause
