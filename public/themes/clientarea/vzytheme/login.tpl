{include file="includes/head"}
{include file="includes/currency"}
<link rel="stylesheet" href="https://unpkg.com/@arco-design/web/dist/arco.css" />
<script type="module" src="https://unpkg.com/@arco-design/web/dist/arco.esm.js"></script>

<arco-row class="login-page" style="min-height:80vh;align-items:center;justify-content:center;">
  <arco-col span="12" style="max-width:500px;">
    <arco-card class="login-card" hoverable>
      <h3 style="text-align:center;">{$Lang.login}</h3>
      <arco-form :model="loginForm" @submit="handleSubmit">
        <!-- Tab Switcher -->
        <arco-space size="large" style="margin-bottom:1rem;justify-content:center;">
          {if $Login.allow_login_email}
            <arco-button type="text" @click="activeTab='email'" :type="activeTab==='email'?'primary':'text'">{$Lang.email_login}</arco-button>
          {/if}
          {if $Login.allow_login_phone}
            <arco-button type="text" @click="activeTab='phone'" :type="activeTab==='phone'?'primary':'text'">{$Lang.mobile_login}</arco-button>
          {/if}
        </arco-space>
        
        <!-- Email/ID Form -->
        <div v-show="activeTab==='email'">
          <arco-form-item label="{if $Login.allow_login_email}{$Lang.mailbox}{else}ID{/if}" required>
            <arco-input v-model="loginForm.username" placeholder="{if $Login.allow_login_email}{$Lang.mailbox}{else}ID{/if}" />
          </arco-form-item>
          <arco-form-item label="{$Lang.password}" required>
            <arco-input type="password" v-model="loginForm.password" placeholder="{$Lang.please_enter_password}" />
          </arco-form-item>
        </div>
        
        <!-- Phone Form -->
        <div v-show="activeTab==='phone'">
          <arco-form-item label="{$Lang.phone_number}" required>
            <arco-input v-model="loginForm.phone" placeholder="{$Lang.please_enter_your_mobile_phone_number}" />
          </arco-form-item>
          <arco-form-item label="{$Lang.password}" required>
            <arco-input type="password" v-model="loginForm.password" placeholder="{$Lang.please_enter_password}" />
          </arco-form-item>
          <arco-form-item label="{$Lang.verification_code}" required>
            <arco-input v-model="loginForm.code" placeholder="{$Lang.please_enter_code}" style="width:60%;" />
            <arco-button type="primary" @click="sendCode" style="margin-left:8px;">{$Lang.get_code}</arco-button>
          </arco-form-item>
        </div>
        
        <arco-form-item>
          <a href="pwreset" class="text-primary">{$Lang.forget_the_password}</a>
        </arco-form-item>
        <arco-form-item>
          <arco-button type="primary" html-type="submit" style="width:100%;">{$Lang.sign_in}</arco-button>
        </arco-form-item>
      </arco-form>
    </arco-card>
    <div class="text-center" style="margin-top:1rem;">
      <span>{$Lang.no_account_yet} <a href="register" class="text-primary">{$Lang.register_now}</a></span>
    </div>
  </arco-col>
</arco-row>

<script>
  // 简单的前端逻辑（不依赖 Vue，仅使用原生 JS）
  const loginForm = {username: '', password: '', phone: '', code: ''};
  let activeTab = '{$Login.allow_login_email ? "email" : "phone"}';

  function handleSubmit(event) {
    event.preventDefault();
    // 根据 activeTab 生成对应的提交 URL
    const url = activeTab === 'email' ? '/login?action=email' : '/login?action=phone';
    const form = document.createElement('form');
    form.method = 'POST';
    form.action = url;
    for (const key in loginForm) {
      const input = document.createElement('input');
      input.type = 'hidden';
      input.name = key;
      input.value = loginForm[key];
      form.appendChild(input);
    }
    document.body.appendChild(form);
    form.submit();
  }

  function sendCode() {
    // 简单调用后端发送验证码（GET /login?action=phone&code=send）
    const img = new Image();
    img.src = '/login?action=phone&code=send';
  }

  // 绑定 Arco button events after component load
  document.addEventListener('DOMContentLoaded', () => {
    const submitBtn = document.querySelector('arco-button[html-type="submit"]');
    if (submitBtn) submitBtn.addEventListener('click', handleSubmit);
    const codeBtn = document.querySelector('arco-button');
    if (codeBtn) codeBtn.addEventListener('click', sendCode);
  });
</script>
{include file="includes/login_footer" }
