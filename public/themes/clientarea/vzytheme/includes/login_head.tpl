{if $ErrorMsg}
    {include file="error/alert" value="$ErrorMsg"}
{/if}
    <style>:root{--rightBgColor:rgba(255, 255, 255, 1); --nav-l-w:200px; --navigationBarbg:#000; --copyrightbg:rgba(255, 255, 255, 1); --copyrighttxt:rgba(128, 128, 128, 1); --loginbg:url(''); --loginIllustration:url('https://25y.cn/upload/local66d134996f2e1.png'); }</style>    <script>
        var setting_web_url = ''
        var language =null;
        localStorage.removeItem('initGeetest4');
    </script>
    
    {if $CustomDepot.geetest_status}
    <script>
    window.ExtremeTest = true;
    window.ExtremeEmail = true;
    window.ExtremeSMS = true;
    </script>
    <script src="https://static.geetest.com/v4/gt4.js"></script>
    
    <script>
    
    // 页面加载完成后初始化极验验证码
    window.onload = function() {
        // 查找页面上所有的验证码容器
        var captchaContainers = document.querySelectorAll('.ExtremeTest_captcha');
        
        // 如果找到了验证码容器，为每个容器初始化极验验证码
        if (captchaContainers.length > 0) {
            captchaContainers.forEach(function(container) {
                
                initGeetest4({
                    captchaId: '54088bb07d2df3c46b79f80300b0abbe',
                    product: 'float',
                    language: "zho",
                    riskType: '{php}$methods = ["nine", "winlinze", "match", "word", "icon", "slide"];
$randomIndex = array_rand($methods);
$checkMethod = $methods[$randomIndex];
echo $checkMethod;{/php}'
                }, function (gt) {
                    // 验证码加载完成后，移除占位符
                    var loadingPlaceholder = container.querySelector('.geetest-loading-placeholder');
                    if (loadingPlaceholder) {
                        container.removeChild(loadingPlaceholder);
                    }
                    
                    gt.appendTo("#" + container.id)
                      .onSuccess(function (e) {
                        var result = gt.getValidate();
                        console.log(result);
                        localStorage.setItem('initGeetest4', JSON.stringify(result));
                    });
                });
            });
        }
    };
    </script>
    {/if}
    </head>
<link rel="stylesheet" href="{$Templatespath}/static/css/logincode.css?{$version}">
<script src="{$Templatespath}/static/script/public.js?{$version}" type="text/javascript"></script>
<script type="text/javascript">
    var mk = '{$Setting.msfntk}';
    logid_init();
</script>
<div class="login">
    <div class="login-left-side">
        <div class="login-background"></div>
        <div class="login-content">
            <a href="/">
                <img src="{$Setting.web_logo}" alt="seckecloud"
                     style="height:{$CustomDepot.loginLogoSize|default='36px'};width: auto">
            </a>
        </div>
    </div>