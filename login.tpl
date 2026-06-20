{include file="includes/login_head"}
{if $SuccessMsg}
    {include file="error/notifications" value="$SuccessMsg"}
{/if}
<div class="login-right-side {if $wxcode.status} wx {else} no_wx {/if} {$wxcode.layout}">
    <div class="login-right-content">
        <div class="login-right-form">
            {if $wxcode}
                <div class="login-scan-login">
                    <div id="qrCodeContainer" class="qrCodeContainer">
                        <div class="codetip-inner">
                            <div class="codetip-arrow"></div>
                            <div class="codetip-title">
                                <div class="codetip-icon">
                                    <img src="https://cosdome-1300413531.cos.ap-chengdu.myqcloud.com/%E5%BE%AE%E4%BF%A1.svg">
                                </div>
                                <p>扫码登录<span style="color: #00b42a">接收产品动态!</span></p>
                            </div>
                        </div>
                        <img src="https://cosdome-1300413531.cos.ap-chengdu.myqcloud.com/showqrcode.jpeg"
                             id="L_qrCode" class="Loading"/>
                        <div class="loading-spinner"></div>
                        <div class="modality_code"></div>
                        <div id="regenerateQrCode">
                            <p>获取二维码</p>
                            <span class="btn btn-primary">刷新</span>
                        </div>
                    </div>
                    <div class="wechat-login">
                        <a>微信扫码</a>
                        <span>关注公众号登录</span>
                    </div>
                    {if $Oauth && $wxcode}
                        <div class="Oauth_login text-center">
                            <div class="other-login">
                                <span class="gray-line"></span>
                                <span class="gray-text">{$Lang.use_other_login}</span>
                                <span class="gray-line"></span>
                            </div>
                            <ul class="list-inline">
                                {foreach $Oauth as $list}
                                    <li class="list-inline-item">
                                        <a href="{$list.url}" class="social-list-item text-white" target="blank">
                                            {$list.img}
                                        </a>
                                    </li>
                                {/foreach}
                            </ul>
                        </div>
                    {/if}
                </div>
            {/if}
            <div class="login-login-form">
                <!-- 表单登录内容 -->
                <div class="login-form-content">
                    <div class="code_login-tab">
                        <!-- 手机 -->
                        {if $Login.allow_login_phone==1}
                            <div class="login-tab-item  {if $Get.action=="phone" || $Get.action=="phone_code"
                            || !$Get.action}active{/if}" data-id="phone">
                                {$Lang.mobile_login}
                            </div>
                        {/if}
                        <div class="login-tab-separate"></div>
                        <!-- 邮箱ID -->
                        {if $Login.allow_login_email==0 && $Login.allow_id==1}
                            <div class="login-tab-item  {if ($Login.allow_login_phone==0 && $Login.allow_id ==
                            1)}active{/if}" data-id="email">
                                {$Lang.id_login}
                            </div>
                        {/if}
                        <!-- 邮箱 -->
                        {if $Login.allow_login_email}
                            <div class="login-tab-item  {if ($Login.allow_login_phone==0 && $Login.allow_login_email == 1  && $Login.allow_id == 0) || $Get.action=="email"}active{/if} "
                                 data-id="email">
                                {$Lang.email_login}
                            </div>
                        {/if}
                    </div>
                    <div class="text-register">
                        <p>{$Lang.no_account_yet} <a href="register" class="text-primary"> {$Lang.register_now} </a>
                        </p>
                    </div>
                    <span class="transitionSwitching"></span>
                </div>
                {if $Login.allow_login_email || $Login.allow_id}
                    <div id="email"
                         class="tab-pane  {if ($Login.allow_login_phone==0 && ($Login.allow_login_email == 1  || $Login.allow_id == 1)) || $Get.action=="email"}active{/if}"
                         role="tabpanel">
                        <form method="post" action="/login?action=email"
                              onsubmit="return JYVerification({$CustomDepot.geetest_other},'login');">
                            <div class="form-group">
                                <label for="username">{if $Login.allow_login_email}{$Lang.mailbox}{else}ID{/if}</label>
                                <input type="text" class="form-control" id="emailInp" name="email"
                                       value="{$Post.email}"
                                       placeholder="{$Lang.please_enter_your}{if $Login.allow_login_email}{$Lang.mailbox}{if $Login.allow_id==1}{$Lang.ors}{/if}{/if}{if $Login.allow_id==1}ID{/if}">
                            </div>
                            <div class="form-group">
                                <div class="d-flex justify-content-between">
                                    <label for="userpassword">{$Lang.password}</label>
                                </div>
                                <input type="password" class="form-control" id="emailPwdInp" name="password"
                                       placeholder="{$Lang.please_enter_password}">
                            </div>
                            {if $Login.allow_login_email_captcha==1 && $Login.is_captcha==1}
                                {include file="includes/verify"  type="allow_login_email_captcha" positon="top"}
                            {/if}
                            {if $CustomDepot.geetest_status &&  $CustomDepot.geetest_other}
                                <div class="form-group JYcaptchacss">
                                    <label for="code">行为验证</label>
                                    <div class="input-group">
                                        <div id="JYcaptchaemail" class="ExtremeTest_captcha">
                                        
                                        </div>
                                    </div>
                                </div>
                            {/if}
                            <div class="d-flex justify-content-between">
                                <label for="userpassword"></label>
                                <a href="pwreset" class="text-primary mr-0">{$Lang.forget_the_password}</a>
                            </div>
                            <div class="mt-3">
                                {if $Login.second_verify_action_home_login==1}
                                    <!--二次登录验证-->
                                    <button class="btn btn-primary py-2 fz16 btn-block waves-effect waves-light
                                        d-flex justify-content-center align-items-center"
                                            type="button" onclick="loginBefore('email');">{$Lang.sign_in}</button>
                                {else/}
                                    <button class="btn btn-primary py-2 fz16 btn-block waves-effect waves-light d-flex justify-content-center align-items-center"
                                            type="submit">{$Lang.sign_in}</button>
                                {/if}
                            </div>
                        </form>
                    </div>
                {/if}
                {if $Login.allow_login_phone}
                    <div id="phone"
                         class="tab-pane {if $Get.action=="phone" || $Get.action=="phone_code" || !$Get.action}active{/if}"
                         role="tabpanel">
                        <form method="post" action="/login?action=phone"
                              onsubmit="return JYVerification({$CustomDepot.geetest_other},'login');">
                            <div class="form-group">
                                <label for="username">{$Lang.phone_number}</label>
                                <div class="input-group">
                                    {if $Login.allow_login_register_sms_global==1}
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
                                           value="{$Post.phone}"
                                           placeholder="{$Lang.please_enter_your_mobile_phone_number}">
                                </div>
                            </div>
                            <div class="form-group allow_login_phone_captcha">
                                <div class="d-flex justify-content-between">
                                    <label for="userpassword">{$Lang.password}</label>
                                </div>
                                <input type="password" class="form-control" id="phonePwdInp" name="password"
                                       placeholder="{$Lang.please_enter_password}">
                            </div>
                            {if $Login.allow_login_phone_captcha==1 && $Login.is_captcha==1}
                                {include file="includes/verify"  type="allow_login_phone_captcha" positon="top"}
                            {/if}
                            {if $Login.allow_login_code_captcha==1 && $Login.is_captcha==1}
                                {include file="includes/verify"  type="allow_login_code_captcha" positon="top"}
                            {/if}
                            {if $CustomDepot.geetest_status &&  $CustomDepot.geetest_sms}
                                <div class="form-group JYcaptchacss" id="JYphone_captcha">
                                    <label for="code">行为验证</label>
                                    <div class="input-group">
                                        <div id="JYcaptcha_phone" class="ExtremeTest_captcha"></div>
                                    </div>
                                </div>
                            {/if}
                            {if  $CustomDepot.geetest_status &&  $CustomDepot.geetest_other}
                                <div class="form-group JYcaptchacss" id="JYcode_captcha">
                                    <label for="code">行为验证</label>
                                    <div class="input-group">
                                        <div id="JYcaptcha_code" class="ExtremeTest_captcha"></div>
                                    </div>
                                </div>
                            {/if}
                            <div class="form-group allow_login_code_captcha">
                                <label for="code">{$Lang.verification_code}</label>
                                <div class="input-group">
                                    <input type="text" class="form-control" id="phoneCodeInp" name="code"
                                           value="{$Post.code}"
                                           placeholder="{$Lang.please_enter_code}">
                                    <div class="input-group-append">
                                        <button class="btn btn-primary" type="button" onclick="getCode
                                                    (this,'login_send','allow_login_code_captcha','JY')">{$Lang.get_code}</button>
                                    </div>
                                </div>
                            </div>

                            <div class="d-flex justify-content-between align-items-center">
                                <div onclick="phoneCheck(this,'allow_login_phone_captcha')"
                                     class="text-primary mr-0 pointer" {if $Get.action=="phone_code"} style="display:none;" {/if}>
                                    {$Lang.verification_code_login}
                                </div>
                                <div onclick="phoneCheck(this,'allow_login_code_captcha')"
                                     class="text-primary mr-0 pointer" {if $Get.action!="phone_code"} style="display:none;" {/if}>
                                    {$Lang.password_login}
                                </div>
                                <a href="pwreset" class="text-primary mr-0">{$Lang.forget_the_password}</a>
                            </div>
                            <div class="mt-3">
                                {if $Login.second_verify_action_home_login==1}
                                    <!--二次登录验证-->
                                    <button class="btn btn-primary py-2 fz16 btn-block waves-effect waves-light  justify-content-center align-items-center allow_login_phone_captcha"
                                            type="button" onclick="loginBefore('phone');">{$Lang.sign_in}</button>
                                    <button class="btn btn-primary py-2 fz16 btn-block waves-effect waves-light  justify-content-center align-items-center allow_login_code_captcha"
                                            type="submit">{$Lang.sign_in}</button>
                                {else/}
                                    <button class="btn btn-primary py-2 fz16 btn-block waves-effect waves-light  justify-content-center align-items-center"
                                            type="submit">{$Lang.sign_in}</button>
                                {/if}
                            </div>
                        </form>
                    </div>
                {/if}
                {if $Oauth && !$wxcode.status}
                    <div class=" mt-4 Oauth_login text-center">
                        <div class="other-login">
                            <span class="gray-line"></span>
                            <span class="gray-text">{$Lang.use_other_login}</span>
                            <span class="gray-line"></span>
                        </div>
                        <ul class="list-inline">
                            {foreach $Oauth as $list}
                                <li class="list-inline-item">
                                    <a href="{$list.url}" class="social-list-item text-white" target="blank">
                                        {$list.img}
                                    </a>
                                </li>
                            {/foreach}
                        </ul>
                    </div>
                {/if}
            </div>
        </div>
    </div>
    {include file="includes/login_footer" }
