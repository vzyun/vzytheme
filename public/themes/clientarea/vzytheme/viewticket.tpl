{if $ErrorMsg}
    {include file="error/alert" value="$ErrorMsg"}
{/if}

{if $SuccessMsg}
    {include file="error/notifications" value="$SuccessMsg" url=""}
{/if}

{include file="includes/modal"}
<link href="/themes/clientarea/default/assets/libs/bootstrap-rating/bootstrap-rating.css?v={$Ver}"
      rel="stylesheet"/>
<script>
    function adminScore(rid, type) {
        const star = $(`#starRating${rid}`).val();
        const obj = {
            rid,
            type,
            star,
            tid: '{$Think.get.tid}'
        }
        $.ajax({
            type: "post",
            url: '/ticket/evaluate',
            data: obj,
            success: function (data) {
                if (data.status !== 200) {
                    toastr.error(data.msg)
                    return
                }
                toastr.success(data.msg)
                $(`#starRating${rid}`).attr("disabled", true);
            }
        });
    }
</script>
<div class="ewy-flex-container workviewticket">
    <div class="ewy-flex-100 ">
        <div class="ewy-row ">
            <div class="ewy-card ewy-flex-70">
                <div class="card mb-3 workviewticket-head">
                    <p class="px-3 mb-0">{$Lang.creation_time}：{$ViewTicket.ticket.create_time|date="Y-m-d H:i"}</p>
                    <div class="d-flex p-3">
                        <span class="mr-3">{$Lang.work_order_department}：{$ViewTicket.ticket.department.name}</span>
                        <span>{$Lang.product}：{$ViewTicket.ticket.host}</span>
                    </div>
                </div>

                <div class="chat-container">
                    {foreach $ViewTicket.list as $reply}
                        <div class="chat-message {$reply.admin ? 'admin' : 'user'}">
                            <div class="message-header">
                                <span class="user-type">{$reply.user_type}</span>
                                <span class="realname">{$reply.realname}</span>
                                <span class="message-date">{$reply.format_time}</span>
                            </div>
                            <div class="message-content">{$reply.content}</div>
                            {if $reply.attachment}
                                <div class="message-attachments">
                                    {foreach $reply.attachment as $attachments}
                                        <a href="//{$attachments}" target="_blank"
                                           style="background-image: url('//{$attachments}');"
                                        >{$Lang.view_attachment}</a>
                                    {/foreach}
                                </div>
                            {/if}
                            {if $reply.admin}
                                <div class="message-rating"
                                     style="display:{$ViewTicket.feedback_request == '0' ? 'none' : 'flex'}">
                                    <input type="hidden" class="rating" value="{$reply.star}"/>
                                </div>
                            {/if}
                        </div>
                    {/foreach}
                </div>
                <div id="ticketReplyContainer">
                    <form class="needs-validation">
                        <input type="hidden" name="tid" value="{$ViewTicket.ticket.tid}"/>
                        <input type="hidden" name="c" value="{$ViewTicket.ticket.c}"/>
                        <div class="card-reply">
                            <h4 class="card-title">{$Lang.reply}</h4>
                            <div class="form-group">
                                {include file="includes/summernote" height="200"}
                                <textarea class="form-control" id="content" name="content" rows="10"
                                          placeholder="{$Lang.please_enter_question}" required></textarea>
                            </div>
                            <div class="form-group">
                                <label class="form-control-label"
                                       for="formrow-firstname-input">{$Lang.enclosure}</label>
                                <div class="container-img">
                                    <div class="image-preview-container" id="image-container">
                                        <div class="placeholder"></div>
                                    </div>
                                    <div class="upload-btn-container">
                                        <div class="upload-btn btn btn-block btn-light">{$Lang.upload_image}</div>
                                        <input id="file-upload" type="file" accept="image/*"
                                               style="display: none;"/>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-lg-3 col-xs-6">
                                    <button type="submit"
                                            class="submitBtn btn btn-primary btn-block">
                                        {$Lang.reply_work_order}</button>
                                </div>
                                <div class="col-lg-3 col-xs-6">
                                    <a href="supporttickets" class="btn btn-block btn-default">{$Lang.cancel}</a>
                                </div>
                            </div>

                        </div>
                    </form>
                </div>
            </div>
            <div class="ewy-flex-30 workviewticket-drawPoints">
                <div class="ewy-card">
                    <h1 class="ewy-title">
                        {$Lang.work_order_information}
                        {assign name="priority" value=":ticketLevel($ViewTicket.ticket.priority)"}
                        <p class="priority priority_{$priority}">
                            {$ViewTicket.ticket.priority}
                        </p>
                    </h1>
                    <div class="workOrderInformation">
                        <div class="ticket-info-item">
                            <div class="ticket-info-item-title">{$Lang.work_order_number}</div>
                            <div class="ticket-info-item-content Number">#{$ViewTicket.ticket.tid}</div>
                        </div>
                        <div class="ticket-info-item">
                            <div class="ticket-info-item-title">{$Lang.problem_title}</div>
                            <div class="ticket-info-item-content maximumRows4 title">{$ViewTicket.ticket.title}</div>
                        </div>
                        <div class="ticket-info-item">
                            <div class="ticket-info-item-title">{$Lang.submitter}</div>
                            <div class="ticket-info-item-content submitter">{$ViewTicket.ticket.name}</div>
                        </div>
                        <div class="ticket-info-item">
                            <div class="ticket-info-item-title">{$Lang.work_order_department}</div>
                            <div class="ticket-info-item-content department">{$ViewTicket.ticket.department.name}</div>
                        </div>
                        <div class="ticket-info-item">
                            {assign name="ticketStatus" value=":ticketStatus($ViewTicket.ticket.status.id)"}
                            <div class="ticket-info-item-title">{$Lang.work_order_status}</div>
                            <div class="ticket-info-item-content state">
                                <span class="btn btn-ping2 btn-outline-{$ticketStatus}">
                                    {$ViewTicket.ticket.status.title}</span>
                            </div>
                        </div>
                        <div class="ticket-info-item">
                            <div class="ticket-info-item-title">{$Lang.creationTime}</div>
                            <div class="ticket-info-item-content establish">{$ViewTicket.ticket.create_time|date="Y-m-d H:i"}</div>
                        </div>
                        <div class="ticket-info-item">
                            <div class="ticket-info-item-title">{$Lang.related_products}</div>
                            <div class="ticket-info-item-content product">{$ViewTicket.ticket.host|default='_'}</div>
                        </div>

                        <div class="ticket-info-item">
                            <div class="ticket-info-item-title">{$Lang.lastReplyTime}</div>
                            <div class="ticket-info-item-content reply">
                                {$ViewTicket.ticket.last_reply_time|date="Y-m-d H:i"}</div>
                        </div>

                        {if $ViewTicket.ticket.status.id != "4"}
                            <div class="ticket-info-item">
                                <div class="ticket-info-item-title">{$Lang.close_work_order}</div>
                                <div class="ticket-info-item-content">
                                    <a href="javascript: getModal('ticket/close', '{$Lang.close_work_order}', '{$Lang.close_the_job}', {tid: {$ViewTicket.ticket.tid}, token: '{$Token}'}, function(){location.href = '/supporttickets'});"
                                       class="btn  btn-outline-danger btn-sm">
                                        <i class="fas fa-times fa-fw"></i>
                                        {$Lang.close_work_order}
                                    </a>
                                </div>
                            </div>
                        {/if}
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="/themes/clientarea/default/assets/libs/bootstrap-rating/bootstrap-rating.min.js?v={$Ver}"></script>
<script src="/themes/clientarea/default/assets/js/rating-init.js?v={$Ver}"></script>
<script>
    $(document).ready(function () {
        submitTicket('viewticket');
    });
</script>
