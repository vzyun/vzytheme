<div class="tab-content    text-muted" style="min-height: 550px;">
    <div class="tab-pane user-outline active" id="example" role="tabpanel">
        <div class="ewy-flex-container">
            <div class="ewy-flex-33 example-left">
                {include file="servicedetail/example"}
            </div>
            <div class="ewy-flex-66 example-rigth">
                <!--用量信息 -->
                {if ($Detail.host_data.domainstatus == 'Active' || ($Detail.host_data.domainstatus == 'Suspended' && $Detail.host_data.suspendreason_type == 'flow')) && $Detail.host_data.bwlimit > 0}
                    <div class="ewy-card usageInformation instanceInformation mirrorInformation ewy-flex-100">
                        <h1 class="ewy-title">{$Lang.usageInformation}</h1>
                        <div class="mt-4 mb-3">
                            <i class="bx bx-circle" style="color:#f0ad4e"></i> {$Lang.used_flow}：<span
                                    id="usedFlowSpan">-</span>
                            <i class="bx bx-circle" style="color:#34c38f"></i> {$Lang.residual_flow}：<span
                                    id="remainingFlow">-</span>
                        </div>
                        <div class="mb-4 ll-flex">
                            <div class="progress w-75">
                                <div class="progress-bar progress-bar-striped bg-secondary" id="totalProgress"
                                     role="progressbar"
                                     style="width: 100%" aria-valuenow="100" aria-valuemin="0" aria-valuemax="100">100%
                                </div>
                            </div>
                            <button type="button" class="btn btn-outline-secondary"
                                    id="orderFlowBtn"
                                    onclick="orderFlow($(this), '{$Think.get.id}')">{$Lang.order_flow}</button>
                        </div>
                    </div>
                {/if}

                <div class="ewy-card  ewy-flex-100">
                    <h1 class="ewy-title">{$Lang.instanceMonitoring}</h1>
                    <div class="chartInformation">
                        {if $Detail.module_chart}
                            {include file="includes/chart"}
                        {/if}
                    </div>
                </div>

            </div>
        </div>
    </div>

    {if $Detail.host_data.allow_upgrade_config || $Detail.host_data.allow_upgrade_product}
        <div class="tab-pane " id="profile1" role="tabpanel">
            <div class="container-fluid">
                {if $Detail.host_data.allow_upgrade_product}
                    <div class="row mb-3">
                        <div class="col-12">
                            <div class="bg-light  rounded card-body">
                                <div class="row">
                                    <div class="col-sm-3">
                                        <h5>{$Lang.upgrade_downgrade}</h5>
                                    </div>
                                    <div class="col-sm-6">
                                        <span>{$Lang.upgrade_downgrade_two}</span>
                                    </div>
                                    <div class="col-sm-3">
                                        <button type="button"
                                                class="btn btn-primary waves-effect waves-light float-right"
                                                id="upgradeProductBtn"
                                                onclick="upgradeProduct($(this), '{$Think.get.id}')">{$Lang.upgrade_downgrade}</button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                {/if}
                {if $Detail.host_data.allow_upgrade_config}
                    <div class="row mb-3">
                        <div class="col-12">
                            <div class="bg-light  rounded card-body">
                                <div class="row">
                                    <div class="col-sm-3">
                                        <h5>{$Lang.upgrade_downgrade_options}</h5>
                                    </div>
                                    <div class="col-sm-6">
                                        <span>{$Lang.upgrade_downgrade_description}</span>
                                    </div>
                                    <div class="col-sm-3">
                                        <button type="button"
                                                class="btn btn-primary waves-effect waves-light float-right"
                                                id="upgradeConfigBtn"
                                                onclick="upgradeConfig($(this), '{$Think.get.id}')">

                                            {$Lang.upgrade_downgrade_options}
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                {/if}
            </div>
        </div>
    {/if}

    {if $Detail.download_data}
        <div
                class="tab-pane {if !$Detail.module_chart && !$Detail.host_data.allow_upgrade_config && !$Detail.host_data.allow_upgrade_product}active{/if}"
                id="messages1" role="tabpanel">

            {include file="servicedetail/servicedetail-download"}

        </div>
    {/if}

    {foreach $Detail.module_client_area as $key=>$item}
        <div class="tab-pane {if $key==0 && !$Detail.module_chart && !$Detail.download_data && !$Detail.host_data.allow_upgrade_config && !$Detail.host_data.allow_upgrade_product}active{/if}"
             role="tabpanel" id="module_client_area_{$item.key}">
            <div style="min-height: 550px;width:100%">
                <script>
                    $.ajax({
                        url: '/provision/custom/content?id={$Think.get.id}&key={$item.key}'
                        , type: 'get'
                        , success: function (res) {
                            $('#module_client_area_{$item.key} > div').html(res);
                        }
                    })
                </script>
            </div>

        </div>
    {/foreach}

    {if $Detail.host_data.show_traffic_usage}
        <div
                class="tab-pane {if !$Detail.module_chart && !$Detail.host_data.allow_upgrade_config && !$Detail.host_data.allow_upgrade_product && !$Detail.download_data}active{/if}"
                id="dosage" role="tabpanel">

            <div class="row d-flex align-items-center">

                <div class="col-md-3">

                    <input class="form-control" type="date" id="startingTime">

                </div>

                <span>{$Lang.reach}</span>

                <div class="col-md-3">

                    <input class="form-control" type="date" id="endTime">

                </div>

            </div>

            <div class="w-100 h-100">

                <div style="height: 500px" class="chart_content_box w-100" id="usedChartBox"></div>

            </div>

        </div>
    {/if}
    <div
            class="tab-pane {if !$Detail.module_chart && !$Detail.host_data.allow_upgrade_config && !$Detail.host_data.allow_upgrade_product && !$Detail.download_data && !$Detail.host_data.show_traffic_usage && !$Detail.module_client_area}active{/if}"
            id="settings1" role="tabpanel">

        <!-- 日志 -->

    </div>
    <div class="tab-pane" id="finance" role="tabpanel">

        <!-- 财务 -->

    </div>

</div>
