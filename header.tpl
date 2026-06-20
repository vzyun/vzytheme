<!-- vzytheme header -->
<link rel="stylesheet" href="style.css">
<!-- Iconfont CDN for mobile menu icon -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@icon-park/iconpark-icons@1.0.0/css/iconfont.css">
<!-- GridStack CSS for draggable widgets (v2) -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/gridstack@8.2.5/dist/gridstack.min.css" />
<!-- GridStack JS -->
<script src="https://cdn.jsdelivr.net/npm/gridstack@8.2.5/dist/gridstack-all.min.js"></script>
<header class="site-header">
  <div class="logo">
    <a href="/clientarea/home"><img src="/static/logo-white.png" alt="Logo" height="40"></a>
  </div>
  <nav class="nav">
    <a href="/clientarea/home">首页</a>
    <a href="/clientarea/assets">资产</a>
    <a href="/clientarea/billing">账单</a>
    <a href="/clientarea/orders">订单</a>
    <a href="/clientarea/profile">个人中心</a>
    <a href="/clientarea/settings">系统设置</a>
  </nav>
  <div class="user-info">
    {$userInfo.username}
    <a href="/clientarea/logout" class="logout">退出</a>
    <!-- Theme toggle button -->
    <button id="themeToggle" class="theme-toggle" title="切换明暗模式">🌙</button>
    <!-- Mobile nav toggle -->
    <button id="mobileNavToggle" class="mobile-nav-toggle" title="导航菜单"><i class="iconfont icon-menu"></i></button>
  </div>
</header>

<!-- Mobile navigation drawer (initially hidden) -->
<aside id="mobileDrawer" class="mobile-drawer">
  <nav class="mobile-nav">
    <a href="/clientarea/home">首页</a>
    <a href="/clientarea/assets">资产</a>
    <a href="/clientarea/billing">账单</a>
    <a href="/clientarea/orders">订单</a>
    <a href="/clientarea/profile">个人中心</a>
    <a href="/clientarea/logout" class="logout">退出</a>
  </nav>
</aside>
