<li class="instanceInformation-itme controlArea {$Detail.host_data.type}">
    <div class="instance-itme-name">
        {$Lang.instanceOperation}
    </div>
    {if $Detail.module_button.control && $Detail.host_data.domainstatus=="Active"}

        <div class="btn-group ml-2 mr-2 mt-2">

            <button type="button" class="btn btn-outline-default dropdown-toggle" data-toggle="dropdown"
                    aria-haspopup="true" aria-expanded="false">{$Lang.control} <i class="mdi mdi-chevron-down"></i></button>

            <div class="dropdown-menu">

                {foreach $Detail.module_button.control as $item}

                    {if $item.func != 'crack_pass' && $item.func != 'reinstall'}

                        <a class="dropdown-item service_module_button" href="javascript:void(0);"
                           onclick="service_module_button($(this), '{$Think.get.id}', '{$Detail.host_data.type}')"
                           data-func="{$item.func}" data-type="{$item.type}"
                           data-desc="{$item.desc ?: $item.name}">{$item.name}</a>

                    {/if}

                {/foreach}

            </div>

        </div>

    {/if}

    {if $Detail.module_button.console && $Detail.host_data.domainstatus=="Active"}

        <div class="btn-group ml-2 mr-2 mt-2">
            {if ($Detail.module_button.console|count) == 1}
                {foreach $Detail.module_button.console as $item}
                    <a class="btn btn-outline-primary service_module_button d-flex align-items-center "
                       href="javascript:void(0);"
                       onclick="service_module_button($(this), '{$Think.get.id}', '{$Detail.host_data.type}')"
                       data-func="{$item.func}" data-type="{$item.type}" data-desc="">
                        {$item.name}
                    </a>
                {/foreach}
            {else}
                <button type="button" class="btn btn-outline-primary dropdown-toggle" data-toggle="dropdown"
                        aria-haspopup="true" aria-expanded="false">{$Lang.console} <i class="mdi mdi-chevron-down"></i></button>

                <div class="dropdown-menu">

                    {foreach $Detail.module_button.console as $item}

                        <a class="dropdown-item service_module_button" href="javascript:void(0);"
                           onclick="service_module_button($(this), '{$Think.get.id}', '{$Detail.host_data.type}')"
                           data-func="{$item.func}" data-type="{$item.type}" data-desc="">{$item.name}</a>

                    {/foreach}

                </div>
            {/if}

        </div>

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