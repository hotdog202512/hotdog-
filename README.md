# hotdog-

单文件 A 股决策页。实时行情自动判定 S1/S2/S3 三档状态，附情绪分、底部信号与每日复盘，双击即开，零依赖。

所有 HTML、CSS 和 JavaScript 都在 `index.html` 中，无需构建工具，打开即可使用。

## 功能概览

- 打开页面自动抓取行情、自动判定状态并生成结果卡
- 导航分离：盘面页专注大盘与 A 股指数实时动态；信号页集中 S1/S2/S3 与底部信号
- 盘面：分时图、指数动态、每日复盘、指标表、要闻、题材与预判
- 情绪分由 `R`、`TRIN`、涨停家数自动计算，不再使用固定分数
- 要闻与明日预判支持本地编辑、保存和恢复默认
- 界面配色：设置面板、个股弹窗、搜索下拉、右键菜单与主界面玻璃层统一采用护眼暖白，深色模式下也不再变黑
- 账户中心：借鉴 iCloud 四页结构，提供账户概览、本地数据、数据恢复与设置入口
- 本地登录页：借鉴 iCloud 居中式布局，昵称仅保存在本机；未登录时点击头像或搜索“登录”进入
- 设置面板：个人信息、壁纸、主题、搜索引擎、消息通知、数据源等
- GitHub 公开 JSON 股票库：只读加载，无需 Token
- 顶部搜索：支持股票代码 / 名称、功能和卡片建议，回车执行；输入 6 位代码回车直接看盘
- 个股详情弹窗：点击个股卡片上的“分时”或“盘口”，查看大分时图与五档盘口
- 主页宫格：常用入口、截图风格卡片、常用应用快捷方式
- 鼠标右键菜单：添加图标、添加小组件、随机壁纸、下载壁纸、编辑主页、搜索图标
- 状态持久化使用 `localStorage`

## 快速开始

直接双击 `index.html` 即可运行。

本地开发推荐双击 `start-dev.bat`，或用 PowerShell 运行：

```powershell
.\start-dev.ps1
```

脚本会在 `4173` 端口启动静态服务器并打开浏览器。若服务已运行，会直接打开页面。

自定义端口：

```powershell
.\start-dev.ps1 -Port 8080
```

访问地址：

```text
http://127.0.0.1:4173/index.html
```

## 数据源

行情数据来自东方财富公开 JSONP 接口；分时大图使用 `trends2`，五档盘口使用腾讯行情脚本接口。GitHub 股票库默认使用：

```text
https://raw.githubusercontent.com/LSvKing/centipede/master/stock.json
```

数据源仅支持 `raw.githubusercontent.com` 域名下的 `.json` 文件，不需要 Token。

## 本地存储

主要 `localStorage` 键：

- `hotdog_settings_v1`：设置项
- `hotdog_editable_v1`：要闻与预判编辑内容
- `hotdog_gh_stocks_v1`：GitHub 股票库缓存
- `hotdog_result_v1`：自动生成结果缓存
- `hotdog_ws_tiles_v1`：主页卡片与工作区状态

## 开发指南

- 页面结构、样式和脚本集中在 `index.html`
- 样式区从 `<style>` 开始，交互脚本在页面底部 `<script>` 中
- 常用入口函数：
  - `refresh()`：拉取行情数据
  - `autoBoot()`：启动自动抓取与结果生成
  - `generateResult()`：生成结果卡
  - `score(d)`：计算情绪分
  - `wsRender()`：渲染主页宫格
  - `setOpen()` / `setApply()`：设置面板入口与状态应用
  - `ghLoad()`：加载 GitHub 公开 JSON 股票库
- 修改后可直接刷新页面验证，无需编译

## 参与开发

1. Fork 本仓库
2. 创建分支：`git checkout -b feature/your-change`
3. 修改 `index.html`
4. 提交：`git commit -m "Add your change"`
5. 推送分支并发起 Pull Request

请保持单文件结构，避免引入不必要的构建依赖。

## 免责声明

本项目仅用于信息展示与技术学习，不构成任何投资建议。
