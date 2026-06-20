{include file="includes/login_head"}
{if $SuccessMsg}
    {include file="error/notifications" value="$SuccessMsg" url="/login"}
{/if}
<div class="login-right-side no_wx">
    <div class="login-right-content">
        <div class="login-right-form">
            <div class="login-login-form">
                <!-- 表单登录内容 -->
                <div class="login-form-content">
                    <div class="code_login-tab">
                        {if $Register.allow_register_phone}
                            <div class="login-tab-item {if $Get.action=="phone" || !$Get.action}active{/if}"
                                 data-id="phone"> {$Lang.mobile_registration}</div>
                        {/if}
                        <div class="login-tab-separate"></div>
                        {if $Register.allow_register_email}
                            <div class="login-tab-item {if ($Register.allow_register_email && !$Register.allow_register_phone) || $Get.action=="email"}active{/if}"
                                 data-id="email">{$Lang.email_registration}</div>
                        {/if}
                    </div>
                    <div class="text-register">
                        <p>{$Lang.there_already_account}
                            <a href="login" class="text-primary"> {$Lang.sign_in}</a>
                        </p>
                    </div>
                    <span class="transitionSwitching"></span>
                </div>
                {if $Register.allow_register_email}
                    <div id="email"
                         class="tab-pane {if ($Register.allow_register_email && !$Register.allow_register_phone) || $Get.action=="email"}active{/if}"
                         role="tabpanel">
                        <form class="needs-validation" novalidate method="post"
                              action="/register?action=email">
                            <div class="form-group">
                                <label for="email">{$Lang.mailbox}</label>
                                <input type="text" class="form-control" id="emailInp" name="email"
                                       placeholder="{$Lang.please_input_email}" value="{$Post.email}"
                                       required>
                                <div class="invalid-feedback">{$Lang.please_input_email}</div>
                            </div>
                            {if $Verify.allow_register_email_captcha==1}
                                {include file="includes/verify"  type="allow_register_email_captcha" positon="top"}
                            {/if}
                            {if $CustomDepot.geetest_status &&  $CustomDepot.geetest_email}
                                <div class="form-group">
                                    <label for="code">行为验证</label>
                                    <div class="input-group">
                                        <div id="JYcaptchaemail" class="ExtremeTest_captcha"></div>
                                    </div>
                                </div>
                            {/if}
                            {if $Register.allow_email_register_code==1}
                                <div class="form-group">
                                    <label for="code">{$Lang.verification_code}</label>
                                    <div class="input-group">
                                        <input type="text" class="form-control" id="code" name="code"
                                               placeholder="{$Lang.please_enter_code}" value="{$Post.code}"
                                               required>
                                        <div class="input-group-append">
                                            <button class="btn btn-primary" type="button"
                                                    onclick="getCode(this,'register_email_send',
                                            'allow_register_email_captcha','JY')">{$Lang.get_code}</button>
                                        </div>
                                    </div>
                                </div>
                            {/if}
                            <div class="form-group">
                                <label for="password">{$Lang.password}</label>
                                <input type="password" class="form-control" name="password"
                                       id="phonePwd" placeholder="{$Lang.please_enter_password}" required>
                            </div>
                            <div class="form-group">
                                <label for="checkPassword">{$Lang.confirm_password}</label>
                                <input type="password" class="form-control" name="checkPassword"
                                       id="phonePwdCheck" placeholder="{$Lang.please_password_again}"
                                       required>
                            </div>
                            {foreach $Register.login_register_custom_require as $custom}
                                <div class="form-group">
                                    <label for="{$custom.name}">{$Register[login_register_custom_require_list][$custom.name]}</label>
                                    <input type="{if $custom.name=='password'}password{else}text{/if}"
                                           class="form-control" name="{$custom.name}" id="{$custom.name}"
                                           value="{$Post[$custom.name]}">
                                </div>
                            {/foreach}

                            {foreach $Register.fields as $k => $list}
                                <div class="form-group">
                                    <label for="{$list.id}">{$list.fieldname}</label>
                                    {if $list.fieldtype == 'dropdown'}
                                        <!-- 下拉 -->
                                        <select name="fields[{$list.id}]" class="form-control ">
                                            {foreach $list.dropdown_option as $key => $val}
                                                <option value="{$key}" {if(isset($_fields[$key]))} selected {/if}>{$val}</option>
                                            {/foreach}
                                        </select>
                                    {elseif $list.fieldtype == 'password'}
                                        <!-- 密码 -->
                                        <input name="fields[{$list.id}]"
                                               type="password" {if(isset($_fields[$list['id']]))}
                                               value="{$_fields[$list['id']]}" {/if}class="form-control"
                                               placeholder="{$Lang.custom_password_box}"/>
                                    {elseif $list.fieldtype == 'text' || $list.fieldtype == 'link'}
                                        <!-- 文本框、链接 -->
                                        <input name="fields[{$list.id}]" type="text"
                                               class="form-control" {if(isset($_fields[$list['id']]))} value="{$_fields[$list['id']]}" {/if}
                                               placeholder="{$list.fieldname}"/>
                                    {elseif $list.fieldtype == 'tickbox'}
                                        <!-- 选项框 -->
                                        <input type="checkbox"
                                               name="fields[{$list.id}]" {if(isset($_fields[$list['id']]))} checked {/if}>{$list.fieldname}
                                    {elseif $list.fieldtype == 'textarea'}
                                        <!-- 文本域 -->
                                        <textarea name="fields[{$list.id}]" cols="30" rows="10"
                                                  class="form-control">{if(isset($_fields[$list['id']]))} {$_fields[$list['id']]} {/if}</textarea>
                                    {/if}
                                </div>
                            {/foreach}
                            <!--销售-->
                            {if $setsaler == '2'}
                                <div class="form-group">
                                    <label for="checkPassword">{$Lang.sales_representative}</label>
                                    <select name="sale_id" class="form-control">
                                        <option value="0">{$Lang.nothing}</option>
                                        {foreach $saler as $list}
                                            <option {if $list.id==$Post.id}selected{/if}
                                                    value="{$list.id}">{$list.user_nickname}</option>
                                        {/foreach}
                                    </select>
                                </div>
                            {/if}
                            <div class="mt-3">
                                <button class="btn btn-primary py-2 fz16 btn-block waves-effect waves-light  d-flex justify-content-center align-items-center"
                                        type="submit"
                                        onclick="if(!beforeSubmit(this)){ return false;}">{$Lang.register}</button>
                            </div>

                        </form>
                    </div>
                {/if}
                {if $Register.allow_register_phone}
                    <div id="phone" class="tab-pane {if $Get.action=="phone" || !$Get.action}active{/if}"
                         role="tabpanel">
                        <form class="needs-validation" novalidate method="post"
                              action="/register?action=phone">
                            <div class="form-group">
                                <label for="username">{$Lang.phone_number}</label>
                                <div class="input-group">
                                    {if $Register.allow_login_register_sms_global==1}
                                        <div class="custom-dropdown">
                                            <div class="custom-dropdown-selection">选择国家代码</div>
                                            <ul class="custom-dropdown-list">
                                                {foreach $SmsCountry as $list}
                                                    <li data-value="{$list.phone_code}">{$list.link}</li>
                                                {/foreach}
                                            </ul>
                                        </div>
                                        <input type="hidden" name="phone_code" id="phoneCodeSel"
                                               value="{$Post.phone_code|default='+86'}">
                                    {/if}
                                    <input type="text" class="form-control" id="phoneInp" name="phone"
                                           placeholder="{$Lang.please_enter_your_mobile_phone_number}"
                                           value="{$Post.phone}" required>
                                </div>
                            </div>
                            {if $Verify.allow_register_phone_captcha==1}
                                {include file="includes/verify"  type="allow_register_phone_captcha" positon="top"}
                            {/if}
                            {if $CustomDepot.geetest_status &&  $CustomDepot.geetest_sms}
                                <div class="form-group">
                                    <label for="code">行为验证</label>
                                    <div class="input-group">
                                        <div id="JYcaptcha" class="ExtremeTest_captcha"></div>
                                    </div>
                                </div>
                            {/if}
                            <div class="form-group">
                                <label for="code">{$Lang.verification_code}</label>
                                <div class="input-group">
                                    <input type="text" class="form-control" id="code" name="code"
                                           placeholder="{$Lang.please_enter_code}" value="{$Post.code}"
                                           required>
                                    <div class="input-group-append">
                                        <button class="btn btn-primary" type="button"
                                                onclick="getCode(this,'register_phone_send','allow_register_phone_captcha', 'JY')">
                                            {$Lang.get_code}
                                        </button>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="password">{$Lang.password}</label>
                                <input type="password" class="form-control" name="password"
                                       id="emailPwd" placeholder="{$Lang.please_enter_password}" required>
                            </div>
                            <div class="form-group">
                                <label for="checkPassword">{$Lang.confirm_password}</label>
                                <input type="password" class="form-control" name="checkPassword"
                                       id="emailPwdCheck" placeholder="{$Lang.please_password_again}"
                                       required>
                            </div>
                            {foreach $Register.login_register_custom_require as $custom}
                                <div class="form-group">
                                    <label for="{$custom.name}">{$Register[login_register_custom_require_list][$custom.name]}</label>
                                    <input type="{if $custom.name=='password'}password{else}text{/if}"
                                           class="form-control" name="{$custom.name}" id="{$custom.name}"
                                           value="{$Post[$custom.name]}">
                                </div>
                            {/foreach}

                            {foreach $Register.fields as $k => $list}
                                <div class="form-group">
                                    <label for="{$list.id}">{$list.fieldname}</label>
                                    {if $list.fieldtype == 'dropdown'}
                                        <!-- 下拉 -->
                                        <select name="fields[{$list.id}]" class="form-control ">
                                            {foreach $list.dropdown_option as $key => $val}
                                                <option value="{$key}" {if(isset($_fields[$key]))} selected {/if}>{$val}</option>
                                            {/foreach}
                                        </select>
                                    {elseif $list.fieldtype == 'password'}
                                        <!-- 密码 -->
                                        <input name="fields[{$list.id}]"
                                               type="password" {if(isset($_fields[$list['id']]))}
                                               value="{$_fields[$list['id']]}" {/if}class="form-control"
                                               placeholder="{$Lang.custom_password_box}"/>
                                    {elseif $list.fieldtype == 'text' || $list.fieldtype == 'link'}
                                        <!-- 文本框、链接 -->
                                        <input name="fields[{$list.id}]" type="text"
                                               class="form-control" {if(isset($_fields[$list['id']]))} value="{$_fields[$list['id']]}" {/if}
                                               placeholder="{$list.fieldname}"/>
                                    {elseif $list.fieldtype == 'tickbox'}
                                        <!-- 选项框 -->
                                        <input type="checkbox"
                                               name="fields[{$list.id}]" {if(isset($_fields[$list['id']]))} checked {/if}>{$list.fieldname}
                                    {elseif $list.fieldtype == 'textarea'}
                                        <!-- 文本域 -->
                                        <textarea name="fields[{$list.id}]" cols="30" rows="10"
                                                  class="form-control">{if(isset($_fields[$list['id']]))} {$_fields[$list['id']]} {/if}</textarea>
                                    {/if}
                                </div>
                            {/foreach}
                            <!--销售-->
                            {if $setsaler == '2'}
                                <div class="form-group">
                                    <label for="checkPassword">{$Lang.sales_representative}</label>
                                    <select name="sale_id" class="form-control">
                                        <option value="0">{$Lang.nothing}</option>
                                        {foreach $saler as $list}
                                            <option value="{$list.id}"
                                                    {if($Post.sale_id==$list.id)}selected{/if}>{$list.user_nickname}</option>
                                        {/foreach}
                                    </select>
                                </div>
                            {/if}
                            <div class="mt-3">
                                <button class="btn btn-primary py-2 fz16 btn-block waves-effect waves-light  d-flex justify-content-center align-items-center"
                                        type="submit"
                                        onclick="if(!beforeSubmit(this)) {return false;}">{$Lang.register}</button>
                            </div>

                        </form>
                    </div>
                {/if}
                <div class="serviceTerms">
                    <div id="customCheckbox" class="custom-checkbox"></div>
                    <input type="hidden" type="checkbox" id="agreePrivacy" value="0">
                    <span> {$Lang.have_read_agree}
				<a href="{$Setting.web_tos_url}" class="font-weight-medium text-primary"
                   target="_blank">
					{$Lang.terms_service}
				</a>
                  {$Lang.ands}
                 <a href="{$Setting.web_privacy_url}" class="font-weight-medium text-primary"
                    target="_blank">
					 {$Lang.privacy_policy}
				 </a>
              </span>
                </div>
            </div>
        </div>
    </div>
    {include file="includes/login_footer" }
    {include file="includes/login_footer" }
</div>
</div>
</div>
<script>
    function beforeSubmit(_this) {
        var is_checked = $('#agreePrivacy').val();
        if (is_checked == 0) {
            toastr.error('{$Lang.check_privacy}');
            return false;
        }
        $(_this).parents('form').submit();
    }
</script>

