<div class="cloudServer-head ">
    {if !$client}
        {include file="servicedetail/headpc"}
    {/if}
    <div class="machineOptions ewy-flex-100">
        <ul class="nav nav-tabs nav-tabs-custom" role="tablist">
            <li class="nav-item" id="chartLi">
                <a class="nav-link active" data-toggle="tab" href="#example" role="tab">
                    <span>{$Lang.overview}</span>
                </a>
            </li>
            {if !$Detail.module_chart}
                {assign name="Detail.module_chart" value='user'}
            {/if}
            {if $Detail.host_data.allow_upgrade_config || $Detail.host_data.allow_upgrade_product}
                <li class="nav-item">
                    <a class="nav-link {if !$Detail.module_chart}active{/if}" data-toggle="tab"
                       href="#profile1" role="tab">
                        <span>{$Lang.upgrade_downgrade}</span>
                    </a>
                </li>
            {/if}

            {if $Detail.download_data}
                <li class="nav-item">
                    <a class="nav-link {if !$Detail.module_chart && !$Detail.host_data.allow_upgrade_config && !$Detail.host_data.allow_upgrade_product}active{/if}"
                       data-toggle="tab" href="#messages1" role="tab">
                        <span>{$Lang.file_download}</span>
                    </a>
                </li>
            {/if}

            {if $Detail.host_data.show_traffic_usage}
                <li class="nav-item" id="usedLi">
                    <a class="nav-link {if !$Detail.module_chart && !$Detail.host_data.allow_upgrade_config && !$Detail.host_data.allow_upgrade_product && !$Detail.download_data}active{/if}"
                       data-toggle="tab" href="#dosage" role="tab">
                        <span>{$Lang.consumption}</span>
                    </a>
                </li>
            {/if}

            {foreach $Detail.module_client_area as $key=>$item}
                <li class="nav-item">
                    <a class="nav-link  {if $key==0 && !$Detail.module_chart && !$Detail.host_data.allow_upgrade_config && !$Detail.host_data.allow_upgrade_product && !$Detail.download_data}active{/if}"
                       data-toggle="tab" href="#module_client_area_{$item.key}" role="tab">
                        <span>{$item.name}</span>
                    </a>
                </li>
            {/foreach}

            <li class="nav-item">
                <a class="nav-link {if !$Detail.module_chart && !$Detail.host_data.allow_upgrade_config && !$Detail.host_data.allow_upgrade_product && !$Detail.download_data && !$Detail.host_data.show_traffic_usage}active{/if}"
                   data-toggle="tab" href="#settings1" role="tab">
                    <span>{$Lang.journal}</span>
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link" data-toggle="tab" href="#finance" role="tab">
                    <span>{$Lang.finance}</span>
                </a>
            </li>

        </ul>

    </div>


</div>