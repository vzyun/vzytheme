<script src="/themes/clientarea/default/assets/libs/echarts/echarts.min.js?v={$Ver}"></script>
<script>
    $(function () {
        getSourceList()

        function getSourceList() {
            $('#sourceListBox').html(`<div class="h-100 d-flex align-items-center justify-content-center">{$Lang.data_loading}......</div>`)
            $.ajax({
                type: "get",
                url: '/clientarea',
                data: {
                    action: 'list'
                },
                success: function (data) {
                    $('#sourceListBox').html(data)
                }
            });
        }
    });
</script>

{assign name="is_aff" value="$ClientArea.aff_msg.affStatus == 1"}
{assign name="is_api" value="$Userinfo.user.api_open == 1"}
<div class="ewy-flex-container">
    <div class="ewy-flex-66 ewy-container-left">
        <div class="ewy-column">
            {if $Userinfo.user.certifi.status != 1 && $realNameReminder}
                <div class="ewy-flex-100 ">
                    <div class="bgw">
                        <div class="layui-elem-quote orange-theme ">
                            <p>{$Lang.warmTips}</p>
                            <p>{$Lang.realNameVerification}
                                <a href="/verified" target="_blank">
                                    {$Lang.goToRealNameVerification}
                                </a>
                            </p>
                        </div>
                    </div>
                </div>
            {/if}
            <div class="ewy-card userInformation ewy-flex-100">
                <h1 class="ewy-title">{$Lang.user_info}</h1>
                <div class="ewy-row ">
                    <div class="avatar hide-xs">
                        {assign name="qqNum" value=":isQQEmail($Userinfo.user)"}
                        {if $qqNum}
                            <img src="https://q.qlogo.cn/g?b=qq&nk={$qqNum}&s=100" style="width: 100%; height: 100%; object-fit: cover;">
                        {else}
                            {:getFirstCharter($Userinfo.user.username)}
                        {/if}
                    </div>
                    <div class="ewy-column">
                        <div class="ewy-row userInformation-xs1">
                            <div class="userInformation-itme">
                                <span class="userInformation-itme-name">{$Lang.account_id}：</span>
                                <span class="userInformation-itme-email">{$Userinfo.user.id}</span>
                            </div>
                            <div class="userInformation-itme">
                                <span class="userInformation-itme-name">{$Lang.account_name}：</span>
                                <span class="userInformation-itme-email">{$Userinfo.user.username}</span>
                            </div>
                        </div>
                        <div class="ewy-row userInformation-xs1">
                            <div class="userInformation-itme">
                                <span class="userInformation-itme-name">{$Lang.register_time}：</span>
                                <span class="userInformation-itme-email">{$Userinfo.user.create_time|date="Y-m-d H:i:s"}</span>
                            </div>
                            <div class="userInformation-itme">
                                <span class="userInformation-itme-name">{$Lang.login_ip}：</span>
                                <span class="userInformation-itme-email">{:client_ip()}</span>
                            </div>
                        </div>
                        <div class="ewy-row binding userInformation-xs2">
                            <i class="Uicon icon-xinxinxi  {if $Userinfo.user.email}text-success{/if}"
                               data-toggle="tooltip" data-original-title="邮箱"></i>
                            <i class="Uicon icon-shoujihao {if $Userinfo.user.phonenumber}text-success{/if}"
                               data-toggle="tooltip" data-original-title="手机"></i>
                            <i class="Uicon icon-renlianshibie {if $Userinfo.user.certifi.status == 1}text-success{/if}"
                               data-toggle="tooltip" data-original-title="实名认证"></i>
                            <i class="Uicon icon-hezuo1 {if $ClientArea.aff_msg.affStatus == 1}text-success{/if}"
                               data-toggle="tooltip" data-original-title="推荐计划"></i>
                            {if $Userinfo.client_group.group_name}
                                <span class="agent">{$Userinfo.client_group.group_name}</span>
                            {/if}
                        </div>
                    </div>
                </div>
                <span class="ewy-interval"></span>
                <div class="ewy-row userInformation-xs2">
                    <a class="btn btn-outline-primary ewy-row-txt hide-xs" href="/details">
                        <i class="Uicon icon-shezhi1 "></i>
                        {$Lang.account_setting}
                    </a>
                    <a class="btn btn-outline-primary ewy-row-txt" href="/security">
                        <i class="Uicon icon-mima"></i>
                        {$Lang.password_change}
                    </a>
                    <a class="btn btn-outline-primary ewy-row-txt" href="/security">
                        <i class="Uicon icon-anquanfengxian1"></i>
                        {$Lang.security_center}
                    </a>
                </div>
            </div>

            <div class="ewy-row NeedToBeDealtWith">
                <div class="ewy-card ewy-flex-30">
                    <div class="ewy-column">
                        <span class="NeedToBeDealtWith-name"> {$Lang.pending_work_order}</span>
                        <div class="NeedToBeDealtWith-content">
                            <span class="number">
                               {$ClientArea.index.ticket_count}
                                 <span class="unit"></span></span></span>
                            </span>
                            {if $ClientArea.index.ticket_count}
                                <span class="more">
                                <a href="/supporttickets" class="text-primary cutOneSHair"> {$Lang.reply}</a>
                            </span>
                            {/if}
                        </div>
                        <div class="NeedToBeDealtWith-details">
                            <a href="/submitticket" class=""> {$Lang.submit_work_order}</a>
                            <span class="line">|</span>
                            <a href="/knowledgebase" class=""> {$Lang.help_document}</a>
                        </div>
                    </div>
                </div>
                <div class="ewy-card ewy-row ewy-flex-70">
                    <div class="ewy-column">
                        <span class="NeedToBeDealtWith-name">{$Lang.pending_order}</span>
                        <div class="NeedToBeDealtWith-content">
                            <span class="number">{$ClientArea.index.order_count}
                              <span class="unit">{$Lang.tiao}</span></span></span>
                            <span class="more">
                            </span>
                        </div>
                        <div class="NeedToBeDealtWith-details">
                            <a href="/billing" class="">{$Lang.all_order}</a>
                        </div>
                    </div>
                    <div class="ewy-column">
                        <span class="NeedToBeDealtWith-name">{$Lang.zhengzaiyunxing}</span>
                        <div class="NeedToBeDealtWith-content">
                            <span class="number text-success">
                               {$ClientArea.Total}
                              <span class="unit">{$Lang.tai}</span></span>
                        </div>

                        <div class="NeedToBeDealtWith-details">
                            <a href="/service?groupid={$ClientArea.index.host_nav.0.id}"
                               class="">{$Lang.guanlishili}</a>
                            <span class="line">|</span>
                            <a href="/cart" class="">{$Lang.xinjianshili}</a>
                        </div>
                    </div>

                    <div class="ewy-column">
                        <span class="NeedToBeDealtWith-name">{$Lang.day7daoqi}</span>
                        <div class="NeedToBeDealtWith-content">
                            <span class="number text-danger">
                                {$ClientArea.nextduedate7}
                                <span class="unit">{$Lang.tai}</span>
                            </span>
                        </div>
                        <div class="NeedToBeDealtWith-details">
                            <a href="/service?groupid={$ClientArea.index.host_nav.0.id}"
                               class="">{$Lang.quanbushangpin}</a>
                        </div>
                    </div>
                </div>
            </div>

            <div class="ewy-row">
                <div class="ewy-card AccountSecurity ewy-flex-30">
                    {assign name="AccountSecurity" value=":calculateUserScore($Userinfo)"}
                    <h1 class="ewy-title">{$Lang.account_security}</h1>
                    <div class="AccountSecurity-content">
                        <div class="securityLevel">
                            <div class="securityLevel-info">
                                <div>
                                    <span class="title">{$Lang.securityLevel}</span>
                                    <span class="state {$AccountSecurity.color}">{$Lang[$AccountSecurity.level]}</span>
                                </div>
                                <div class="score">{$AccountSecurity.score}</div>
                            </div>
                            <div class="securityLevel-icon">
                                <svg class="overview-v2-dashboard" viewBox="0 0 200 110">
                                    <path d="M 10,100 A 90,90 0 0,1 190,100" stroke-width="12" class="arc-bg"
                                          stroke-linecap="butt" fill="none"></path>
                                    <path d="M 10,100 A 90,90 0 0,1 190,100" stroke-width="12" stroke-linecap="butt"
                                          class="arc-circle {$AccountSecurity.color}" fill="none"></path>
                                    <polygon points="100,98 100,102 208,100" class="arc-number-pointer"></polygon>
                                </svg>
                            </div>
                        </div>
                        <div class="AccountSecurity-desc">
                            <span class="desc">{$Lang.levelDescription}</span>
                            <a class="cutOneSHair" href="/security">{$Lang.security_center}</a>
                        </div>
                    </div>
                </div>
                <div class="ewy-card ewy-flex-70">
                    <h1 class="ewy-title">{$Lang.opened}</h1>
                    <div class="ewy-wrap opened-xs1">
                        {if $ClientArea.index.host_nav}
                            {foreach $ClientArea.index.host_nav as $list}
                                <a href="service?groupid={$list.id}" class="user-center_product opened-xs2">
                         <span class="product-name">
                         <img src="{$Templatespath}/static/images/light.png">
                         <p> {$list.groupname}</p>
                         </span>
                                    <span>({$list.count})</span>
                                </a>
                            {/foreach}
                        {else}
                            <div class="no-product">
                                <i class="icon-status-blank"></i>
                                <a href="/cart" class="btn btn-outline-primary ewy-row-txt">创建产品</a>
                            </div>
                        {/if}
                    </div>
                </div>
            </div>


            <div class="ewy-card ewy-flex-100">
                <h1 class="ewy-title">{$Lang.resource_list}</h1>
                <div class="user-center_calc-1" id="sourceListBox">
                </div>
            </div>

        </div>
    </div>

    <div class="ewy-flex-33  ewy-container-right">
        <div class="ewy-column">

            <div class="ewy-card ewy-flex-100">
                <h1 class="ewy-title">{$Lang.cost_info}</h1>
                <div class="cost-container">
                    <div class="info-container">
                        <div class="balance-info">
                            <span>{$Lang.account_balance} ({$Lang.element})</span>
                            <h1>{:remove_yuan($ClientArea.index.client.credit)}</h1>
                        </div>
                        <div>
                            <a class="btn btn-sm btn-primary w-xs" href="/addfunds">
                                <i class="Uicon icon-huankuan"></i>
                                {$Lang.recharge}
                            </a>
                        </div>
                    </div>
                    <div class="actions">
                        <a class="action" href="/billing">
                            <span>{$Lang.unpaid_order}</span>
                            <h2>{:remove_yuan($ClientArea.index.invoice_unpaid)}</h2>
                        </a>
                        <a class="action" href="/transaction">
                            <span>{$Lang.consumption_this_month}</span>
                            <h2>{:remove_yuan($ClientArea.index.intotal)}</h2>
                        </a>
                    </div>

                </div>
            </div>

            <div class="ewy-card ewy-flex-100">
                <h1 class="ewy-title">{$Lang.account_overview}</h1>
                {$Lang.total_consumption}{$ClientArea.accounts}
            </div>

            <div class="ewy-card apiInformation ewy-flex-100">
                <h1 class="ewy-title title-interval">
                    {$Lang.API_information}
                </h1>
                <div class="apiInformation-content">
                    <a href="affiliates" class="ov-block-item {if $is_aff}success{/if}">
                        <span class="title">{$Lang.title_affiliates}</span>
                        <span class="state">
                                ({if $is_aff}{$Lang.isactive}{else}{$Lang.noactive}{/if})
                            </span>
                    </a>
                    <a href="apimanage" class="ov-block-item {if $is_api}success{/if}">
                        <span class="title">{$Lang.API_management}</span>
                        <span class="state">
                                ({if $is_api}{$Lang.isactive}{else}{$Lang.noactive}{/if})
                            </span>
                    </a>
                </div>
            </div>
            <div class="ewy-card newsInformation ewy-flex-100">
                <h1 class="ewy-title title-interval">
                    {$Lang.latest_news}
                    <a class="cutOneSHair" href="/news">{$Lang.more}</a>
                </h1>
                <div class="newsInformation">
                    {if $ClientArea.index.news}
                        <ul class="newsInformation-list">
                            {volist name="ClientArea.index.news" id="list" key='key' offset="0" length='5'}
                                <li class="list_item">
                                    <a href="newsview?id={$list.id}" title="{$list.title}"
                                       data-index="{$key}">{$list.title}</a>
                                    <span class="frr">{$list.create_time|date="m-d H:i"}</span>
                                </li>
                            {/volist}
                        </ul>
                    {else}
                        <div class="no-data"></div>
                    {/if}
                </div>
            </div>
        </div>
    </div>

</div>


