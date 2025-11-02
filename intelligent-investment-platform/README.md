# 智能投资平台

> 基于AI的智能投资决策系统，整合A股市场数据、财报与政策动态，为个人投资者提供精准投资建议

## 项目概述

本项目是基于[TradingAgents-CN](https://github.com/hsliuping/TradingAgents-CN)核心分析引擎构建的现代化Web应用，提供：

- 🤖 **AI智能分析**: 多智能体协作的深度股票分析
- 📊 **实时市场数据**: K线图表、技术指标、行情数据
- 📈 **财报可视化**: 资产负债表、利润表、现金流量表
- 📰 **资讯聚合**: 财经新闻、政策动态、行业分析
- 💡 **个性化建议**: 基于AI的投资策略和风险评估

## 技术栈

### 后端
- **FastAPI**: 现代化Python Web框架
- **Uvicorn**: ASGI服务器
- **TradingAgents-CN**: AI分析引擎
- **WebSocket**: 实时通信

### 前端
- **Vue 3**: 渐进式JavaScript框架
- **Vite**: 下一代前端构建工具
- **Element Plus**: Vue 3 UI组件库
- **ECharts**: 数据可视化图表库
- **Pinia**: Vue 3状态管理
- **Vue Router**: 路由管理

## 快速开始

### 前置要求

- Node.js >= 18.x
- Python >= 3.10
- npm 或 yarn
- TradingAgents-CN环境（位于项目根目录）

### 安装步骤

#### 1. 后端服务

```bash
cd backend

# 安装Python依赖
pip install -r requirements.txt

# 启动后端服务
python main.py

# 或使用uvicorn
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

后端API将运行在: http://localhost:8000

API文档:
- Swagger UI: http://localhost:8000/docs
- ReDoc: http://localhost:8000/redoc

#### 2. 前端应用

```bash
cd frontend

# 安装依赖
npm install

# 启动开发服务器
npm run dev
```

前端应用将运行在: http://localhost:3000

### 一键启动脚本

使用根目录的启动脚本可以同时启动前后端服务：

```bash
# Linux/Mac
./start.sh

# Windows
start.bat
```

## 项目结构

```
intelligent-investment-platform/
├── backend/                 # FastAPI后端服务
│   ├── main.py             # 主应用入口
│   ├── requirements.txt    # Python依赖
│   └── README.md          # 后端文档
├── frontend/               # Vue 3前端应用
│   ├── public/            # 静态资源
│   ├── src/
│   │   ├── assets/        # 样式和资源
│   │   ├── components/    # Vue组件
│   │   ├── views/         # 页面视图
│   │   ├── stores/        # Pinia状态管理
│   │   ├── router/        # 路由配置
│   │   ├── utils/         # 工具函数
│   │   ├── App.vue        # 根组件
│   │   └── main.js        # 入口文件
│   ├── index.html         # HTML模板
│   ├── package.json       # 项目配置
│   └── vite.config.js     # Vite配置
└── README.md              # 本文档
```

## 核心功能

### 1. 首页
- 股票快速搜索
- 市场指数概览
- 最新资讯展示
- 功能特性介绍

### 2. 市场行情
- 实时股票数据
- K线图表展示
- 技术指标分析
- 多时间周期切换

### 3. 智能分析
- 配置分析参数
- AI模型选择
- 实时分析进度
- 详细投资建议

### 4. 股票详情
- 综合数据展示
- 财务报表可视化
- AI投资建议
- 风险评估

### 5. 财经资讯
- 新闻聚合
- 政策动态
- 分类筛选
- 情绪分析

## API接口

### 股票分析
```
POST /api/analysis/stock
```

### 市场数据
```
POST /api/market/data
```

### 财务数据
```
GET /api/financial/{symbol}
```

### 新闻资讯
```
POST /api/news
```

### 政策更新
```
GET /api/policy/updates
```

### 投资建议
```
GET /api/recommendation/{symbol}
```

### WebSocket实时分析
```
WS /ws/analysis/{symbol}
```

详细的API文档请访问: http://localhost:8000/docs

## 配置说明

### 环境变量

后端服务会读取项目根目录的`.env`文件：

```env
# LLM API配置
GOOGLE_API_KEY=your_google_api_key
OPENAI_API_KEY=your_openai_api_key
DEEPSEEK_API_KEY=your_deepseek_api_key
QWEN_API_KEY=your_qwen_api_key

# 数据源配置
TUSHARE_TOKEN=your_tushare_token
FINNHUB_API_KEY=your_finnhub_key

# 数据库配置
MONGODB_URL=mongodb://localhost:27017/tradingagents
REDIS_URL=redis://localhost:6379
```

### 前端配置

修改`frontend/vite.config.js`中的代理设置：

```javascript
server: {
  proxy: {
    '/api': {
      target: 'http://localhost:8000',
      changeOrigin: true
    }
  }
}
```

## 开发指南

### 添加新的API端点

1. 在`backend/main.py`中定义路由和处理函数
2. 在`frontend/src/utils/api.js`中添加API调用方法
3. 在相应的Store中添加状态管理逻辑
4. 在组件中使用API和Store

### 添加新的页面

1. 在`frontend/src/views/`创建Vue组件
2. 在`frontend/src/router/index.js`添加路由配置
3. 在导航菜单中添加链接

### 自定义主题

修改`frontend/src/assets/styles/variables.scss`中的变量：

```scss
$primary-color: #409EFF;
$gradient-primary: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
```

## 部署

### Docker部署

```bash
# 构建镜像
docker build -t intelligent-investment-platform .

# 运行容器
docker run -p 8000:8000 -p 3000:3000 intelligent-investment-platform
```

### 生产环境

#### 后端
```bash
# 使用Gunicorn + Uvicorn
gunicorn -w 4 -k uvicorn.workers.UvicornWorker main:app --bind 0.0.0.0:8000
```

#### 前端
```bash
# 构建生产版本
npm run build

# 使用Nginx部署dist目录
```

## 性能优化

- ✅ API响应缓存
- ✅ 图表懒加载
- ✅ 路由懒加载
- ✅ 组件按需引入
- ✅ WebSocket实时推送
- ✅ 虚拟滚动（大数据列表）

## 安全性

- 🔒 API请求限流
- 🔒 CORS配置
- 🔒 输入验证
- 🔒 XSS防护
- 🔒 CSRF防护
- 🔒 HTTPS传输

## 浏览器支持

- Chrome >= 90
- Firefox >= 88
- Safari >= 14
- Edge >= 90

## 贡献指南

欢迎提交Issue和Pull Request！

1. Fork本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启Pull Request

## 许可证

本项目遵循 Apache 2.0 许可证

## 致谢

- [TradingAgents-CN](https://github.com/hsliuping/TradingAgents-CN) - 核心AI分析引擎
- [Vue.js](https://vuejs.org/) - 前端框架
- [Element Plus](https://element-plus.org/) - UI组件库
- [ECharts](https://echarts.apache.org/) - 数据可视化
- [FastAPI](https://fastapi.tiangolo.com/) - 后端框架

## 联系方式

- 项目主页: https://github.com/yourusername/intelligent-investment-platform
- Issue跟踪: https://github.com/yourusername/intelligent-investment-platform/issues

---

**免责声明**: 本系统提供的投资建议仅供参考，不构成投资决策依据。投资有风险，入市需谨慎。
