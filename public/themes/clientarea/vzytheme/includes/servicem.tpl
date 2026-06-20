{include file="includes/tablestyle"}
{include file="includes/pop"}
<script>
    $(function () {
        // 状态筛选
        var parmas = []
        var urlParams = '{:implode(',', $Think.get.domain_status)}';
        var statusSelected = urlParams.split(',')
        if (!statusSelected[0]) {
            statusSelected = ['Pending', 'Active', 'Suspended']
        }


        $('#statusSel').selectpicker('val', statusSelected)
        $('#statusSel').on('change', function () {

            statusSelected = $('#statusSel').val()
            statusSelected.forEach(item => {
                parmas += '&domain_status[]=' + item
            })

            location.href = 'service?groupid={$Think.get.groupid}' + parmas
        });

        // 关键字搜索
        $('#searchIP').val('{$Think.get.keywords}')

        $('#searchSubmit').on('click', function () {
            location.href = 'service?groupid={$Think.get.groupid}&keywords=' + $('#searchIP').val() +
                '&sort={$Think.get.sort}&orderby={$Think.get.orderby}&page={$Think.get.page}&limit={$Think.get.limit}'
        });
        // 设置样式

        // 排序
        $('.bg-light th:not(.checkbox)').on('click', function () {
            var sort = '{$Think.get.sort}'
            location.href = 'service?groupid={$Think.get.groupid}&keywords={$Think.get.keywords}&sort=' + (sort ==
                'desc' ? 'asc' : 'desc') + '&orderby=' + $(this).attr('prop') +
                '&page={$Think.get.page}&limit={$Think.get.limit}'
        })
        var url = 'service?groupid={$Think.get.groupid}'

        // 每页数量选择改变
        $('#limitSel').on('change', function () {
            location.href = url + '&keywords={$Think.get.keywords}&sort={$Think.get.sort}&orderby={$Think.get.orderby}&page=1&limit=' + $('#limitSel').val()
        })


        changeStyle()

        function changeStyle() {
            $('.text-black-50.d-inline-flex.flex-column.justify-content-center.ml-1.offset-3').children().css('color', 'rgba(0, 0, 0, 0.1)')
            var sort = '{$Think.get.sort}'
            var orderby = '{$Think.get.orderby}'
            let index
            if (orderby === 'domainstatus') {
                if (sort === 'desc') {
                    index = 1
                } else if (sort === 'asc') {
                    index = 0
                }
            } else if (orderby === 'nextduedate') {
                if (sort === 'desc') {
                    index = 3
                } else if (sort === 'asc') {
                    index = 2
                }
            }
            $('.text-black-50.d-inline-flex.flex-column.justify-content-center.ml-1.offset-3').children().eq(index).css('color', 'rgba(0, 0, 0, 0.8)')
        }

        $('#modifyNotesSubmit').on('click', function () {
                $.ajax({
                    type: "POST",
                    url: '' + '/host/remark',
                    data: {
                        id: rowId,
                        remark: $('#notesInp').val()
                    },
                    success: function (data) {
                        toastr.success(data.msg)
                        $('#modifyNotesModal').modal('hide')
                        location.reload()
                    }
                });
            }
        );
    })
