#!/bin/bash

echo "========================================="
echo "  智能投资平台 - 启动脚本"
echo "========================================="

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 检查Python
if ! command -v python3 &> /dev/null; then
    echo -e "${RED}错误: 未找到Python3${NC}"
    exit 1
fi

# 检查Node.js
if ! command -v node &> /dev/null; then
    echo -e "${RED}错误: 未找到Node.js${NC}"
    exit 1
fi

echo -e "${GREEN}✓ 环境检查通过${NC}\n"

# 启动后端
echo -e "${YELLOW}[1/2] 启动后端服务...${NC}"
cd backend
python3 main.py &
BACKEND_PID=$!
echo -e "${GREEN}✓ 后端服务已启动 (PID: $BACKEND_PID)${NC}"
echo -e "  API地址: http://localhost:8000"
echo -e "  API文档: http://localhost:8000/docs\n"

# 等待后端启动
sleep 3

# 启动前端
echo -e "${YELLOW}[2/2] 启动前端应用...${NC}"
cd ../frontend

# 检查是否已安装依赖
if [ ! -d "node_modules" ]; then
    echo -e "${YELLOW}首次运行，正在安装依赖...${NC}"
    npm install
fi

npm run dev &
FRONTEND_PID=$!
echo -e "${GREEN}✓ 前端应用已启动 (PID: $FRONTEND_PID)${NC}"
echo -e "  前端地址: http://localhost:3000\n"

echo -e "${GREEN}========================================="
echo -e "  所有服务已成功启动！"
echo -e "=========================================${NC}"
echo ""
echo -e "访问地址:"
echo -e "  🌐 前端应用: ${GREEN}http://localhost:3000${NC}"
echo -e "  🔌 后端API:  ${GREEN}http://localhost:8000${NC}"
echo -e "  📚 API文档:  ${GREEN}http://localhost:8000/docs${NC}"
echo ""
echo -e "停止服务: 按 ${RED}Ctrl+C${NC}"
echo ""

# 等待用户中断
trap "kill $BACKEND_PID $FRONTEND_PID; exit" INT TERM

# 保持脚本运行
wait
