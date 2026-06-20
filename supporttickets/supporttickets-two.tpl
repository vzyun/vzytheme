{include file="includes/summernote" height="250"}
{include file="includes/markdown" height="250"}
{include file="includes/tablestyle"}
<div class="ewy-flex-container">
    <div class="ewy-column">
        <div class="ewy-flex-100 ">
            <div class="bgw">
                <div class="layui-elem-quote blue-theme">
                    <p>{$Lang.message_reminder}</p>
                </div>
            </div>
        </div>
        <div class="ewy-flex-100 ">
            <div class="ewy-step">
                <ol>
                    <li class="step-item active">
                        <a class="step-item-title" href="/submitticket">
                            <span class="step-item-num">1</span>
                            {$Lang.select_department_type}
                        </a>
                        <div class="step-arrow"></div>
                    </li>
                    <li class="step-item active">
                        <a class="step-item-title">
                            <span class="step-item-num">2</span>
                            {$Lang.submit_content}
                        </a>
                        <div class="step-arrow"></div>
                    </li>
                    <li class="step-item ">
                        <a class="step-item-title">
                            <span class="step-item-num">3</span>
                            {$Lang.waitingForProcessing}
                        </a>
                    </li>
                </ol>
            </div>
        </div>
        <div class="ewy-flex-100">
            <div class="ewy-flex-100">
                <div class="ewy-card workOrderContent">
                    <form class="needs-validation" novalidate>
                        <div class="ewy-column">
                            <div class="col-sm-4 col-12">
                                <div class="form-group">
                                    <label class="form-control-label" for="dptid">{$Lang.department}</label>
                                    {assign name="arrdepartment" value=":issubmitticketActivate($SubmitTicket)"}
                                    <select class="form-control selectpicker" data-style="btn-default" id="dptid"
                                            name="dptid"
                                            onchange="changeDepartment($(this))">
                                        {foreach $arrdepartment as $department}
                                            <option value="{$department.id}" data-isp="{$department.is_product}"
                                                    {if $Think.get.dptid==$department.id}selected{/if}>{$department.name}</option>
                                        {/foreach}
                                    </select>
                                </div>
                            </div>
                            <div class="col-sm-4 col-12">
                                <div class="form-group">
                                    <label class="form-control-label" for="hostid">{$Lang.related_products}</label>
                                    <select class="form-control selectpicker" data-style="btn-default" id="hostid"
                                            name="hostid">
                                        {foreach $SubmitTicket.ticketpage.host_list as $key => $host}
                                            <option value="{$key}"
                                                    {if $Think.get.pid==$key}selected{/if}>{$host} </option>
                                        {/foreach} </select>
                                </div>
                            </div>
                            <div class="col-sm-4 col-12">
                                <div class="form-group">
                                    <label class="form-control-label" for="priority">{$Lang.priority}</label>
                                    <select class="form-control selectpicker" data-style="btn-default" id="priority"
                                            name="priority">
                                        {foreach $SubmitTicket.ticketpage.priority as $key => $priority}
                                            <option value="{$key|strtolower}"
                                                    {if $key=='Medium' }selected{/if}>{$priority} </option>
                                        {/foreach} </select></div>
                            </div>
                            <div class="col-12">
                                <div class="form-group">
                                    <label class="form-control-label" for="title">{$Lang.title}</label>
                                    <input type="text" class="form-control" id="title" name="title"
                                           value="{$Think.get.title}"
                                           required/>
                                </div>
                            </div>
                            <div class="col-12">
                                {foreach $ticketCustom as $k => $list}
                                    <div class="form-group">
                                        <label for="{$list.id}">{$list.fieldname}</label>
                                        {if $list.fieldtype == 'dropdown'}
                                            <!-- 下拉 -->
                                            <select class="form-control selectpicker" data-style="btn-default"
                                                    name="customfield[{$list.id}]"
                                                    {$list.required ? 'required' : ''}>
                                                {foreach $list.dropdown_option as $key => $val}
                                                    <option value="{$key}" {if(isset($_fields[$key]))} selected {/if}>{$val}</option>
                                                {/foreach}
                                            </select>
                                        {elseif $list.fieldtype == 'password'}
                                            <!-- 密码 -->
                                            <input name="customfield[{$list.id}]"
                                                   type="password" {if(isset($_fields[$list['id']]))} value="{$_fields[$list['id']]}"
                                                   {/if}class="form-control"
                                                   placeholder="{$Lang.custom_password_box}" {$list.required ? 'required' : ''}/>
                                        {elseif $list.fieldtype == 'text' || $list.fieldtype == 'link'}
                                            <!-- 文本框、链接 -->
                                            <input name="customfield[{$list.id}]" type="text"
                                                   class="form-control" {if(isset($_fields[$list['id']]))} value="{$_fields[$list['id']]}" {/if}
                                                   placeholder="{$list.fieldname}" {$list.required ? 'required' : ''}/>
                                        {elseif $list.fieldtype == 'tickbox'}

                                            <!-- 选项框 -->
                                            <div class="custom-control custom-switch mb-3" dir="ltr">
                                                <input type="checkbox" class="custom-control-input"
                                                       name="customfield[{$list.id}]" {if(isset($_fields[$list['id']]))} checked {/if}
                                                       id="customSwitchsizesm" {$list.required ? 'required' : ''}>
                                                <label class="custom-control-label"
                                                       for="customSwitchsizesm"></label>
                                            </div>
                                            <!-- <input type="checkbox" class="custom-control-input" name="customfield[{$list.id}]" {if(isset($_fields[$list['id']]))} checked {/if}>{$list.fieldname} -->
                                        {elseif $list.fieldtype == 'textarea'}
                                            <!-- 文本域 -->
                                            <textarea name="customfield[{$list.id}]" cols="30" rows="10"
                                                      class="form-control" {$list.required ? 'required' : ''}>{if(isset($_fields[$list['id']]))} {$_fields[$list['id']]} {/if}</textarea>
                                        {/if}
                                    </div>
                                {/foreach}
                            </div>
                            <div class="col-12">
                                <div class="form-group">
                                    <label class="form-control-label" for="content">{$Lang.content}</label>
                                    <textarea class="form-control" id="content" name="content" rows="10"
                                              placeholder="{$Lang.please_enter_question}" required></textarea>
                                </div>
                            </div>
                            <div class="col-12">
                                <div class="form-group">
                                    <label class="form-control-label col-form-label">{$Lang.attachment}</label>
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
                            </div>
                            <div class="col-6 col-sm-3">
                                <div class="form-group">
                                    <button type="submit" class="btn btn-primary btn-block submitBtn">
                                        <span>{$Lang.submit_work_order}</span>
                                    </button>
                                </div>
                            </div>
                            <div class="col-6 col-sm-3">
                                <div class="form-group">
                                    <a href="supporttickets" class="btn btn-block btn-light">{$Lang.cancel}</a>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
