<!DOCTYPE html>
<html lang="zh-CN">

<head>
    <meta charset="utf-8"/>
    <title>{$Title} | {$Setting.company_name}</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta content="{$Setting.web_seo_desc}" name="description"/>
    <meta content="{$Setting.web_seo_keywords}" name="keywords"/>
    <meta content="{$Setting.company_name}" name="author"/>
{include file="includes/head"}
{include file="includes/currency"}
    <meta name="path" content="{$Templatespath}"/>
{$CustomCss|raw}
<script>
    var setting_web_url = ''
    var language ={:json_encode($_LANG)};
    // Initialize Arco theme from localStorage (default light)
    document.documentElement.dataset.arcoTheme = localStorage.getItem('arco-theme') || 'light';
</script>
<!-- Arco Design Web (CSS + ES Module) -->
<link rel="stylesheet" href="https://unpkg.com/@arco-design/web/dist/arco.css" />
<script type="module" src="https://unpkg.com/@arco-design/web/dist/arco.esm.js"></script>
    {php}$hooks=hook('client_area_head_output');{/php}
    {if $hooks}
        {foreach $hooks as $item}
            {$item}
        {/foreach}
    {/if}
</head>

<body class="inherit">
{if $TplName != 'login' && $TplName != 'register' && $TplName != 'pwreset' && $TplName != 'bind' && $TplName != 'loginaccesstoken' }
<div class="ewy-container {if $CustomDepot.theme}{$CustomDepot.theme}{else/}lightTheme{/if} {if $CustomDepot.topMenuColor} topMenuColor{/if}">
    <div class="ewy-sidebar">
        {include file="includes/menu"}
        <div class="ewy-sidebar-footer">
            <div class="men-footer-fold">
                <div class="navigationButtons hide-xs" data-toggle="tooltip" data-original-title="开启折叠">
                    <i class="Uicon icon-zhankai"></i>
                </div>
            </div>
        </div>
    </div>
    <div class="ewy-navbar">
        <div class="menuButtons hide-pc">
            <div class="menu-menu-icon">
                <div class="menu-btn">
                    <i></i><i></i><i></i>
                </div>
            </div>
        </div>
        <div class="ewy-logo hide-xs">
            <a href="{$CustomDepot.logoJump|default='/clientarea'}">
                <img src="{$Setting.web_logo}" height="40px"/>
            </a>
        </div>
        <div class="ewy-navbar-content {if $CustomDepot.topMenuColor && $CustomDepot.topMenuTextColor} {$CustomDepot.topMenuTextColor}{/if}">
            <div class="ewy-navbar-left">
                {if $Setting.allow_user_language}
                    <div class="ewy-sidebarlanguage">
                        <div class="language-switch ">
                            <img src="/upload/common/country/{$LanguageCheck.display_flag}.png">
                            <span> {$LanguageCheck.display_name}</span>
                            <i class="Uicon icon-jiantouxia"></i>
                        </div>
                        <div class="sidebar-language-dropdown ">
                            <div class="language-dropdown-menu">
                                {php}
                                    $parse = parse_url(request()->url());
                                    $path=$parse['path'];
                                    $query=$parse['query'];
                                    $query = preg_replace('/&language=[a-zA-Z0-9_-]+/','',$query);
                                {/php}
                                {if $path=="/addons"}
                                    {foreach $Language as $key=>$list}
                                        <a href="?{if $query}{$query}&{/if}language={$key}" class="language-item"
                                           data-lang="zh-cn">
                                            <img src="/upload/common/country/{$list.display_flag}.png"
                                                 alt="user-image"
                                                 class="mr-1" height="12"> <span
                                                    class="align-middle">{$list.display_name}</span>
                                        </a>
                                    {/foreach}
                                {else/}
                                    {foreach $Language as $key=>$list}
                                        <a href="?{if $query}{$query}&{/if}language={$key}" class="language-item"
                                           data-lang="zh-cn">
                                            <img src="/upload/common/country/{$list.display_flag}.png"
                                                 alt="user-image"
                                                 class="mr-1" height="12"> <span
                                                    class="align-middle">{$list.display_name}</span>
                                        </a>
                                    {/foreach}
                                {/if}

                            </div>
                        </div>
                    </div>
                {/if}
            </div>
            <div class="ewy-navbar-right">
                <!-- 主题切换按钮 -->
                <div class="ewy-buttons hide-xs">
                    <a id="theme-toggle" class="button-a" href="javascript:void(0);" data-toggle="tooltip" data-original-title="切换深色/浅色模式">
                        <i class="Uicon icon-sun" id="theme-icon"></i>
                    </a>
                </div>

                {if $Userinfo}
                    <div class="ewy-buttons hide-xs">
                        <a href="/" class="button-a"
                           data-toggle="tooltip" data-original-title="{$Lang.goTo}{$Lang.home}">
                            <i class="far fa-arrow-alt-left"></i>
                            <span>
                            {$Lang.home}
                        </span>
                        </a>
                    </div>
                    <div class="ewy-buttons hide-xs">
                        <a href="/cart?action=viewcart" class="button-a"
                           data-toggle="tooltip" data-original-title="{$Lang.title_productFun}">
                            <i class="Uicon icon-gouwuchegouwu shoppingCart"></i>
                        </a>
                    </div>
                    <div class="ewy-buttons hide-xs">
                        <a href="/message?type=3" class="button-a"
                           data-toggle="tooltip" data-original-title="{$Lang.on_site_news}({$Setting.unread_num})">
                            <i class="fa fa-envelope "></i>
                        </a>
                        <span class="is-blue-dark">{$Setting.unread_num}</span>
                    </div>
                    <div class="ewy-buttons cost-dropdown hide-xs">
                        <a class="button-a">
                            {$Lang.costDetails}
                        </a>
                        <!--  费用总览框-->
                        <div class="ewy-dropdown-cost">
                            <div class="cost-balance">
                                <div class="cost-balanceDetails">
                                    <span>{$Lang.account_balance} ({$Lang.element})</span>
                                    <h1>{:remove_yuan($Userinfo.user.credit,$Lang.element)}</h1>
                                </div>
                                <a class="btn btn-sm btn-primary w-xs" href="/addfunds">
                                    <i class="Uicon icon-huankuan"></i>
                                    {$Lang.recharge}
                                </a>
                            </div>
                            <div class="cost-row">
                                <a href="/billing" class="cost-item cutOneSHair">
                                    <i class="Uicon icon-neirongchaxun1"></i>
                                    <span>{$Lang.myOrder}</span>
                                </a>
                                <a href="/transaction" class="cost-item cutOneSHair">
                                    <i class="Uicon icon-zhutu"></i>
                                    <span>{$Lang.incomeAndExpenses}</span>
                                </a>
                                <a href="/transaction?action=recharge_record" class="cost-item cutOneSHair">
                                    <i class="Uicon icon-zhangdan"></i>
                                    <span>{$Lang.rechargeRecords}</span>
                                </a>
                                <a href="/invoicelist" class="cost-item cutOneSHair">
                                    <i class="Uicon icon-dayinji1"></i>
                                    <span>{$Lang.invoiceManagement}</span>
                                </a>
                            </div>
                            <div class="costOverview">
                                <a href="/transaction" class="costOverview-item ">
                                    <i class="Uicon icon-jieqian"></i>
                                    <span>{$Lang.costOverview}</span>
                                </a>
                            </div>
                        </div>
                    </div>
                    <div class="ewy-buttons hide-xs">
                        <a href="/knowledgebase" class="button-a">
                            {$Lang.help_document}
                        </a>
                    </div>
                    <div class="ewy-buttons hide-xs">
                        <a href="/submitticket" class="button-a">
                            {$Lang.submit_work_order}
                        </a>
                    </div>
                    <div class="ewy-user-info">
                        <div class="user-name hide-xs">
                            {$Userinfo.user.username}
                        </div>
                        <div class="avatar">
                            {assign name="qqNum" value=":isQQEmail($Userinfo.user)"}
                            {if $qqNum}
                                <img src="https://q.qlogo.cn/g?b=qq&nk={$qqNum}&s=100">
                            {elseif $CustomDepot.avatarStyle == 'letter'}
                                {:getFirstCharter($Userinfo.user.username)}
                            {elseif $CustomDepot.avatarStyle == 'default'}
                                <img src="{$CustomDepot.defaultAvatar}">
                            {else}
                                {:getFirstCharter($Userinfo.user.username)}
                            {/if}
                        </div>
                        <div class="ewy-dropdown-content">
                            <div class="user-row">
                                <a class="user-item" href="details">
                                    <i class="Uicon icon-geren"></i>
                                    <span>{$Lang.personal_information}</span>
                                </a>
                                <a class="user-item" href="security">
                                    <i class="Uicon icon-anquanfengxian1"></i>
                                    <span>{$Lang.security_center}</span>
                                </a>
                                <a class="user-item" href="message">
                                    <i class="far fa-comment-alt-lines"></i>
                                    <span>{$Lang.message_center}</span>
                                </a>
                                {if $Setting.certifi_open==1}
                                    <a class="user-item" href="verified">
                                        <i class="Uicon icon-renlianshibie"></i>
                                        <span>{$Lang.real_name_authentications}</span>
                                    </a>
                                {/if}
                                <a class="user-item" href="logout">
                                    <i class="Uicon icon-tuichuzhanghu1"></i>
                                    <span>{$Lang.log_out}</span>
                                </a>
                            </div>
                        </div>
                    </div>
                {else}
                    <a class="ewy-user-info notLoggedIn" href="login">
                        <div class="user-name hide-xs">
                            您还未登陆，前往登陆!
                        </div>
                        <div class="avatar">
                            NO
                        </div>
                    </a>
                {/if}
            </div>
        </div>
    </div>
    {include file="includes/pageheader"}
    <div class="ewy-main-content">
        <div class="ewy-content">
            {/if}

