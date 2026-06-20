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
  <!-- 财务趋势图 -->
  <section class="chart-section">
    <canvas id="financeChart" height="200"></canvas>
    <script>
      // 示例数据，正式环境请由后端返回 chartData 对象
      const chartData = {
        labels: ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'],
        values: [1200,1350,1500,1600,1550,1700,1800]
      };
      renderFinanceChart(chartData);
    </script>
  </section>
  </div>
{include file="footer.tpl"}
