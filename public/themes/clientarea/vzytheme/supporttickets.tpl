{include file="includes/tablestyle"}
<div class="ewy-flex-container workOrderList">
    <div class="card ewy-flex-100 ">
        <div class="card-body">
            <div class="table-container">
                <div class="table-header">
                    <div>
                        <a href="submitticket">
                            <button type="button"
                                    class="btn btn-primary btn-rounded waves-effect waves-light mb-2 mr-2"><i
                                        class="mdi mdi-plus mr-1"></i> {$Lang.submit_work_order}</button>
                        </a>
                    </div>
                </div>
                <div class="table-responsive">
                    <table class="table tablelist">
                        <colgroup>
                            <col>
                            <col width="30%">
                            <col>
                            <col>
                            <col>
                            <col>
                            <col>
                        </colgroup>
                        <thead class="bg-light">
                        <tr>
                            <th>{$Lang.work_order_department}</th>
                            <th>{$Lang.title}</th>
                            <th>{$Lang.related_products}</th>
                            <th>{$Lang.state}</th>
                            <th>{$Lang.creation_time}</th>
                            <th>{$Lang.update_time}</th>
                            <th>{$Lang.operating}</th>
                        </tr>
                        </thead>
                        <tbody>
                        {if $SupportTickets}
                            {foreach $SupportTickets as $ticket}
                                <tr>
                                    <td><span class="btn btn-default secondary"
                                              style=" padding: 5px 8px;">
                                        {$ticket.department_name}
                                    </span></td>
                                    <td data-toggle="popover" data-trigger="hover"
                                        data-content="{$ticket.title}" data-placement="top"
                                        class="workOrderTitle
                                    {if $ticket.status.title =='关闭'}replyReceived{/if}">
                                        <a href="viewticket?tid={$ticket.tid}&c={$ticket.c}"
                                           class="text-primary">
                                            <p> #{$ticket.tid}-{$ticket.title}</p>
                                        </a>
                                    </td>
                                    <td>{$ticket.product_name|default='_'}</td>
                                    <td>
                                        <div class="processingStatus">
                                            <span class="origin"
                                                  style="background-color: {$ticket.status.color};"></span>
                                            <p
                                                    style="color: {$ticket.status.color};">{$ticket.status.title}</p>
                                        </div>
                                    </td>
                                    <td>{$ticket.create_time|date="Y-m-d H:i"}</td>
                                    <td>{$ticket.last_reply_time|date="Y-m-d H:i"}</td>
                                    <td>
                                        <a href="viewticket?tid={$ticket.tid}&c={$ticket.c}" class="text-primary">
                                            {$Lang.viewDetails}
                                        </a>
                                    </td>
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
                <div class="table-footer">
                    <div class="table-pageinfo">
                        {$Lang.common} {$Total} {$Lang.strips}
                    </div>
                    <div class="table-pagination">
                        <ul class="pagination pagination-sm">
                            {$Pages}
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
