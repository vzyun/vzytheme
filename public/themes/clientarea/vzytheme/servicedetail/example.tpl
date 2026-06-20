
{if $Detail.host_data.suspendreason && $Detail.host_data.domainstatus == 'Suspended'}
    <div class="ewy-flex-100 ">
        <div class="bgw">
            <div class="layui-elem-quote red-theme alert-icon icon-error centered">
                <p>{$Lang.suspendReason}：{$Detail.host_data.suspendreason}</p>
            </div>
        </div>
    </div>
{/if}
<!--实例信息 -->
<div class="ewy-card instanceInformation ewy-flex-100">
    <h1 class="ewy-title">
        {$Lang.instanceInformation}
        <span class="productstate bg-{$Detail.host_data.domainstatus|strtolower}">
            {$Detail.host_data.domainstatus_desc}
        </span>
    </h1>

    <ul class="instanceInformation-row">
        {if $Detail.host_data.type == 'dcimcloud'}
        {foreach $Detail.config_options as $item}
        {if $item.name_k == 'area'}
            <li class="instanceInformation-itme">
                <div class="instance-itme-name">
                    {$item.name}
                </div>
                <div class="instance-itme-desc ">
                    <img src="/upload/common/country/{$item.code}.png" width="24" height="16">
                    {$item.sub_name}
                </div>
            </li>
            {/if}
            {/foreach}
        {/if}
        <li class="instanceInformation-itme">
            <div class="instance-itme-name">
                {$Lang.productName}
            </div>
            <div class="instance-itme-desc ">
                {$Detail.host_data.productname}
            </div>
        </li>
        <li class="instanceInformation-itme">
            <div class="instance-itme-name">
                {$Lang.instanceID}
            </div>
            <div class="instance-itme-desc">
               <span class="text-primary btnCopy" data-clipboard-text="#server-{$Detail.host_data.id}">
                   #server-{$Detail.host_data.id}
               </span>
            </div>
        </li>
        <li class="instanceInformation-itme">
            <div class="instance-itme-name">
                {$Lang.instanceName}
            </div>
            <div class="instance-itme-desc">
                <span class="">
                    {$Detail.host_data.domain}
                </span>
                <i class="btnCopy Uicon icon-fuzhi1" data-clipboard-text="{$Detail.host_data.domain}"></i>
            </div>
        </li>
        {if $Detail.module_power_status == '1'}
            <li class="instanceInformation-itme">
                <div class="instance-itme-name">
                    {$Lang.instanceStatus}
                </div>
                <div class="instance-itme-desc">
                    <div class="instance-state pointer">
                <span
                        data-toggle="popover" data-placement="top" data-trigger="hover"
                        data-content="{$Lang.loading}"
                        id="powerStatusIcon"
                        class="">
                </span>
                    </div>
                    <span class="statusText" id="statusText">{$Lang.loading}</span>
                    <i class="far fa-sync-alt pointer refreshStatus"
                       data-toggle="popover" data-trigger="hover" title=""
                       data-html="true" data-content="刷新状态"
                       id="powerBox"></i>
                </div>
            </li>
        {/if}
        <li class="instanceInformation-itme">
            <div class="instance-itme-name">
                {$Lang.remarksInfo}
            </div>
            <div class="instance-itme-desc">
                {$Detail.host_data.remark?$Detail.host_data.remark:'-'}
                <i class="bx bx-edit-alt pointer ml-2" data-toggle="modal"
                   data-target="#modifyRemarkModal"></i>
            </div>
        </li>
        {if $client}
            {include file="servicedetail/headm"}
        {/if}
    </ul>
