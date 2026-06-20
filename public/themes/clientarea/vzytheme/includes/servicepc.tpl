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
        $('#searchInp').val('{$Think.get.keywords}')

        $('#searchInp').on('keydown', function (e) {
            if (e.keyCode == 13) {
                location.href = 'service?groupid={$Think.get.groupid}&keywords=' + $('#searchInp').val() +
                    '&sort={$Think.get.sort}&orderby={$Think.get.orderby}&page={$Think.get.page}&limit={$Think.get.limit}'
            }
        })
        $('#searchIcon').on('click', function () {
            location.href = 'service?groupid={$Think.get.groupid}&keywords=' + $('#searchInp').val() +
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
<div class="ewy-flex-container Product-table">
    <div class="ewy-flex-100 ">
        <div class="bgw">
            <div class="layui-elem-quote blue-theme">
                <p>温馨提示：</p>
                <p>1、云服务器购买完成后，云服务器部署需要等待2-10分钟！</p>
                <p>2、云服务器购买后7天内支持退订（7天内购买IP、购买存储后云服务器不支持退订），超过7天将无法退订。 </p>
            </div>
        </div>
        <div class="table-header">
            <div class="table-filter">
                <div class="row">
                    <div class="col operationButtons not-allowed" id="bulkOperation">
                        {if (isset($nav_info.orderFuc) && $nav_info.orderFuc)}
                            <a href="{$nav_info.orderFucUrl}"
                               class="btn btn-primary">{$Lang.ordering_products}</a>
                        {/if}
                        <select class="selectpicker" id="statusSel" data-style="btn-default"
                                title="{$Lang.please_select_status}" multiple>
                            {foreach $Service.domainstatus as $key => $list}
                                <option value="{$key}">{$Lang['domainstatus_select_'.strtolower($key)]}</option>
                            {/foreach}
                        </select>

                        <button disabled class="btn renew btn-outline-primary not-allowed ewy-row-txt"
                                id="readBtn">{$Lang.renew}</button>
                        <a class="btn batch btn-outline-primary ewy-row-txt" href="#"
                           onclick="handleOperating('on')">{$Lang.batch_operation}</a>
                        <a class="btn batch btn-outline-primary ewy-row-txt" href="#"
                           onclick="handleOperating('off')">{$Lang.shut_down}</a>
                        <a class="btn batch btn-outline-primary ewy-row-txt" href="#"
                           onclick="handleOperating('reboot')">{$Lang.restart}</a>
                        <a disabled class="btn batch btn-outline-primary ewy-row-txt" href="#"
                           onclick="handleOperating('hard_off')">{$Lang.hard_shutdown}</a>
                        <a disabled class="btn batch btn-outline-primary ewy-row-txt" href="#"
                           onclick="handleOperating('hard_reboot')">{$Lang.hard_restart}</a>
                    </div>
                </div>
            </div>
            <!-- wyh 20210331 增加产品转移hook模板template_after_service_domainstatus_selected-->
            {php}$hooks=hook('template_after_service_domainstatus_selected');{/php}
            {if $hooks}
                {foreach $hooks as $item}
                    {$item}
                {/foreach}
            {/if}
            <!-- 结束 -->
            <div class="table-search">
                <div class="row justify-content-end">
                    <div class="col-sm-6">
                        <div class="search-box">
                            <div class="position-relative">
                                <input type="text" class="form-control" id="searchInp"
                                       placeholder="{$Lang.search_by_keyword}">
                                <i class="bx bx-search-alt search-icon" id="searchIcon"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="table-container tabs_table">

            <div class="server-area">
                {foreach $service_nav as $key => $vo}
                    <a class="server-area-item  {$vo.active}" href="/{$vo.url}">
                        {if $vo.active}<i class="Uicon icon-qiye"></i>{/if}
                        <span>{$vo.name}</span>
                    </a>
                {/foreach}
            </div>

            <div class="card-body padding0">
                <table class="table tablelist">
                    <colgroup>
                        <col width="50px">
                        <col>
                        <col>
                        <col>
                        <col>
                        <col>
                        <col>
                        <col width="8%">
                    </colgroup>
                    <thead class="bg-light">
                    <tr>
                        <th class="checkbox">
                            <div class="custom-control custom-checkbox mb-3">
                                <input type="checkbox" name="headCheckbox" class="custom-control-input"
                                       id="customCheck">
                                <label class="custom-control-label" for="customCheck"></label>
                            </div>
                        </th>
                        <th>{$Lang.product}/主机名</th>
                        <th class="pointer" prop="domainstatus">
                            <span>{$Lang.state}</span>
                            <span class="text-black-50 d-inline-flex flex-column justify-content-center ml-1 offset-3">
									<i class="bx bx-caret-up"></i>
									<i class="bx bx-caret-down"></i>
								</span>
                        </th>
                        <th class="pointer" prop="dedicatedip">
                            <span>IP</span>
                            <span class="text-black-50 d-inline-flex flex-column justify-content-center ml-1 offset-3">
									<i class="bx bx-caret-up"></i>
									<i class="bx bx-caret-down"></i>
								</span>
                        </th>

                        <th class="pointer" prop="nextduedate">
                            <span><i class="Uicon icon-jilu1"></i>{$Lang.due_date}</span>
                            <span class="text-black-50 d-inline-flex flex-column justify-content-center ml-1 offset-3">
									<i class="bx bx-caret-up"></i>
									<i class="bx bx-caret-down"></i>
								</span>
                        </th>

                        <th>{$Lang.cost}</th>
                        <th>{$Lang.system}</th>
                        <th>{$Lang.remarks}</th>
                        <th>{$Lang.operating}</th>
                    </tr>
                    </thead>
                    <tbody id="serviceTbody">
                    {if $Service.list}
                        {foreach $Service.list as $list}
                            <tr>
                                <td>
                                    <div class="custom-control custom-checkbox mb-3">
                                        <input type="checkbox" class="custom-control-input row-checkbox"
                                               id="customCheck{$list.id}"
                                               data-status="{$list.domainstatus}">
                                        <label class="custom-control-label" for="customCheck{$list.id}"></label>
                                    </div>
                                </td>

                                <td>
                                    <a href=" servicedetail?id={$list.id}" class="text-dark">
                                        <strong>{$list.productname}</strong>
                                    </a><br/>
                                    <small class="text-muted">{$list.domain}</small>
                                </td>

                                <td style="position:relative">

                                    <div class="dots" id="service{$list.id}" style="display:none" data-toggle="tooltip"
                                         data-placement="top"
                                         title="{$Lang.please_wait_a_moment}..."
                                         onclick="getSingleStatus('{$list.id}')">
                                    </div>
                                    <span class="productIstatus badge-pill
                                    sk{$productset.btnstatus}-status-{$list.domainstatus|strtolower}">
                                        {$Lang['domainstatus_select_'.strtolower($list.domainstatus)]}
                                    </span>
                                </td>
                                <td>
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

                                </td>
                                <td>
                                    {if $list.cycle_desc != '一次性' && $list.cycle_desc != '免费'}
                                        <span class="productexpire">
                                            {assign name="productexpire" value=":expire_time($list.nextduedate)"}
                                            <p>{$list.nextduedate|date="Y-m-d"}</p>
                                            <p class="expirationReminder {$productexpire.class}">
                                                ({$productexpire.text})
                                            </p>
                                        </span>
                                        {if $list.host_cancel != ''}
                                            <span class="bx bxs-error-circle text-danger" data-toggle="popover"
                                                  data-trigger="hover"
                                                  title="{$Lang.disable_and_remove_the_product}" data-html="true"
                                                  data-content="{$Lang.cancellation_time}：{$list.host_cancel.type}<br>{$Lang.cancelreason}：{$list.host_cancel.reason}"></span>
                                        {/if}
                                    {else}-
                                    {/if}
                                </td>
                                <td>
                                    <div>
                                        {if $list.billingcycle != 'free' && $list.billingcycle != 'ontrial'}
                                            {$list.price_desc}/{if is_null($Lang[$list.billingcycle])}{$list.billingcycle}{else}{$Lang[$list.billingcycle]}{/if}
                                        {else}
                                            {$Lang[$list.billingcycle]}
                                        {/if}
                                    </div>
                                    <div class="text-black-50">
                                        {if $list.initiative_renew && $list.billingcycle != 'free' && $list.billingcycle != 'onetime'}{$Lang.automatic_renewal_of_balance}{/if}
                                    </div>
                                </td>
                                <!-- 系统 -->
                                <td class="systemOs">
                                    {if $list.os_url}
                                        {assign name="osheight" value="22"}
                                        {if $list.svg}
                                            <img width="{$osheight}" height="{$osheight}"
                                                 src="/upload/common/system/{$list.svg}.svg"
                                                 alt="">
                                        {else}
                                            <img width="{$osheight}" height="{$osheight}"
                                                 src="/upload/common/system/{$list.os_url|getOsSvg}.svg"
                                                 alt="">
                                        {/if}
                                        {assign name="ostext" value="$list.os|default='$os_url'"}
                                        <span data-toggle="popover" data-trigger="hover"
                                              data-content="{$list.os|default='$os_url'}">
                                           {:remove_str($ostext)}
                                       </span>
                                    {else}
                                        -
                                    {/if}
                                </td>
                                <td class="remarks">
                                    {if $list.notes}{$list.notes}{else}-{/if}
                                    <i class="bx bx-edit-alt pointer text-primary"
                                       onclick="editNotesHandleClick('{$list.id}', '{$list.notes}')"></i>
                                </td>
                                <td class="operation">

                                    <a href="servicedetail?id={$list.id}"
                                       class="btn btn-sm btn-primary ">
                                        <i class="Uicon icon-daima2"></i>
                                        {$Lang.operationPanel}
                                    </a>
                                </td>
                            </tr>
                        {/foreach}
                    {else}
                        <tr>
                            <td colspan="12">
                                <div class="no-data">{$Lang.nothing}</div>
                            </td>
                        </tr>
                    {/if}
                    </tbody>
                </table>
            </div>
            <!-- 表单底部调用开始 -->
            <div class="ewy-table-footer">
                <div class="ewy-table-quantity">
                    <span>{$Lang.common} {$Total} {$Lang.strips}</span>
                </div>
                <div class="table-pagination">
                    <div class="table-pageinfo mr-2">
                            <span class="paging">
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
						</span>
                    </div>
                    <ul class="pagination pagination-sm">
                        {$Pages}
                    </ul>
                </div>
            </div>
        </div>

    </div>

    <style>

    </style>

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

    <script>
        $(document).ready(function() {
            var serviceList = {:json_encode($Service.list)};
            productManagement(serviceList);
        });
    </script>

    <script src="/themes/clientarea/default/assets/libs/clipboard/clipboard.min.js?v={$Ver}"></script>