<script>
// 主题切换功能
(function() {
    // 检查本地存储中的主题设置
    const currentTheme = localStorage.getItem('theme');
    
    // 应用已保存的主题
    if (currentTheme === 'dark') {
        document.body.classList.add('dark-theme');
        updateThemeIcon(true);
    }
    
    // 获取主题切换按钮和图标元素
    const themeToggle = document.getElementById('theme-toggle');
    const themeIcon = document.getElementById('theme-icon');
    
    if (themeToggle) {
        themeToggle.addEventListener('click', function() {
            document.body.classList.toggle('dark-theme');
            
            // 检查当前是否为深色主题
            const isDarkTheme = document.body.classList.contains('dark-theme');
            
            // 保存主题设置到本地存储
            if (isDarkTheme) {
                localStorage.setItem('theme', 'dark');
                updateThemeIcon(true);
            } else {
                localStorage.setItem('theme', 'light');
                updateThemeIcon(false);
            }
        });
    }
    
    // 更新主题图标
    function updateThemeIcon(isDark) {
        if (themeIcon) {
            // 根据当前主题切换图标
            themeIcon.className = isDark ? 'Uicon icon-moon' : 'Uicon icon-sun';
            themeIcon.title = isDark ? '切换到浅色模式' : '切换到深色模式';
        }
    }
    
    // 页面加载时更新图标
    updateThemeIcon(document.body.classList.contains('dark-theme'));
})();
</script>
