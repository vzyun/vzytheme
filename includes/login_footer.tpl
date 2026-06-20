<div class="login-right-footer">
    <a href="{$Setting.web_tos_url}" class="login_clause">服务条款</a>
    <a href="{$Setting.web_privacy_url}" class="login_clause">隐私政策</a>

    <a>Copyright © 2020-2025 {$Setting.company_name} </a>{if $CustomDepot.idc}<a class="link ng-binding" href="https://dxyw.miit.gov.cn/dxxzsp/xkz/xkzgl/resource/qiyesearch.jsp?num={$CustomDepot.idc}&type=xuke" target="_blank">IDC/ISP证号 {$CustomDepot.idc}</a>{/if}{if $Setting.company_record}<a class="ng-binding" href="https://beian.miit.gov.cn" target="_blank">网站备案号 {$Setting.company_record}</a>{/if}{if $CustomDepot.company_record}<a class="ng-binding" href="http://www.beian.gov.cn/portal/registerSystemInfo" target="_blank">{$CustomDepot.company_record}</a>{/if}

    {if $Userdata.copyright}
        <a>{$Userdata.copyright}</a>
    {/if}
    {foreach $Userdata.filing as $key => $value}
        <a href="{$value.url|default='#'}">{$value.title}</a>
    {/foreach}
</div>