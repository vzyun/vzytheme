# vzytheme – 完整独立版智简魔方财务用户中心主题

> **A complete, standalone theme for the智简魔方 (IDCsmart) 财务系统**.  It provides a modern blue‑tech UI, fully responsive design, and ready‑to‑use pages for login, registration, user dashboard, asset/billing management, support tickets, and more.

---

## 📖 Overview

`vzytheme` is a **standalone** theme (no parent theme dependency) that replaces the default MagicCube clientarea theme.  It ships with:

- **全套前端页面**：登录、注册、密码找回、用户中心、资产、账单、订单、服务详情、工单、系统日志等。
- **响应式布局**：桌面 3 列网格、平板 2 列、移动 1 列，自动适配所有设备。
- **蓝色科技风 UI**：深蓝、青蓝、极光蓝配色，玻璃卡片、轻微 3D 动效，企业级视觉体验。
- **多语言支持**：中文（简体/繁体）和英文语言包，页面文字通过 `{lang key='...'}` 调用。
- **安全强化**：页面统一注入 **Content‑Security‑Policy**，仅允许必要的 CDN 资源（Chart.js、GridStack、Iconfont）。
- **可自定义主题颜色**：系统设置页面提供配色、背景渐变实时预览与持久化（`/api/theme/custom.php`）。
- **可拖拽仪表盘**：基于 **GridStack** 的拖拽式 Dashboard，用户可以自由排列卡片。
- **完整的 API 存根**：提供 `/api/theme/custom.php`（保存/读取主题配置）和 `/api/finance/dashboard.php`（仪表盘示例数据）。

---

## 📦 Features

| 功能 | 说明 |
|------|------|
| **完整页面** | `login.tpl`, `register.tpl`, `pwreset.tpl`, `details.tpl`, `billing.tpl`, `orders.tpl`, `servicedetail.tpl`, `supporttickets.tpl`, `systemlog.tpl` 等，几乎覆盖了财务系统所有前端入口。 |
| **蓝色科技风 UI** | CSS 变量 `--color-primary`, `--color-primary-accent` 等，可在系统设置页面实时修改。 |
| **暗/亮模式** | 通过页面右上角按钮切换，偏好保存在 `localStorage`（后期可持久化至数据库）。 |
| **移动抽屉导航** | 移动端自动隐藏顶部导航，提供侧滑抽屉菜单，兼容手机和平板。 |
| **多语言** | `language/chinese.php`, `language/chinese_tw.php`, `language/english.php`，使用 `{lang key='...'}` 调用。 |
| **主题设置** | `settings.tpl` 提供配色、背景渐变的表单，提交后调用 `/api/theme/custom.php` 保存。 |
| **拖拽仪表盘** | `dashboard.tpl` + `dashboard.js` 实现 GridStack 拖拽布局，布局保存在 `localStorage`。 |
| **安全 CSP** | `footer.tpl` 注入 Content‑Security‑Policy，限制资源来源。 |
| **组件化卡片** | `components/cube-card.tpl` 为通用卡片组件，方便在页面中复用。 |

---

## 🚀 Installation & Activation

1. **复制主题目录**
   ```bash
   # 假设您已经在服务器的根目录下（/www/wwwroot/api.vzyun.com）
   cp -r /root/.openclaw/agents/chuangshi/workspace/public/themes/clientarea/vzytheme /public/themes/clientarea/
   ```
2. **后台切换主题**
   - 登录魔方后台 → *系统 → 前端主题* → 选择 **vzytheme** → 保存。
3. **清理缓存**
   - 后台 → *缓存管理* → 清除模板缓存，使新模板立即生效。
4. **访问页面**
   - 登录页面：`/clientarea/login`
   - 注册页面：`/clientarea/register`
   - 用户中心主页（Dashboard）：`/clientarea/dashboard`
   - 其它业务页面均可直接访问相应路径（例如 `/clientarea/billing`、`/clientarea/orders`、`/clientarea/servicedetail` 等）。

---

## ⚙️ Customization