</div>
</div>
</div>
{if $Login.second_verify_action_home_login == 1}
    <!--登录二次验证 模态框-->
    <div class="modal fade" id="secondVerifyModal" tabindex="-1" role="dialog" aria-labelledby="secondVerifyModal"
         aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">{$Lang.secondary_verification}</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <form>
                        <input type="hidden" value="{$Token}"/>
                        <input type="hidden" value="closed" name="action"/>
                        <div class="form-group row mb-4">
                            <label class="col-sm-3 col-form-label text-right">{$Lang.verification_method}</label>
                            <div class="col-sm-8">
                                <select class="form-control" class="second_type" name="type" id="secondVerifyType">

                                </select>
                            </div>
                        </div>
                        <!--忘记密码-->

                        <div class="form-group row mb-0">
                            <label class="col-sm-3 col-form-label text-right">{$Lang.verification_code}</label>
                            <div class="col-sm-8">
                                <div class="input-group">
                                    <input type="text" name="code" id="secondVerifyCode" class="form-control"
                                           placeholder="{$Lang.please_enter_code}"/>
                                    <div class="input-group-append" id="getCodeBox">
                                        <button class="btn btn-secondary" type="button"
                                                onclick="getCode(this,'login/second_verify_send')"
                                                type="button">{$Lang.get_code}</button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-light" data-dismiss="modal">{$Lang.cancel}</button>
                    <button type="button" class="btn btn-primary mr-2"
                            id="secondVerifySubmit">{$Lang.determine}</button>
                </div>
            </div>
        </div>
    </div>
{/if}
<script>
    {if $Get.action=="phone_code"}
    phoneCheck("", "allow_login_phone_captcha")
    {else}
    phoneCheck("", "allow_login_code_captcha")
    {/if}
</script>