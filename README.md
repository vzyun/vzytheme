# vzytheme – 蓝色科技风 + 魔方财务用户中心主题

> **A modern, blue‑tech, cube‑inspired theme for the **智简魔方** 财务系统**.  It works as a **child‑theme** that inherits the official `default` theme, so you can upgrade the core system without losing custom styling.

## 🎨 Design Highlights
- **颜色**：深蓝、青蓝、极光蓝三层递进，配合金色数字点缀，营造高科技企业感。
- **魔方卡片**：每个业务模块（资产、账单、订单、个人信息）使用 1:1 正方形卡片 (`.cube‑tile`)，具备玻璃背景、轻微 3D 动效。
- **响应式**：桌面 3 列 → 平板 2 列 → 手机 1 列，保证在所有设备上都能保持良好可读性。
- **子主题机制**：只需要在 `theme.config` 中声明 `config‑parent‑theme:"default"`，当子主题缺失模板时会自动回退到父主题，实现安全升级。
- **语言文件**：内置 `language/zh-cn.php`，所有文字均可通过语言键值映射轻松本地化。
- **调试友好**：模板中加入 `{debug}`（正式发布前请删除），即可弹窗查看可用变量。

## 📁 Repository Structure
```
public/
└─ themes/
   └─ clientarea/
      └─ vzytheme/
         ├─ theme.config          # 子主题声明
         ├─ style.css             # 全局蓝色科技风样式
         ├─ header.tpl            # 统一页头（含导航）
         ├─ footer.tpl            # 页脚
         ├─ home.tpl              # 仪表盘首页
         ├─ assets.tpl            # 资产中心页面
         ├─ billing.tpl           # 账单中心页面
         ├─ orders.tpl            # 订单管理页面
         ├─ profile.tpl           # 个人中心页面
         └─ language/
            └─ zh-cn.php         # 中文语言键值
```

## 🚀 Installation & Activation
1. **Clone the repo** (or copy the `vzytheme` folder) into your Magic Cube server:
   ```bash
   git clone <repo‑url> vzytheme
   # or simply copy the folder into:
   cp -r vzytheme /public/themes/clientarea/
   ```
2. **Set the theme** in the admin panel → *系统 → 站点设置 → 前端主题* → 选择 **vzytheme** 并保存。
3. **Clear cache** (后台 → 缓存管理 → 清除模板缓存) 使新样式立即生效。
4. **Optional – Customize**
   - 修改 `style.css` 里的颜色变量或间距。
   - 在 `language/zh-cn.php` 增加/修改键值。
   - 若需覆盖其他页面，只在 `vzytheme/` 中创建对应的 `*.tpl`（路径与父主题保持一致）。

## 🛠️ Development Notes
- **子主题配置** (`theme.config`):
  ```json
  {
    "name": "vzytheme",
    "description": "蓝色科技风魔方财务用户中心主题",
    "author": "创世",
    "config-parent-theme": "default"
  }
  ```
- **变量获取**：在每个页面顶部使用 `{tagdata name="userInfo,setting,xxx" /}`，系统会自动注入对应数据。
- **页面调试**：在需要查看数据结构的模板加入 `{debug}`，刷新后会弹出变量面板。
- **自定义页面**：访问 `?page=yourpage` 将自动渲染 `yourpage.tpl`（放在主题根目录）。

## 📸 Screenshots (placeholders)
| 首页 | 资产中心 |
|------|----------|
| ![home](/static/screens/home.png) | ![assets](/static/screens/assets.png) |
| 账单中心 | 订单管理 |
| ![billing](/static/screens/billing.png) | ![orders](/static/screens/orders.png) |

> 请自行将实际截图放入 `public/static/screens/` 并更新路径。

## 🤝 Contributing
1. Fork this repository.
2. Create a feature branch (`git checkout -b feat/awesome`).
3. Commit your changes and submit a Pull Request.
4. Ensure the theme still works with the latest **智简魔方** 版本 (run `php think cache:clear`).

## 📜 License
MIT – feel free to use, modify, and share.

---
*Created with ❤️ by **创世** – your all‑round tech architect.*