</div>
{assign name="os_group" value=":config_options($Detail.config_options,5,'os_group')"}
<!-- 登录信息 -->
{if $Detail.host_data.domainstatus == 'Active'}
    <div class="ewy-card instanceInformation mirrorInformation ewy-flex-100">
        <h1 class="ewy-title"> {$Lang.loginInformation}</h1>
        <ul class="instanceInformation-row">
            <li class="instanceInformation-itme">
                <div class="instance-itme-name">
                    {$Lang.instanceIP}
                </div>
                <div class="instance-itme-desc ">
                    {if $Detail.host_data.dedicatedip}
                        {if $Detail.host_data.assignedips}
                            {$Detail.host_data.dedicatedip}({$Detail.host_data.assignedips|count})
                            <a class="Uicon icon-fuzhi1 btnCopy" id="copyIPContent"></a>
                        {else}
                            {$Detail.host_data.dedicatedip}
                            <i class="btnCopy Uicon icon-fuzhi1" data-clipboard-text="{$Detail.host_data.dedicatedip}"
                            ></i>
                        {/if}
                    {else}
                        -
                    {/if}
                </div>
            </li>
            <li class="instanceInformation-itme">
                <div class="instance-itme-name">
                    {$Lang.userName}
                </div>
                <div class="instance-itme-desc ">
                    {$Detail.host_data.username}
                </div>
            </li>
            <li class="instanceInformation-itme">
                <div class="instance-itme-name">
                    {$Lang.password}
                </div>
                <div class="instance-itme-desc ">
                    {if $Detail.host_data.password == ''}
                        <span>-</span>
                    {else}
                        <a data-toggle="popover" data-placement="top" data-trigger="hover"
                           data-content="复制"
                           id="copyPwdContent"
                           class="btnCopyPwd">{$Detail.host_data.password}</a>
                    {/if}
                    {if in_array('crack_pass', array_column($Detail.module_button.control, 'func')) &&
                    $Detail.host_data.domainstatus=="Active"}
                        <a class="text-primary"
                           data-func="crack_pass"
                           data-type="default"
                           onclick="service_module_button($(this), '{$Think.get.id}', '{$Detail.host_data.type}')">
                            <i class="bx bx-edit-alt"></i>
                            {$Lang.reset_password}
                        </a>
                    {/if}
                </div>
            </li>
            <li class="instanceInformation-itme">
                <div class="instance-itme-name">
                    {$Lang.port}
                </div>
                <div class="instance-itme-desc ">
                    {if $Detail.host_data.port ==
                    '0'}{:systemPort($os_group,$Lang.defaults)}{else/}{$Detail.host_data.port}{/if}
                </div>
            </li>
        </ul>
    </div>
{/if}

<!--镜像信息 -->
<div class="ewy-card instanceInformation mirrorInformation ewy-flex-100">
    <h1 class="ewy-title"> {$Lang.systemInformation}</h1>
    <ul class="instanceInformation-row">
        <li class="instanceInformation-itme">
            <div class="instance-itme-name">
                {$Lang.systemName}
            </div>
            <div class="instance-itme-desc ">
                <img src="/upload/common/system/{:systemIcon($os_group)}.svg" height="20" width="20">
                {$os_group}
                {if in_array('reinstall', array_column($Detail.module_button.control, 'func')) &&
                $Detail.host_data.domainstatus=="Active"}
                    <a class="text-primary reinstall_system"
                       data-func="reinstall"
                       data-type="default"
                       onclick="service_module_button($(this), '{$Think.get.id}', '{$Detail.host_data.type}')"
                    >
                        <i class="Uicon icon-duogemoban1"></i>
                        {$Lang.reinstall_system}
                    </a>
                {/if}
            </div>
        </li>
        <li class="instanceInformation-itme">
            <div class="instance-itme-name">
                {$Lang.systemVersion}
            </div>
            <div class="instance-itme-desc ">
                {$Detail.host_data.os}
            </div>
        </li>
    </ul>
</div>


<!--实例规格 -->
<div class="ewy-card instanceInformation mirrorInformation ewy-flex-100">
    <h1 class="ewy-title">{$Lang.instanceSpec}</h1>
    <ul class="instanceInformation-row">
        {if $Detail.host_data.type == 'cloud'}
        {foreach $Detail.config_options as $item}
            {if $item.option_type != '5'}
                <li class="instanceInformation-itme">
                    <div class="instance-itme-name">
                        {$item.name}
                    </div>
                    <div class="instance-itme-desc">
                        {$item.sub_name}
                    </div>
                </li>
            {/if}
        {/foreach}
        {/if}
        {if $Detail.host_data.type == 'dcimcloud'}
        {foreach $Detail.config_options as $item}
            {if $item.name_k != 'area' && $item.name_k != 'os'}
                <li class="instanceInformation-itme">
                    <div class="instance-itme-name">
                        {$item.name}
                    </div>
                    <div class="instance-itme-desc">
                        {$item.sub_name}
                    </div>
                </li>
            {/if}
        {/foreach}
        {/if}
    </ul>
</div>

