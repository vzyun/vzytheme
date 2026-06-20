/* vzytheme - JS utilities */
// Simple finance chart using Chart.js (loaded from CDN)
function renderFinanceChart(data) {
  const ctx = document.getElementById('financeChart').getContext('2d');
  new Chart(ctx, {
    type: 'line',
    data: {
      labels: data.labels,
      datasets: [{
        label: '资产趋势',
        data: data.values,
        borderColor: '#3A8DFF',
        backgroundColor: 'rgba(58,141,255,0.1)',
        fill: true,
        tension: 0.3,
      }]
    },
    options: {
      responsive: true,
      plugins: { legend: { display: false } },
      scales: { y: { beginAtZero: false } }
    }
  });
}

// Theme toggle (light / dark) handling
function initThemeToggle() {
  const btn = document.getElementById('themeToggle');
  if (!btn) return;
  const current = localStorage.getItem('vzytheme-mode') || 'light';
  if (current === 'dark') {
    document.body.classList.add('dark-theme');
    btn.textContent = '☀️';
  }
  btn.addEventListener('click', () => {
    const isDark = document.body.classList.toggle('dark-theme');
    localStorage.setItem('vzytheme-mode', isDark ? 'dark' : 'light');
    btn.textContent = isDark ? '☀️' : '🌙';
  });
}

// Initialize on DOM ready
document.addEventListener('DOMContentLoaded', () => {
  initThemeToggle();
  initMobileNav();
});

// Mobile navigation drawer handling
function initMobileNav() {
  const toggleBtn = document.getElementById('mobileNavToggle');
  const drawer = document.getElementById('mobileDrawer');
  if (!toggleBtn || !drawer) return;
  // Initially hide drawer (handled by CSS)
  toggleBtn.addEventListener('click', () => {
    drawer.classList.toggle('open');
  });
  // Click outside to close
  document.addEventListener('click', (e) => {
    if (!drawer.contains(e.target) && e.target !== toggleBtn) {
      drawer.classList.remove('open');
    }
  });
}
