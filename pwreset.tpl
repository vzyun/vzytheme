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
                        {if $Pwreset.allow_login_phone}
                            <div class="login-tab-item active"
                                 data-id="phone">{$Lang.mobile_phone_retrieval}</div>
                        {/if}
                        <div class="login-tab-separate"></div>
                        {if $Pwreset.allow_login_email}
                            <div class="login-tab-item {if $Pwreset.allow_login_email && !$Pwreset.allow_login_phone}active{/if}"
                                 data-id="email">{$Lang.email_retrieval}</div>
                        {/if}
                    </div>
                    <div class="text-register">
                        <p>{$Lang.there_already_account}
                            <a href="login" class="text-primary"> {$Lang.sign_in}</a>
                        </p>
                    </div>
                    <span class="transitionSwitching"></span>
                </div>
                {if $Pwreset.allow_login_email}
                    <div id="email"
                         class="tab-pane {if $Pwreset.allow_login_email && !$Pwreset.allow_login_phone}active{/if}"
                         role="tabpanel">
                        <form method="post" action="/pwreset?action=email">
                            <div class="form-group">
                                <label for="username">{$Lang.mailbox}</label>
                                <input type="text" class="form-control" id="emailInp" name="email"
                                       placeholder="{$Lang.please_input_email}" required>
                            </div>
                            {if $Verify.allow_email_forgetpwd_captcha==1}
                                {include file="includes/verify"  type="allow_email_forgetpwd_captcha" positon="top"}
                            {/if}
                            {if $CustomDepot.geetest_status &&  $CustomDepot.geetest_email}
                                <div class="form-group">
                                    <label for="code">行为验证</label>
                                    <div class="input-group">
                                        <div id="JYcaptchaemail" class="ExtremeTest_captcha"></div>
                                    </div>
                                </div>
                            {/if}
                            <div class="form-group">
                                <label for="code">{$Lang.verification_code}</label>
                                <div class="input-group">
                                    <input type="text" class="form-control" id="code" name="code"
                                           placeholder="{$Lang.please_enter_code}" required>
                                    <div class="input-group-append">
                                        <button class="btn btn-primary" type="button"
                                                onclick="getCode(this,'reset_email_send','allow_email_forgetpwd_captcha','JY')">
                                            {$Lang.get_code}
                                        </button>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="userpassword">{$Lang.password}</label>
                                <input type="password" class="form-control" name="password" id="emailPwd"
                                       placeholder="{$Lang.please_enter_password}" required>
                            </div>
                            <div class="form-group">
                                <label for="userpassword">{$Lang.confirm_password}</label>
                                <input type="password" class="form-control" name="checkPassword" id="emailPwdCheck"
                                       placeholder="{$Lang.please_password_again}" required>
                            </div>
                            <div class="mt-3">
                                <button class="btn btn-primary py-2 fz16 btn-block waves-effect waves-light"
                                        type="submit">{$Lang.reset}</button>
                            </div>
                        </form>
                    </div>
                {/if}
                {if $Pwreset.allow_login_phone}
                    <div id="phone" class="tab-pane active" role="tabpanel">
                        <form method="post" action="/pwreset?action=phone">
                            <div class="form-group">
                                <label for="username">{$Lang.phone_number}</label>
                                <div class="input-group">
                                    {if $Pwreset.allow_login_register_sms_global==1}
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
                                           placeholder="{$Lang.please_enter_your_mobile_phone_number}" required>
                                </div>
                            </div>
                            {if $Verify.allow_phone_forgetpwd_captcha==1}
                                {include file="includes/verify"  type="allow_phone_forgetpwd_captcha" positon="top"}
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
                                           placeholder="{$Lang.please_enter_code}" required>
                                    <div class="input-group-append">
                                        <button class="btn btn-primary" type="button"
                                                onclick="getCode(this,'reset_phone_send','allow_phone_forgetpwd_captcha','JY')
">{$Lang.get_code}</button>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="userpassword">{$Lang.password}</label>
                                <input type="password" class="form-control" name="password" id="phonePwd"
                                       placeholder="{$Lang.please_enter_password}" required>
                            </div>
                            <div class="form-group">
                                <label for="userpassword">{$Lang.confirm_password}</label>
                                <input type="password" class="form-control" name="checkPassword" id="phonePwdCheck"
                                       placeholder="{$Lang.please_password_again}" required>
                            </div>

                            <div class="mt-3">
                                <button class="btn btn-primary py-2 fz16 btn-block waves-effect waves-light"
                                        type="submit">{$Lang.reset}</button>
                            </div>

                        </form>
                    </div>
                {/if}
            </div>
        </div>
    </div>
    {include file="includes/login_footer" }
</div>
</div>
</div>