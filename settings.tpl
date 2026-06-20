{tagdata name="userInfo,setting" /}
{include file="header.tpl"}
<div class="main-content">
  <h2 class="page-title">系统设置</h2>
  <form id="themeSettingsForm" class="theme-settings-form">
    <div class="form-group">
      <label for="primaryColor">主色调（深蓝）</label>
      <input type="color" id="primaryColor" name="primaryColor" value="#0A1F44" />
    </div>
    <div class="form-group">
      <label for="accentColor">强调色（蓝光）</label>
      <input type="color" id="accentColor" name="accentColor" value="#3A8DFF" />
    </div>
    <div class="form-group">
      <label for="backgroundGradientStart">背景渐变起点</label>
      <input type="color" id="bgStart" name="bgStart" value="#0A1F44" />
    </div>
    <div class="form-group">
      <label for="backgroundGradientEnd">背景渐变终点</label>
      <input type="color" id="bgEnd" name="bgEnd" value="#001F5B" />
    </div>
    <div class="form-actions">
      <button type="submit" class="btn">保存设置</button>
    </div>
  </form>
</div>
{include file="footer.tpl"}
<script>
  // Load saved preferences from localStorage
  (function(){
    const ls = localStorage.getItem('vzytheme-custom');
    if(ls){
      const cfg = JSON.parse(ls);
      document.getElementById('primaryColor').value = cfg.primaryColor || '#0A1F44';
      document.getElementById('accentColor').value = cfg.accentColor || '#3A8DFF';
      document.getElementById('bgStart').value = cfg.bgStart || '#0A1F44';
      document.getElementById('bgEnd').value = cfg.bgEnd || '#001F5B';
    }
  })();
  document.getElementById('themeSettingsForm').addEventListener('submit',function(e){
    e.preventDefault();
    const cfg = {
      primaryColor: document.getElementById('primaryColor').value,
      accentColor: document.getElementById('accentColor').value,
      bgStart: document.getElementById('bgStart').value,
      bgEnd: document.getElementById('bgEnd').value
    };
    localStorage.setItem('vzytheme-custom', JSON.stringify(cfg));
    // Apply immediately
    document.documentElement.style.setProperty('--color-primary', cfg.primaryColor);
    document.documentElement.style.setProperty('--color-primary-accent', cfg.accentColor);
    document.body.style.background = `linear-gradient(135deg, ${cfg.bgStart}, ${cfg.bgEnd})`;
    alert('主题设置已保存，页面已刷新以生效。');
    location.reload();
  });
</script>