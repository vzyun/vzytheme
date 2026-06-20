{tagdata name="userInfo,setting,billing" /}
{include file="header.tpl"}
<div class="main-content">
  <h2 class="page-title">账单中心</h2>
  <section class="grid">
    {foreach $billing as $bill}
    <article class="cube-tile">
      <div class="title">{$bill.title}</div>
      <div class="value">¥ {$bill.amount|default:'0.00'}</div>
      <div class="tag">{$bill.status}</div>
    </article>
    {/foreach}
    {if empty($billing)}
    <p class="empty-state">暂无账单记录。</p>
    {/if}
  </section>
</div>
{include file="footer.tpl"}