<script>
    $(document).ready(function () {
        submitTicket();
    });
</script>


<style>
    .was-validated .custom-control-input:valid ~ .custom-control-label::before {
        background-color: #fff;
    }

    .bootstrap-select.is-valid .dropdown-toggle, .was-validated .bootstrap-select select:valid + .dropdown-toggle {
        border: 1px solid #ced4da;
    }

    .biankuang {
        border: 1px solid #ced4da;
    }

    .form-control.is-valid, .was-validated .form-control:valid {
        display: block;
        width: 100%;
        padding: 0.47rem 0.75rem;
        font-size: 0.8125rem;
        font-weight: 400;
        line-height: 1.5;
        color: #495057;
        background-color: #fff;
        background-clip: padding-box;
        border: 1px solid #ced4da;
        border-radius: 0.25rem;
        background-image: url(data:image/svg+xml;base64,PD94bWwgdmVyc2lvbj0iMS4wIiBlbmNvZGluZz0idXRmLTgiP…45NSwyLjI2LDYsMi4xMyw2LDJWMS41QzYsMS4yMiw1Ljc4LDEsNS41LDF6Ii8+Cjwvc3ZnPgo=);
        background-position-y: 50%;
        background-position-x: calc(100% - 11px);
        background-repeat: no-repeat;
        padding-right: 24px;
    }
</style>