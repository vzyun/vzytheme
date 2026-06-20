{include file="includes/tablestyle"}

{include file="includes/deleteConfirm"}
<div class="ewy-flex-column">
    <div class="tabs_table ewy-flex-100">
        <div class="ewy-tabs-card">
            <div class="ewy-tabs prevent billingUrl">
                <a class="ewy-tabs-item {if $Get.status == ''}active{/if}" value="">
                    <span>{$Lang.whole}</span>
                </a>
                <a class="ewy-tabs-item {if $Get.status == 'Unpaid'}active{/if}" value="Unpaid">
                    <span>{$Lang.unpaid}</span>
                </a>
                <a class="ewy-tabs-item {if $Get.status == 'Paid'}active{/if}" value="Paid">
                    <span>{$Lang.paid}</span>
                </a>
                <a class="ewy-tabs-item {if $Get.status == 'Cancelled'}active{/if}" value="Cancelled">
                    <span>{$Lang.cancelled}</span>
                </a>
                <a class="ewy-tabs-item {if $Get.status == 'Refunded'}active{/if}" value="Refunded">
                    <span>{$Lang.refunded}</span>
                </a>
            </div>
            <div class="card-body">
                <form action="combinebilling">
        <!-- Arco Table migration -->
        <script>
            // 把 PHP 变量转为 JSON，交给 Arco Table 使用
            const billingData = {$Billing|json_encode|raw};
            const billingColumns = [
                { title: '{$Lang.bill_no}', dataIndex: 'id', render: (text, record) => `<a href="viewbilling?id=${record.id}"><span class="badge badge-light"># ${record.id}</span></a>` },
                { title: '{$Lang.type}', dataIndex: 'type_zh' },
                { title: '{$Lang.amount_money}', dataIndex: 'subtotal' },
                { title: '{$Lang.payment_time}', dataIndex: 'paid_time', render: (text) => text ? new Date(text).toLocaleString() : '-' },
                { title: '{$Lang.payment_zh}', dataIndex: 'payment_zh', render: (text) => text || '-' },
                { title: '{$Lang.overdue_time}', dataIndex: 'due_time', render: (text) => text ? new Date(text).toLocaleString() : '-' },
                { title: '{$Lang.state}', dataIndex: 'status', render: (text, record) => `<span class="status badge status-${text.toLowerCase()}">${record.status_zh.name}</span>` },
                { title: '{$Lang.operating}', dataIndex: 'actions', render: (text, record) => {
                    let ops = `<a href="viewbilling?id=${record.id}" class="text-success mr-2"><i class="fas fa-eye"></i> {$Lang.see}</a>`;
                    if (record.status === 'Unpaid') {
                        ops += `<a href="javascript: payamount(${record.id});" class="text-primary mr-2"><i class="fas fa-check-circle"></i> {$Lang.payment}</a>`;
                        ops += `<a href="javascript: deleteConfirm('invoices', '{$Lang.delete_bill}', '{$Lang.want_delete_the_bill}', {id: ${record.id}, token: '{$Token}'});" class="text-danger"><i class="fas fa-times-circle"></i> {$Lang.delete}</a>`;
                    }
                    return ops;
                } }
            ];
        </script>
        <arco-table :data="billingData" :columns="billingColumns" pagination="false" border="true" style="width:100%;">
        </arco-table>
        <!-- 表单底部调用保持，供合并付款等功能 -->
        <div class="table-footer">
            <div class="table-tools ">
                <button class="btn btn-primary mr-1 " disabled id="readBtn" type="submit">{$Lang.consolidated_payment}</button>
                <span id="pay-combine">{$Lang.you_have}{$Count}{$Lang.paid_total}{$Total_money}{$Lang.element}<span>
            </div>
            <div class="table-pagination">
                <div class="table-pageinfo mr-2">
                    <span>{$Lang.common} {$Total} {$Lang.strips}</span>
                    <span class="mx-2">
              {$Lang.each_page}
              <select name="" id="limitSel">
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
                </form>
            </div>
        </div>
    </div>

    {include file="includes/paymodal"}


    <script>
        var _url = '';
        var status = '{$Think.get.status}'
        // 排序
        $('.bg-light .pointer').on('click', function () {
            var sort = '{$Think.get.sort}'
            location.href = 'billing?status={$Think.get.status}&sort=' + (sort == 'desc' ? 'asc' : 'desc') + '&orderby=' + $(this).attr('prop') + '&page={$Think.get.page}&limit={$Think.get.limit}'
        })
        //排序样式
        changeStyle()

        function changeStyle() {
            $('.bg-light th.pointer').children().children().css('color', 'rgba(0, 0, 0, 0.1)')
            var sort = '{$Think.get.sort}'
            let orderby = '{$Think.get.orderby}'
            let index,
                n
            if (orderby === 'id') {
                n = 0
            } else if (orderby === 'subtotal') {
                n = 1
            } else if (orderby === 'paid_time') {
                n = 2
            } else if (orderby === 'due_time') {
                n = 3
            } else if (orderby === 'status') {
                n = 4
            }
            if (sort === 'desc') {
                index = 1 + 2 * n
            } else if (sort === 'asc') {
                index = 0 + 2 * n
            }
            $('.bg-light th.pointer').children().children().eq(index).css('color', 'rgba(0, 0, 0, 0.8)')
        }


        // 每页数量选择改变
        $('#limitSel').on('change', function () {
            location.href = '/billing?keywords={$Think.get.keywords}&sort={$Think.get.sort}&orderby={$Think.get.orderby}&page=1&limit=' + $('#limitSel').val()

        })

        $('.billingUrl .ewy-tabs-item').on('click', function () {
            location.href = '/billing?status=' + $(this).attr('value') + '&sort={$Think.get.sort}&orderby={$Think.get.orderby}&page=1&limit={$Think.get.limit}'
        })
    </script>
    <script src="/themes/clientarea/default/assets/js/billing.js?v={$Ver}"></script>
