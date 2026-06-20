{tagdata name="userInfo,setting,assets" /}
{include file="header.tpl"}
<div class="main-content">
  <h2 class="page-title">资产中心</h2>
  <section class="grid">
    <!-- 示例资产卡片，循环渲染 -->
    {foreach $assets as $item}
    <article class="cube-tile">
      <div class="title">{$item.name}</div>
      <div class="value">¥ {$item.amount|default:'0.00'}</div>
      <div class="tag">{$item.type}</div>
    </article>
    {/foreach}
    {if empty($assets)}
    <p class="empty-state">暂无资产记录。</p>
    {/if}
  </section>
</div>
{include file="footer.tpl"}