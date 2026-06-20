<div class="machineInformation ewy-flex-100 {$Detail.host_data.type}">
    <div class="Information-content">
        <a class="return" href="javascript:history.go(-1);">
            <i class="far fa-chevron-circle-left text-primary" ></i>
        </a>
        <span class="name"> {$Detail.host_data.domain}</span>
        {if $Detail.host_data.dedicatedip}
        <span class="ip">({$Lang.publicIP}){$Detail.host_data.dedicatedip}
        <i class="btnCopy Uicon icon-fuzhi1" data-clipboard-text="{$Detail.host_data.dedicatedip}"
        ></i>
         {/if}
        </span>
    </div>
    <li class="instanceInformation-itme">
        <!--控制-->
        {foreach $Detail.module_button.control as $item}
            {if $item.func != 'crack_pass' && $item.func != 'reinstall'}
                <a class="itme_button btn btn-outline-default btn-size4 service_module_button" href="javascript:void(0);"
                   onclick="service_module_button($(this), '{$Think.get.id}', '{$Detail.host_data.type}')"
                   data-func="{$item.func}" data-type="{$item.type}"
                   data-desc="{$item.desc ?: $item.name}">{$item.name}</a>
            {/if}
        {/foreach}

        {if $Detail.module_button.console && $Detail.host_data.domainstatus=="Active"}
            {if ($Detail.module_button.console|count) == 1}
                <!--VNC-->
                {foreach $Detail.module_button.console as $item}
                    <a class="btn btn-primary btn-size4 itme_button "
                       href="javascript:void(0);"
                       onclick="service_module_button($(this), '{$Think.get.id}', '{$Detail.host_data.type}')"
                       data-func="{$item.func}" data-type="{$item.type}" data-desc="">{$item.name}</a>
                {/foreach}
            {else}
                <button type="button" class="btn btn-primary btn-size4 itme_button dropdown-toggle custom-button"
                        data-toggle="dropdown"
                        aria-haspopup="true" aria-expanded="false">{$Lang.console} <i
                            class="mdi mdi-chevron-down"></i></button>
                <div class="dropdown-menu">
                    {foreach $Detail.module_button.console as $item}
                        <a class="dropdown-item service_module_button " href="javascript:void(0);"
                           onclick="service_module_button($(this), '{$Think.get.id}', '{$Detail.host_data.type}')"
                           data-func="{$item.func}" data-type="{$item.type}"
                           data-desc="">{$item.name}</a>
                    {/foreach}

                </div>
            {/if}
        {/if}

        <!--  20210331 增加产品转移hook输出按钮template_after_servicedetail_suspended.2-->
        {php}$hooks=hook('template_after_servicedetail_suspended',['hostid'=>$Detail['host_data']['id']]);{/php}
        {if $hooks}
            {foreach $hooks as $item}
                <span>
                     {$item}
                    </span>
            {/foreach}
        {/if}
    </li>
</div>
