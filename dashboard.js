/* vzytheme - Dashboard (GridStack) */
function initDashboard() {
  const grid = GridStack.init({
    cellHeight: 150,
    verticalMargin: 10,
    animate: true
  }, '#dashboardGrid');

  // Load saved layout from localStorage (or fallback to default)
  const saved = localStorage.getItem('vzytheme-dashboard-layout');
  let layout = [];
  if (saved) {
    try { layout = JSON.parse(saved); } catch(e) {}
  }
  if (layout.length === 0) {
    // default widgets (3 widgets)
    layout = [
      {x:0, y:0, w:2, h:2, content:'asset-summary'},
      {x:2, y:0, w:2, h:2, content:'finance-chart'},
      {x:0, y:2, w:4, h:2, content:'orders-list'}
    ];
  }
  // Add widgets to grid
  layout.forEach(item => {
    const el = document.createElement('div');
    el.className = 'grid-stack-item';
    el.setAttribute('gs-x', item.x);
    el.setAttribute('gs-y', item.y);
    el.setAttribute('gs-w', item.w);
    el.setAttribute('gs-h', item.h);
    const content = document.createElement('div');
    content.className = 'grid-stack-item-content';
    // Insert widget specific html
    if (item.content === 'asset-summary') {
      content.innerHTML = `<div class="widget-card"><h3>{lang key='total_asset'}</h3><p id="totalAsset">--</p></div>`;
    } else if (item.content === 'finance-chart') {
      content.innerHTML = `<canvas id="financeChartWidget" height="150"></canvas>`;
    } else if (item.content === 'orders-list') {
      content.innerHTML = `<div class="widget-card"><h3>{lang key='orders'}</h3><ul id="ordersList"></ul></div>`;
    }
    el.appendChild(content);
    grid.addWidget(el);
  });

  // After widgets added, fetch data and render
  fetch('/api/finance/dashboard.php')
    .then(r=>r.json())
    .then(data=>{
      const totalEl = document.getElementById('totalAsset');
      if(totalEl) totalEl.textContent = '¥ '+(data.total||'0');
      // Chart widget
      const ctx = document.getElementById('financeChartWidget')?.getContext('2d');
      if(ctx){
        new Chart(ctx,{type:'line',data:{labels:['Mon','Tue','Wed','Thu','Fri','Sat','Sun'],datasets:[{label:'资产趋势',data:[1200,1350,1500,1600,1550,1700,1800],borderColor:'#3A8DFF',backgroundColor:'rgba(58,141,255,0.1)',fill:true}]},options:{responsive:true,plugins:{legend:{display:false}},scales:{y:{beginAtZero:false}}});
      }
    });

  // Save layout on change
  grid.on('change',function(event, items) {
    const newLayout = items.map(i=>({x:i.x, y:i.y, w:i.w, h:i.h, content:i.el.querySelector('.grid-stack-item-content').innerHTML.includes('financeChartWidget')?'finance-chart':i.el.querySelector('.grid-stack-item-content').innerHTML.includes('totalAsset')?'asset-summary':'orders-list'}));
    localStorage.setItem('vzytheme-dashboard-layout', JSON.stringify(newLayout));
  });
}

// Auto init on dashboard page
if (window.location.pathname.includes('/dashboard')) {
  document.addEventListener('DOMContentLoaded', initDashboard);
}
