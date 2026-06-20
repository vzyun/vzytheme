<!-- start：资源列表 -->
<div class=" user-center_resources">
    <table class="table tablelist mb-0">
        <colgroup>
            <col width="25%">
            <col width="25%">
            <col width="25%">
            <col width="15%">
            <col width="10%">
        </colgroup>
        <thead class="bg-light">
        <tr>
            <th>{$Lang.machine_status}</th>
            <th>{$Lang.host_name}</th>
            <th>IP</th>
            <th>{$Lang.cost}</th>
            <th class="pointer" prop="nextduedate">{$Lang.due_date}
                <span class="text-black-50 d-inline-flex flex-column justify-content-center ml-1 offset-3">
            <i class="bx bx-caret-up"></i>
            <i class="bx bx-caret-down"></i>
          </span>
            </th>

        </tr>
        </thead>
        <tbody>
        {if $ClientArea.hostlist}
            {foreach $ClientArea.hostlist as $list}
                <tr>
                    <td scope="row">
                        <span class="user-center_dot mr-1 bg-success"></span>
                        {$list.domainstatus_desc}
                    </td>
                    <td>
                        <a href="servicedetail?id={$list.id}" class="text-dark">
                            {$list.productname}
                            <span class="instanceName">
                                ({$list.domain})
                            </span>
                        </a>
                    </td>
                    <td>{$list.dedicatedip}</td>
                    <td>{if $list.billingcycle!="free"}{$list.price_desc}/{$list.cycle_desc}{else}{$list.cycle_desc}{/if}</td>
                    <td>{if $list.billingcycle!="free" && $list.cycle_desc!='一次性'}{$list.nextduedate|date="Y-m-d H:i"}{else} - {/if}</td>
                </tr>
            {/foreach}
        {else}
            <tr>
                <td colspan="8">
                    <div class="no-product" style="height: 200px;">
                        <i class="icon-status-blank"></i>
                        <a class="desc-text">{$Lang.nothing_content}</a>
                    </div>
                </td>
            </tr>
        {/if}
        </tbody>
    </table>
</div>

<script>
    $(function () {
        // 排序
        $('.bg-light th').on('click', function () {
            if (!$(this).attr('prop')) return false
            getSourceList('sort', $(this).attr('prop'))

        })
        //改变排序样式
        changeStyle()

        function changeStyle() {
            $('.bg-light th.pointer span').children().css('color', 'rgba(0, 0, 0, 0.1)')
            let index
            let sort = localStorage.getItem('sort')
            if (sort === 'desc') {
                index = 1
            } else if (sort === 'asc') {
                index = 0
            }
            $('.bg-light th.pointer span').children().eq(index).css('color', 'rgba(0, 0, 0, 0.8)')
        }


        // 每页数量选择改变
        $('#sourcelimitSel').on('change', function () {
            getSourceList('limit')
        })

        // 分页
        $('.page-link').on('click', function (e) {
            e.preventDefault()
            $.get('' + $(this).attr('href'), function (data) {
                $('#sourceListBox').html(data)
            })
        })
    })

    function getSourceList(searchType, orderby) {
        // 搜索条件
        var searchObj = {
            action: 'list'
        }

        if (searchType == 'sort') {
            searchObj.sort = (localStorage.getItem('sort') == 'asc') ? 'desc' : 'asc'
            localStorage.setItem('sort', searchObj.sort)
            searchObj.orderby = orderby
        }
        if (searchType == 'limit') {
            searchObj.limit = $('#sourcelimitSel').val()
            searchObj.page = 1
        }
        $.ajax({
            type: "get",
            url: '' + '/clientarea',
            data: searchObj,
            success: function (data) {
                $('#sourceListBox').html(data)
            }
        });
    }
</script>