</script>
<div class="ewy-flex-container productTable_m">
    <div class="ewy-flex-100 ">
        {if $Service.list}
            {foreach $Service.list as $list}
                {assign name="isactive" value=":isactive($list.domainstatus)"}
                {assign name="issuspendactive" value=":issuspendactive($list.domainstatus)"}
                <div class="service-card">
                    <div class="service-card-header">
                        <div class="instanceInformation-m">
                            {if $list.os_url}
                                {assign name="osheight" value="30"}
                                {if $list.svg}
                                    <img width="{$osheight}" height="{$osheight}"
                                         src="/upload/common/system/{$list.svg}.svg"
                                         alt="">
                                {else}
                                    <img width="{$osheight}" height="{$osheight}"
                                         src="/upload/common/system/{$list.os_url|getOsSvg}.svg"
                                         alt="">
                                {/if}
                            {/if}
                            <div>
                                <a href="servicedetail?id={$list.id}" class="service-name">{$list.productname}</a>
                                <div class="service-domain">
                                    {$list.domain}
                                    <span class=" productstate-m t-{$list.domainstatus|strtolower}">
                                     ({$Lang['domainstatus_select_'.strtolower($list.domainstatus)]})
                                    </span>
                                </div>
                            </div>
                        </div>
                        <div>
                        </div>
                    </div>
                    <div class="service-card-row">

                        <div class="service-detail">
                            <span class="label">实例信息</span>
                            <div class="service-ip">
                                {if $isactive}
                                    <div class="instance-state">
                                    <span class="bx bx-loader" id="service{$list.id}"
                                          title="{$Lang.please_wait_a_moment}"
                                          onclick="getSingleStatus('{$list.id}','{$client}')
                                                  "></span>
                                        <p class="status-text" id="servicestatus{$list.id}">_</p>
                                    </div>
                                {/if}

                                {if $list.dedicatedip}
                                    {if ($list.assignedips && count($list.assignedips) > 1)}
                                        <span data-toggle="popover" data-trigger="hover" title="" data-html="true"
                                              data-content="
											<button type='button' class='btn btn-primary'>{$Lang.copy}</button>
											{foreach $list.assignedips as $item}
											<div>{$item}</div>
											{/foreach}
										">
                                     {assign name="copyip" value="$list.assignedips|join='，'"}
											<span class="iptd"
                                                  id="ips{$list.id}">{$list.dedicatedip} ({$list.assignedips|count}) </span>
										</span>
                                    {else}
                                        {assign name="copyip" value="$list.dedicatedip"}
                                        <span>{$list.dedicatedip}</span>
                                    {/if}
                                    <i class="btnCopy Uicon icon-fuzhi1" data-toggle="popover" data-trigger="hover"
                                       data-content="复制" data-clipboard-text="{$copyip}"></i>
                                {else}
                                    -
                                {/if}
                            </div>
                        </div>
                        <div class="service-detail">
                            <span class="label">{$Lang.dueDate}</span>
                            <div class="service-expiry">
                                {if $list.cycle_desc != '一次性' && $list.cycle_desc != '免费'}

                                    {assign name="productexpire" value=":expire_time($list.nextduedate)"}
                                    <p>{$list.nextduedate|date="Y-m-d"}</p>
                                    <p class="expirationReminder {$productexpire.class}">
                                        ({$productexpire.text})
                                    </p>
                                    {if $list.host_cancel != ''}
                                        <span class="cancel-indicator"
                                              title="{$Lang.disable_and_remove_the_product}">{$Lang.cancellation_time}: {$list.host_cancel.type} - {$Lang.cancelreason}: {$list.host_cancel.reason}</span>
                                    {/if}
                                {else}
                                    <span>-</span>
                                {/if}
                            </div>
                        </div>
                        <div class="service-detail">
                            <span class="label">{$Lang.billingCycle}</span>
                            <div class="service-billing">
                                <span class="billing-cycle">{$list.price_desc}/{if is_null($Lang[$list.billingcycle])}{$list.billingcycle}{else}{$Lang[$list.billingcycle]}{/if}</span>
                                <span class="automatic-renewal">{if $list.initiative_renew && $list.billingcycle != 'free' && $list.billingcycle != 'onetime'}{$Lang.automatic_renewal_of_balance}{/if}</span>
                            </div>
                        </div>

                        <div class="service-detail">
                            <span class="label">{$Lang.remarksInfo}</span>
                            <div class="service-notes">
                                <span class="notes-text">{if $list.notes}{$list.notes}{else}-{/if}</span>
                                <i class="bx bx-edit-alt pointer text-primary"
                                   onclick="editNotesHandleClick('{$list.id}', '{$list.notes}')"></i>
                            </div>
                        </div>
                        <div class="service-detail">
                            <span class="label">{$Lang.instanceOperation}</span>
                            <div class="service-operation">
                                {if $issuspendactive }
                                <a href="/mulitrenew?&host_ids[]={$list.id}" class="btn btn-outline-default">
                                    {$Lang.renew}</a>
                                {/if}
                                <a href="servicedetail?id={$list.id}" class="btn btn-outline-primary">
                                    {$Lang.enterPanel}</a>
                            </div>
                        </div>
                    </div>
                </div>
            {/foreach}

        {else}
            <tr>
                <td colspan="12">
                    <div class="no-data">{$Lang.nothing}</div>
                </td>
            </tr>
        {/if}
    </div>
    <!-- 表单底部调用开始-->
    {if $Total}
    <div class="ewy-table-footer-m">
        <div class="table-pagination-m">
            <div class="quantity-m">
                <span>{$Lang.common} {$Total} {$Lang.strips}</span>
            </div>
            {$Lang.each_page}
            <select class="selectpicker" id="limitSel" data-style="btn-default"  >
                <option value="5" {if $Limit==5}selected{/if}>5</option>
                <option value="10" {if $Limit==10}selected{/if}>10</option>
                <option value="15" {if $Limit==15}selected{/if}>15</option>
                <option value="20" {if $Limit==20}selected{/if}>20</option>
                <option value="50" {if $Limit==50}selected{/if}>50</option>
                <option value="100" {if $Limit==100}selected{/if}>100</option>
            </select>
            {$Lang.strips}
        </div>
        <ul class="pagination pagination-sm">
            {$Pages}
        </ul>
    </div>
        {else}

    {/if}

