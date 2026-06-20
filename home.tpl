{tagdata name="userInfo,setting,finance" /}
{include file="header.tpl"}
<div class="main-content">
  <section class="grid">
    <article class="cube-tile">
      <div class="title">总资产</div>
      <div class="value">¥ {$finance.total|default:'0.00'}</div>
      <div class="tag">+{$finance.growth|default:'0%'} 今日</div>
    </article>
    <article class="cube-tile">
      <div class="title">待付款</div>
      <div class="value">¥ {$finance.pending|default:'0.00'}</div>
      <div class="tag">{$finance.pending_count|default:'0'} 笔</div>
    </article>
    <article class="cube-tile">
      <div class="title">本月收入</div>
      <div class="value">¥ {$finance.month_income|default:'0.00'}</div>
      <div class="tag">↑ {$finance.month_growth|default:'0%'} 环比</div>
    </article>
  </section>
</div>
{include file="footer.tpl"}