### 1️⃣ 颜色 & 背景
- **系统设置页面** (`/clientarea/settings`) 已提供配色表单。提交会调用 `/api/theme/custom.php` 保存到 `public/storage/theme_custom.json`，并立即通过 CSS 变量更新页面。
- 如需在代码层面直接修改默认配色，可编辑 `style.css` 中的变量：
  ```css
  --color-primary: #0A1F44;      /* 主色 */
  --color-primary-accent: #3A8DFF; /* 强调色 */
  --bg-start: #0A1F44;           /* 背景渐变起点 */
  --bg-end: #001F5B;             /* 背景渐变终点 */
  ```

### 2️⃣ 多语言
- 新增/修改语言键值：编辑对应的语言文件 `language/chinese.php`, `language/chinese_tw.php`, `language/english.php`。键名统一使用 `snake_case`，如 `dashboard`, `total_asset`。
- 在模板中使用：`{lang key='dashboard'}`。

### 3️⃣ 仪表盘布局
- **拖拽**：在 Dashboard 页面拖动卡片后，布局会自动保存到 `localStorage`（`vzytheme-dashboard-layout`）。
- 如需持久化至后端，只需把 `dashboard.js` 中的 `localStorage` 读取/写入改为调用 API（例如 `/api/dashboard/layout.php`）。

### 4️⃣ 组件复用
- 通过 `{include file="components/cube-card.tpl"}` 可以快速生成统一风格的卡片，只需在 `assign` 中提供 `title`, `value`, `tag` 等变量。

---

## 📁 Directory Structure

```
public/
├─ themes/
│  └─ clientarea/
│     └─ vzytheme/                # 本主题根目录
│        ├─ theme.config          # 主题声明（独立版）
│        ├─ theme.jpg            # 预览图（可在后台查看）
│        ├─ style.css            # 主样式文件（CSS 变量、暗/亮模式、移动抽屉）
│        ├─ header.tpl           # 顶部导航 + 主题切换 + 移动抽屉
│        ├─ footer.tpl           # CSP + 资源引入（Chart.js, GridStack, Iconfont）
│        ├─ login.tpl            # 登录表单页面
│        ├─ register.tpl          # 注册页面
│        ├─ pwreset.tpl          # 找回密码页面
│        ├─ details.tpl          # 用户资料页
│        ├─ billing.tpl          # 账单列表页
│        ├─ orders.tpl           # 订单管理页
│        ├─ servicedetail.tpl   # 产品/服务详情页（多种子模板）
│        ├─ supporttickets.tpl   # 工单列表页
│        ├─ systemlog.tpl        # 系统日志页面
│        ├─ settings.tpl         # 主题自定义设置（配色、背景）
│        ├─ dashboard.tpl        # 可拖拽仪表盘页面
│        ├─ language/
│        │   ├─ chinese.php      # 简体中文
│        │   ├─ chinese_tw.php   # 繁体中文
│        │   └─ english.php      # 英文
│        ├─ components/
│        │   └─ cube-card.tpl    # 通用卡片组件
│        └─ includes/            # 复用的子模板（如 menu、header、footer 等）
└─ api/
   ├─ theme/
   │   └─ custom.php          # 保存/读取主题配置（JSON）
   └─ finance/
       └─ dashboard.php       # 仪表盘示例数据（总资产、待付款、收入等）
```

---

## 🛠️ Development

- **本地调试**：复制主题后，直接在浏览器访问对应路径即可看到效果。若需要热刷新，可在本地开启 PHP 内置服务器或使用 `openclaw serve`。
- **编译 / 打包**：所有前端资源均为纯 HTML/CSS/JS，无需额外编译。若需要压缩 CSS/JS，可自行使用 `uglifycss`、`uglifyjs`。
- **贡献**：Fork 本仓库，提交 Pull Request；请保持 `theme.config` 中的 `version` 递增。

---

## 📄 License

`vzytheme` 采用 **MIT License**，您可以自由使用、修改、分发。详情请查看仓库根目录的 `LICENSE` 文件（若不存在，请自行添加）。

---

## 📢 Contact & Support

- **作者**：创世（🚀）
- **联系方式**：在 GitHub Issue 中提交问题或直接联系仓库所有者。
- **文档**：如需更细节的模板变量说明，请查看 `docs/`（若后续补充）或参考智简魔方官方开发文档。

祝您使用愉快！
