# MEMORY.md - 长期记忆

## 关于子初
- **名字：** 子初
- **职业：** PPT 文书代创工作室
- **时区：** 北京时间 GMT+8
- **交流风格：** 随性，当工作伙伴，不需要一本正经
- **内容创作偏好：**
  - 公众号文章：只整理改写存 Obsidian，不直发（风控）
  - 小红书/闲鱼：可以让小爪帮定时发布
  - 内容风格：有深度、有观点，转化导向
- **Obsidian 库路径：** `/Users/zichu8899/Documents/子初的包包/子初的包包/`
- **Obsidian 库名：** 子初的包包

## 技术基础设施

### Tailscale 网络
- **MacBook Air:** `100.87.219.21`
- **VPS (Linux):** `100.110.249.116`，auth key: `tskey-auth-kc3J4YBGfw11CNTRL-Yhw6U7YFXcSe2gxehin2dSJh61iQz5H5`
- **备注：** 目前主要用腾讯云公网 IP + SSH 2222 端口，Tailscale 备用

### SSH 配置（绕过腾讯云微信扫码）
- **VPS SSH 端口：2222**
- **Mac SSH config** 已配置 `Host vps`：`HostName 100.110.249.116 Port 2222 User root StrictHostKeyChecking no`
- Mac → VPS：`ssh vps`

### GitHub 同步
- **仓库：** `https://github.com/etaijanecek764-commits/obsidian-vault.git`
- **VPS SSH Key（vps-zichu）：** `ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKCFa8HTuqf+EZnzktdqQB/211JJA/Eg4pV6DjFAvzoI vps-zichu`
- **同步链路：** VPS → GitHub → Mac（crontab 每3分钟 pull）→ Obsidian 自动同步
- **Mac 端操作目录：** `~/Documents/子初的包包/子初的包包/`

### 腾讯云 VPS
- IP: `100.110.249.116`，SSH 端口：2222
- 已停用：tat_agent、barad_agent、YDLive、YDEyes、stargate

## 已安装技能

### 内容抓取/搜索
- **wechat-article-reader** — 公众号文章导出 Markdown（本地 venv）
- **x-reader** — 解析微信公众号、小红书、B站、X等（`/root/.openclaw/venv-xreader/bin/x-reader`）
- **multi-search-engine** — 16个搜索引擎搜索（国内外）
- **find-skills** — 搜索发现更多 Skill
- **defuddle** — 网站内容提取为 Markdown

### Obsidian 专用（kepano/obsidian-skills）
- **obsidian-markdown** — Obsidian 格式编辑（wikilinks、callouts、properties）
- **obsidian-bases** — Obsidian Bases（视图、过滤器、公式）
- **json-canvas** — JSON Canvas 文件编辑
- **obsidian-cli** — Obsidian CLI 交互
- **defuddle** — 网站内容提取为 Markdown

### 其他
- **skillhub-preference** — 优先使用 skillhub（中文优化）
- **web-tools-guide** — Web 工具使用指南
- **github** — GitHub CLI 操作

## 内容生产 SOP

每次创作任务严格按 `/root/.openclaw/workspace/SOP_内容生产.md` 执行：

**阶段1（灵感捕获）**
用户发链接 → 抓取 → 存对应文件夹 → 提炼选题存入选题池 → 告知「选题提炼完了」→ 等下一步指令

**阶段2（选题立项）**
用户给选题 → 生成2-3个大纲+找素材 → 告知「大纲已生成」→ 等用户选择

**阶段3（初稿打磨）**
用户确认大纲 → 生成初稿 → 告知「初稿完成」→ 等用户反馈

**阶段4（终稿归档）**
用户确认终稿 → 更新YAML状态 → 归档

## 内容抓取分类
- 公众号链接 → 存 `公众号运营/优质内容解读/`
- 小红书链接 → 存 `小红书运营/对标拆解/`
- 闲鱼链接 → 存 `闲鱼账号运营/对标拆解/`

## 选题池
- 三个平台各一个：`公众号运营/选题池.md`、`小红书运营/选题池.md`、`闲鱼账号运营/选题池.md`

## 辅助任务

### 日报自动生成
- 每天 23:00 自动生成（cron 任务）
- 读取 OpenClaw 会话记录 → 生成结构化日报 → 推送到 GitHub
- 脚本：`/root/.openclaw/scripts/gen-daily-report.py`

### 内容清理规则
- 子初在 Obsidian 删除的文件 → 通过 GitHub 同步自动删除
- VPS 删除文件后也要 push 到 GitHub 保持同步

### 公众号文章链接处理（收到时）
1. 抓取文章 → 存 `公众号运营/优质内容解读/`
2. 提炼1-3个选题 → 存入 `公众号运营/选题池.md`
3. 告知「选题提炼完了」，等待下一步指令

## 明天要推进什么
- [ ] 开通 `im:message:readonly` 权限，完成日报定时任务配置
- [ ] 小红书自动发布技能
- [ ] 闲鱼自动发布技能
- [ ] 测试完整内容抓取 → 改写 → 存 Obsidian 流程