</div>

<!-- 修改备注弹窗 -->
<div class="modal fade" id="modifyNotesModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalCenterTitle"
     aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">  {$Lang.modifyRemarks}</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                    <div class="form-group row">
                        <label class="col-sm-3 col-form-label text-right">{$Lang.remarks}</label>
                        <div class="col-sm-8">
                            <input type="textarea" class="form-control" id="notesInp" placeholder="{$Lang.pleaseEnterANote}"
                                   required/>
                        </div>
                    </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-outline-light" data-dismiss="modal">{$Lang.cancel}</button>
                <button type="button" class="btn btn-primary mr-2" id="modifyNotesSubmit">{$Lang.determine}</button>
            </div>
        </div>
    </div>
</div>

<!--搜索弹窗-->
<div class="modal fade" id="searchModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalCenterTitle"
     aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">{$Lang.instanceSearch}</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <form id="modifyNotesForm" class="needs-validation" novalidate>
                    <div class="form-group row">
                        <div class="col-sm-8">
                            <input type="textarea" class="form-control" id="searchIP"
                                   placeholder="{$Lang.pleaseEnterTheIPOrInstanceName}"
                                   required/>
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-outline-light" data-dismiss="modal">{$Lang.cancel}</button>
                <button type="button" class="btn btn-primary mr-2" id="searchSubmit">{$Lang.search}</button>
            </div>
        </div>
    </div>
</div>

<!--筛选弹窗-->
<div class="modal fade" id="screenModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalCenterTitle"
     aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">{$Lang.statusFilter}</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                    <div class="form-group row">
                        <div class="col-sm-8">
                            <select class="selectpicker" id="statusSel" data-style="btn-default"
                                    title="{$Lang.please_select_status}" multiple>
                                {foreach $Service.domainstatus as $key => $list}
                                    <option value="{$key}">{$Lang['domainstatus_select_'.strtolower($key)]}</option>
                                {/foreach}
                            </select>
                        </div>
                    </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-outline-light" data-dismiss="modal">{$Lang.cancel}</button>
            </div>
        </div>
    </div>
</div>

<script>
    $(document).ready(function () {
        var serviceList = {:json_encode($Service.list)};
        productManagement(serviceList, 'wap');
    });
</script>

<script src="/themes/clientarea/default/assets/libs/clipboard/clipboard.min.js?v={$Ver}"></script>