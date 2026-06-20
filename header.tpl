<!-- vzytheme header -->
<link rel="stylesheet" href="style.css">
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
  </nav>
  <div class="user-info">
    {$userInfo.username}
    <a href="/clientarea/logout" class="logout">退出</a>
  </div>
</header>