{tagdata name="userInfo,setting" /}
{include file="header.tpl"}
<div class="main-content">
  <h2 class="page-title">个人中心</h2>
  <section class="profile-section">
    <div class="profile-card">
      <img src="{$userInfo.avatar|default:'/static/default-avatar.png'}" alt="Avatar" class="avatar">
      <div class="info">
        <p><strong>用户名：</strong>{$userInfo.username}</p>
        <p><strong>邮箱：</strong>{$userInfo.email}</p>
        <p><strong>注册时间：</strong>{$userInfo.register_time|date_format:"Y-m-d"}</p>
        <p><strong>余额：</strong>¥ {$userInfo.balance|default:'0.00'}</p>
        <a href="/clientarea/profile/edit" class="btn">编辑资料</a>
      </div>
    </div>
  </section>
</div>
{include file="footer.tpl"}