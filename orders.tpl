{tagdata name="userInfo,setting,orders" /}
{include file="header.tpl"}
<div class="main-content">
  <h2 class="page-title">订单管理</h2>
  <section class="grid">
    {foreach $orders as $order}
    <article class="cube-tile">
      <div class="title">订单 #{$order.id}</div>
      <div class="value">¥ {$order.amount|default:'0.00'}</div>
      <div class="tag">{$order.status}</div>
    </article>
    {/foreach}
    {if empty($orders)}
    <p class="empty-state">暂无订单记录。</p>
    {/if}
  </section>
</div>
{include file="footer.tpl"}