{include file="includes/tablestyle"}
<div class="ewy-flex-column">
    <div class="tabs_table  ewy-flex-100">
        <div class="bgw">
            <div class="layui-elem-quote blue-theme alert-icon icon-msg">
                <p>{$Lang.onSiteReminders}</p>
            </div>
        </div>
        <div class="row ">
            <div class="col-12 mb-3">
                <button type="button" class="btn btn-danger waves-effect waves-light not-allowed" onclick="delMsg()"
                        id="delBtn" disabled style="margin-top: 4px;">{$Lang.delete}</button>
                <button type="button" class="btn btn-primary waves-effect waves-light not-allowed"
                        onclick="readMsg()"
                        id="readBtn" disabled style="margin-top: 4px;">{$Lang.mark_read}</button>
                <button id="allReadBtn" type="button" class="btn btn-primary waves-effect waves-light not-allowed"
                        onclick="allRead()" disabled
                        style="margin-top: 4px;">{$Lang.all_read}</button>
                <button id="allDelBtn" type="button" class="btn btn-danger waves-effect waves-light not-allowed"
                        onclick="allDel()" disabled
                        style="margin-top: 4px;">{$Lang.delete_all}</button>
            </div>
        </div>
        <div class="ewy-tabs-card ">
            <div class="ewy-tabs prevent Nobefore billingUrl">
                <a href="message?type=0"
                   class="ewy-tabs-item {if $Think.get.type=='0' or !$Think.get.type }active{/if}" value="">
                    <span> {$Lang.full_detail}</span>
                </a>
                {foreach $Setting.unread_nav as $navList}
                    <a href="message?type={$navList.id}"
                       class="ewy-tabs-item {if $Think.get.type==$navList.id }active{/if}"
                       data-id="{$navList.id}">
                        <span>  {$Lang[$navList.name]}
                            {if $navList.unread_num != '0'}
                                ({$navList.unread_num})
                            {/if}
							</span>
                    </a>
                {/foreach}
            </div>

        </div>
        <div class="card-body padding0">
            {include file="message/messagetabledata"}
        </div>
        <div class="tablemsg">
            {include file="includes/tablefooter" url="message"}
        </div>
    </div>
</div>

<script>
    // 表格多选
    $(function () {
        $("#customCheckHead").on('change', function () {
            if ($(this).is(':checked') && $('.row-checkbox').length) {
                $('#delBtn,#readBtn,#allReadBtn,#allDelBtn').removeAttr('disabled').removeClass('not-allowed');
            } else {
                $('#delBtn,#readBtn,#allReadBtn,#allDelBtn').attr('disabled', 'disabled').addClass('not-allowed');
            }
        })
        $('input[name="headCheckbox"]').on('change', function () {
            $('.row-checkbox').prop("checked", $(this).is(':checked'))
        });
        $('.row-checkbox').on('change', function () {
            $('input[name="headCheckbox"]').prop('checked', $('.row-checkbox').length === $('.row-checkbox:checked')
                .length)
            // 下面这个判断处理底部按钮的disabled
            if ($('.row-checkbox:checked').length) {
                $('#delBtn,#readBtn,#allReadBtn,#allDelBtn').removeAttr('disabled').removeClass('not-allowed');
            } else {
                $('#delBtn,#readBtn,#allReadBtn,#allDelBtn').attr('disabled', 'disabled').addClass('not-allowed');
            }
        });
    });
</script>
<script>
    // 获取所有勾选项的id
    const getCheckboxmsg = function () {
        // 勾选的id
        const ids = []
        // 所有表格内的checkbox
        const allCheck = [...$('.row-checkbox:checked')]
        for (const key in allCheck) {
            if (Object.hasOwnProperty.call(allCheck, key)) {
                const item = allCheck[key];
                ids.push(item.id.substring(11))
            }
        }
        return ids
    }

    // 多选删除消息
    function delMsg() {
        const ids = getCheckboxmsg()
        $.ajax({
            type: "get",
            url: '' + '/delete_messgage',
            data: {
                ids
            },
            success: function (data) {
                if (data.status == 200) {
                    toastr.success(data.msg)
                    location.reload()
                } else {
                    toastr.error(data.msg)
                }
            }
        });
    }

    // 多选阅读消息
    function readMsg() {
        const ids = getCheckboxmsg()
        $.ajax({
            type: "get",
            url: '' + '/read_messgage',
            data: {
                ids
            },
            success: function (data) {
                if (data.status == 200) {
                    toastr.success(data.msg)
                    location.reload()
                } else {
                    toastr.error(data.msg)
                }
            }
        });
    }

    // 全部已读
    function allRead() {
        $.ajax({
            type: "get",
            url: '' + '/read_messgage',
            data: {
                type: 0
            },
            success: function (data) {
                if (data.status == 200) {
                    toastr.success(data.msg)
                    location.reload()
                } else {
                    toastr.error(data.msg)
                }
            }
        });
    }

    // 全部删除
    function allDel() {
        $.ajax({
            type: "get",
            url: '' + '/delete_messgage',
            data: {
                type: 0
            },
            success: function (data) {
                if (data.status == 200) {
                    toastr.success(data.msg)
                    location.reload()
                } else {
                    toastr.error(data.msg)
                }
            }
        });
    }
</script>