<!--计费信息 -->
<div class="ewy-card instanceInformation mirrorInformation ewy-flex-100">
    <h1 class="ewy-title">{$Lang.billingInformation}</h1>
    <ul class="instanceInformation-row">
        <li class="instanceInformation-itme">
            <div class="instance-itme-name">
                {$Lang.creationTime}
            </div>
            <div class="instance-itme-desc">
                {$Detail.host_data.regdate|date="Y-m-d H:i"}
            </div>
        </li>
        <li class="instanceInformation-itme">
            <div class="instance-itme-name">
                {$Lang.due_date}
            </div>
            <div class="instance-itme-desc">
                {if $Detail.host_data.billingcycle == 'free' || $Detail.host_data.billingcycle == 'onetime'}
                    {if $Detail.host_data.format_nextduedate.msg == '不到期'} - {else}
                        {$Detail.host_data.format_nextduedate.msg} {/if}
                {else}
                    {$Detail.host_data.nextduedate|date="Y-m-d H:i"}
                {/if}
                <span class="text-secondary">
                      {if $Detail.host_data.format_nextduedate.msg == '不到期'}  {else}
                          {$Detail.host_data.format_nextduedate.msg} {/if}
                </span>
            </div>
        </li>
        <li class="instanceInformation-itme">
            <div class="instance-itme-name">
                {$Lang.paymentCycle}
            </div>
            <div class="instance-itme-desc">
                {$Detail.host_data.billingcycle_desc}
            </div>
        </li>
        <li class="instanceInformation-itme">
            <div class="instance-itme-name">
                {$Lang.renewalPrice}
            </div>
            <div class="instance-itme-desc">
                {$Detail.host_data.amount_desc?$Detail.host_data.amount_desc:'-'}
            </div>
        </li>
        {if $Renew.host.billingcycle != 'onetime' && $Renew.host.status == 'Paid' && $Renew.host.billingcycle !=
        'free'}
            <li class="instanceInformation-itme">
                <div class="instance-itme-name">
                    {$Lang.automatic_balance_renewal}
                </div>
                <div class="instance-itme-desc">
                    <div class="toggle-switch " dir="ltr">
                        <input type="checkbox" class="toggle-input" id="automaticRenewal" onchange="automaticRenewal('{$Think.get.id}')" {if $Detail.host_data.initiative_renew !=0}checked{/if}>
                        <label class="toggle-label" for="automaticRenewal"></label>
                    </div>
                </div>
            </li>
        {/if}
        <li class="instanceInformation-itme">
            <div class="instance-itme-name">
                {$Lang.billingManagement}
            </div>
            <div class="instance-itme-desc">
                {if $Renew.host.billingcycle != 'onetime' && $Renew.host.status == 'Paid' && $Renew.host.billingcycle !=
                'free'}
                    {if $Detail.host_data.billingcycle != 'free' && $Detail.host_data.billingcycle != 'onetime' &&
                    ($Detail.host_data.domainstatus == 'Active' || $Detail.host_data.domainstatus == 'Suspended')}
                        {if $Detail.host_data.status == 'Paid'}
                            <span class="btn btn-outline-primary btn-sm"
                                  id="renew"
                                  onclick="renew($(this), '{$Think.get.id}')">{$Lang.renew}</span>
                        {/if}
                        {if $Detail.host_data.status == 'Unpaid'}
                            <a href="viewbilling?id={$Detail.host_data.invoice_id}">
                        <span  class="btn btn-outline-default btn-sm"
                               id="renewpay">{$Lang.renew}
                        </span>
                            </a>
                        {/if}
                    {/if}
                    {if $Detail.host_data.domainstatus == 'Active' && $Detail.host_data.cancel_control}
                        <span>
                    {if $Cancel.host_cancel}
                    <button class="btn btn-outline-default btn-sm" id="cancelStopBtn" data-container="body"
                            data-toggle="popover" data-placement="top" data-trigger="hover"
                            data-content="将于{{$Detail.host_data.deletedate|date='Y-m-d'}}自动删除"
                            onclick="cancelStop('{$Cancel.host_cancel.type}', '{$Think.get.id}')">
                        {$Lang.cancel_out}
                        </button>{else}
                        <button class="btn btn-outline-default btn-sm"
                                data-toggle="modal"
                                data-target=".cancelrequire">
                        {$Lang.apply_out}
                    </button>
                    {/if}
                  </span>
                    {/if}
                {/if}

            </div>
        </li>
    </ul>
</div>

<!-- 远程地址 建站解析 -->
{if $Detail.dcimcloud && ($Detail.dcimcloud.nat_acl || $Detail.dcimcloud.nat_web)}
    <div class="ewy-card instanceInformation mirrorInformation ewy-flex-100">
        <div class="bg-primary rounded-sm d-flex flex-column justify-content-center text-white py-2 px-1 mb-2">
            {if $Detail.dcimcloud.nat_acl}
                <div class="d-flex justify-content-between align-items-center">
              <span>
                <label>{$Lang.remote_address}：</label>
                <span id="nat_aclBox">{$Detail.dcimcloud.nat_acl}</span>
              </span>
                    <span>
                <i class="bx bx-copy pointer text-white btn-copy" id="btnCopyaclBox" data-clipboard-action="copy"
                   data-clipboard-target="#nat_aclBox"></i>
              </span>
                </div>
            {/if}
            {if $Detail.dcimcloud.nat_web}
                <div class="d-flex justify-content-between align-items-center">
              <span>
                <label>{$Lang.ip_address}{$Lang.siteBuildingResolution}：</label>
                <span id="nat_webBox">{$Detail.dcimcloud.nat_web}</span>
              </span>
                    <span>
                <i class="bx bx-copy pointer text-white btn-copy" id="btnCopywebBox" data-clipboard-action="copy"
                   data-clipboard-target="#nat_webBox"></i>
              </span>
                </div>
            {/if}
        </div>
    </div>
{/if}

