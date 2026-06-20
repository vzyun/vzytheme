{include file="includes/tablestyle"}
<div class="ewy-flex-column">
    <div class="tabs_table ewy-flex-100">
        <div class="logSearch">
            {include file="includes/tablesearch" url="apilog"}
        </div>
        <div class="ewy-tabs-card">
            <div class="ewy-tabs prevent billingUrl">
                <a class="ewy-tabs-item" href="/systemlog">
                    <span>{$Lang.system_log}</span>
                </a>
                <a class="ewy-tabs-item" href="/loginlog">
                    <span>{$Lang.log_in}</span>
                </a>
                <a class="ewy-tabs-item active" href="/apilog">
                    <span>{$Lang.api_log}</span>
                </a>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table tablelist">
                        <colgroup>
                            <col width="50%">
                            <col>
                            <col>
                            <col>
                        </colgroup>
                        <thead class="bg-light">
                        <tr>
                            <th>
                                <span>{$Lang.operation_details}</span>
                            </th>
                            <th class="pointer" prop="create_time">
                                <span>{$Lang.operation_time}</span>
                                <span class="text-black-50 d-inline-flex flex-column justify-content-center ml-1 offset-3">
									<i class="bx bx-caret-up"></i>
									<i class="bx bx-caret-down"></i>
								</span>
                            </th>
                            <th>
                                <span>{$Lang.ip_address}</span>
                            </th>

                            <th>
                                <span>{$Lang.operator}</span>
                            </th>
                        </tr>
                        </thead>
                        <tbody>
                        {if $APILog}
                            {foreach $APILog as $list}
                                <tr>
                                    <td class="operation_details"
                                        data-toggle="popover" data-trigger="hover"
                                        data-content="{$list.description}"
                                    >
                                        {$list.description}
                                        <i class="btnCopy Uicon icon-fuzhi1" data-toggle="popover" data-trigger="hover"
                                           data-content="复制" data-clipboard-text="{$list.description}"></i>
                                    </td>
                                    <td>{$list.create_time|date="Y-m-d H:i"}</td>
                                    <td>{$list.ipaddr}</td>
                                    <td>{$list.user}</td>
                                </tr>
                            {/foreach}
                        {else}
                            <tr>
                                <td colspan="8">
                                    <div class="no-data">{$Lang.nothing}</div>
                                </td>
                            </tr>
                        {/if}
                        </tbody>
                    </table>
                </div>
                <!-- 表单底部调用开始 -->
                {include file="includes/tablefooter" url="apilog"}
            </div>
        </div>
    </div>
</div>

<script src="/themes/clientarea/default/assets/libs/clipboard/clipboard.min.js?v={$Ver}"></script>
