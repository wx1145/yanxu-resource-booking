# yanxu-resource-booking

研序 · 研发资源预约平台。供研发团队预约共享工位、调试区和设备，支持审核、规则查询与对话预约。

## 功能

- 成员：查询资源、提交预约、查看审核结果、取消待审核预约。
- 管理员：管理用户、研发空间和设备，审核预约。
- AI 助手：检索规则、查询资源，确认后提交预约。
- 预约校验：开放时间、时段冲突、设备归属和预约状态。

技术栈：Vue 3、Element Plus、FastAPI、SQLAlchemy、MySQL、LangGraph、Chroma。

## 启动

环境：Python、MySQL 8、Node.js 22.18+（22.x）或24.12+。

新建演示库，导入 `sql/resource_booking.sql`。脚本含删表语句，仅用于空库。种子账号已脱敏且不能登录，请注册自己的账号；需要管理员时，由数据库管理员将该账号的 `users.role` 设为 `admin`。

```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
Copy-Item .env.example .env
```

填写 `.env` 中的数据库、JWT 和 `LLM_*` 配置，然后启动：

```powershell
.\.venv\Scripts\python.exe -m uvicorn app.main:app --reload --port 8000
```

另开终端进入 `frontend`：

```powershell
npm ci
npm run dev
```

## 测试

13项后端测试、9个预约模拟场景及前端构建通过，覆盖预约状态、身份绑定、时段与设备归属校验。目前仅本人自测；仓库保留测试代码，不上传测试报告和运行记录。


