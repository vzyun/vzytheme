{include file="includes/tablestyle"}
<script>
    $(function () {
        var action = '{$Think.get.action}'
        $('#accountsRecordSel').val(action == 'credit_record' ? 'credit_record' : (action == 'credit_limit' ? 'credit_limit' : 'accounts_record'))

        $('#accountsRecordSel').on('change', function () {
            location.href = 'transaction?action=' + $('#accountsRecordSel').val()
        });

        // 排序
        var action = '{$Think.get.action}'
        $('.bg-light th').on('click', function () {
            var sort = '{$Think.get.sort}'
            location.href = 'transaction?action=' + (action || 'accounts_record') + '&sort=' + (sort == 'desc' ? 'asc' : 'desc') + '&orderby=' + $(this).attr('prop') + '&page={$Think.get.page}&limit={$Think.get.limit}'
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
            } else if (orderby === 'invoice_id' || orderby === 'num') {
                n = 1
            } else if (orderby === 'amount_in' || orderby === 'amount_out' || orderby === 'create_time') {
                n = 2
            } else if (orderby === 'transaction_time' || orderby === 'pay_time') {
                n = 3
            } else if (orderby === 'trans_id') {
                n = 4
            }
            if (sort === 'desc') {
                index = 1 + 2 * n
            } else if (sort === 'asc') {
                index = 0 + 2 * n
            }
            $('.bg-light th.pointer').children().children().eq(index).css('color', 'rgba(0, 0, 0, 0.8)')
        }
    })
</script>
<div class="ewy-flex-column">
    <div class="tabs_table ewy-flex-100">
        <div class="billSearch">
            {if $Think.get.action=='accounts_record' || $Think.get.action=='credit_record' || $Think.get.action=='credit_limit' || !$Think.get.action}
                <select class="form-control selectpicker" id="accountsRecordSel"
                        title="{$Lang.please_select}付款类型"
                        style="width: 150px">
                    <option value="accounts_record">{$Lang.transaction_flow}</option>
                    <option value="credit_record">{$Lang.balance}</option>
                    {if $Userinfo.user.is_open_credit_limit==1}
                        <option value="credit_limit">{$Lang.credit_amount}</option>
                    {/if}
                </select>
            {/if}
        </div>

        <div class="ewy-tabs-card">
            <div class="ewy-tabs prevent billingUrl">
                <a class="ewy-tabs-item {if $Think.get.action=='accounts_record' or $Think.get.action=='credit_record' or $Think.get.action=='credit_limit' or !$Think.get.action }active{/if}"
                   value=""
                   href="transaction?action=accounts_record&sort={$Think.get.sort}&orderby={$Think.get.orderby}&page={$Think.get.page}&limit={$Think.get.limit}"
                >
                    <span>{$Lang.records_of_consumption}</span>
                </a>
                <a class="ewy-tabs-item  {if $Think.get.action=='recharge_record' }active{/if}"
                   value=""
                   href="transaction?action=recharge_record&sort={$Think.get.sort}&orderby={$Think.get.orderby}&page={$Think.get.page}&limit={$Think.get.limit}"
                >
                    <span>{$Lang.recharge_record}</span>
                </a>
                <a class="ewy-tabs-item {if $Think.get.action=='refund_record' }active{/if}"
                   value=""
                   href="transaction?action=refund_record&sort={$Think.get.sort}&orderby={$Think.get.orderby}&page={$Think.get.page}&limit={$Think.get.limit}"
                >
                    <span>{$Lang.refund_record}</span>
                </a>
                <a class="ewy-tabs-item {if $Think.get.action=='withdraw_record' }active{/if}"
                   href="transaction?action=withdraw_record&sort={$Think.get.sort}&orderby={$Think.get.orderby}&page={$Think.get.page}&limit={$Think.get.limit}"
                   value="">
                    <span>{$Lang.withdrawal_record}</span>
                </a>

            </div>
            <div class="card tabs_table">
                <div class="card-body">
                    <div class="table-container">
                        <div class="table-responsive">
                            {if $Think.get.action=='accounts_record' or !$Think.get.action }
                                {include file="transaction/accounts_record"}
                            {elseif $Think.get.action=='credit_record'}
                                {include file="transaction/credit_record"}
                            {elseif $Think.get.action=='credit_limit'}
                                {include file="transaction/credit_limit"}
                            {elseif $Think.get.action=='recharge_record'}
                                {include file="transaction/recharge_record"}
                            {elseif $Think.get.action=='refund_record'}
                                {include file="transaction/refund_record"}
                            {elseif $Think.get.action=='withdraw_record'}
                                {include file="transaction/withdraw_record"}
                            {/if}
                        </div>
                        <!-- 表单底部调用开始 -->
                        {include file="includes/tablefooter" url='transaction'}
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="/themes/clientarea/default/assets/libs/clipboard/clipboard.min.js?v={$Ver}"></script>
