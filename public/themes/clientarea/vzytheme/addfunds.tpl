<style>
    @media (min-width: 560px) and (max-width: 930px) {
        .addfunds-payment img {
            height: 16px;
        }
    }
</style>
<div class="ewy-flex-container rechargePage">
    <div class="ewy-flex-100 ">
        <div class="bgw">
            <div class="layui-elem-quote info-theme alert-icon icon-info">
                <p>{$Lang.warmTips}</p>

                <p>{$Lang.usageScenarioPrefix} {$Setting.company_name} {$Lang.usageScenarioSuffix}</p>

                <p>{$Lang.conversionRatio} <a href="/submitticket" target="_blank">{$Lang.contactCustomerService}</a>.</p>
            </div>
        </div>
        <div class="ewy-card ewy-flex-100 ">
            <div class="accountBalance">
                <div class="accountBalance-item">
                    <i class="Uicon icon-zhangdan"></i>
                    <span class="msg-box">{$Lang.account_balance} ({$Lang.element})</span>
                </div>
                <h1>
                    {:remove_yuan($Addfunds.addfunds.credit)}
                    <div class="record">
                    <div>
                    <i class="Uicon icon-yichuliwenjian"></i>
                    <a class="rechargeRecords"
                       href="/transaction?action=recharge_record&sort=&orderby=&page=1">{$Lang.rechargeRecords}</a>
                    </div>
                    <div>
                        <i class="Uicon icon-zhutu"></i>
                        <a class="rechargeRecords"
                           href="/transaction">{$Lang.consumption_record}</a>
                    </div>
                    </div>
                </h1>
            </div>
        </div>
        <div class="ewy-card ewy-flex-100 ">
            <h1 class="ewy-title">在线充值</h1>
            <div class="beforecheck-box">
                <div class="alert alert-danger alert-dismissible fade hidden beforecheck" role="alert">
                    <i class="mdi mdi-block-helper mr-2"></i>
                    <span class="msg-box">{$Lang.the_maximum_allowed_balance_exceeded}:{$Addfunds.addfunds.addfunds_maximum_balance}</span>
                    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                        <span aria-hidden="true">×</span>
                    </button>
                </div>
            </div>

            <div method="post">
                <div class="form-ewy-group">
                    <label for="amount-input" class="label">{$Lang.recharge_amount}</label>
                    <div class="input-ewy-group">
                        <input type="text" name="amount" class="input"   id="addfundsInp"
                               value="{$Addfunds.addfunds.addfunds_minimum}" onblur="addfundsMaxMin()"/>
                        <span class="currency">{$Addfunds.addfunds.currency.suffix}</span>
                    </div>
                </div>
                <div class="form-ewy-group">
                    <label class="label">{$Lang.payment_method}</label>
                    <div class="payment-options">
                        {foreach $Addfunds.addfunds.gateways as $index=>$gateways}
                            <div class="payment-option" data-payment="{$gateways.name}" title="{$gateways.title}"
                                 data-toggle="tooltip" data-placement="bottom">
                                <input type="radio" id="payment-{$index}" name="payment" class="option-input"
                                       value="{$gateways.name}" {if $index==0}checked{/if} />
                                <label for="payment-{$index}" class="payment-label">
                                    {if $gateways.author_url}
                                        <img src="{$gateways.author_url}" alt="{$gateways.title}" class="payment-img"/>
                                    {else}
                                        {$gateways.title}
                                    {/if}
                                </label>
                            </div>
                        {/foreach}
                    </div>
                </div>
                <div class="form-ewy-group" style="margin-bottom:5px">
                    <label class="label"></label>
                    <div class="bgw">
                        <div class="ewy-flex-100">
                        <div class="layui-elem-quote grey-theme b0">
                            <p>{$Lang.warmTips}</p>
                            <p>{$Lang.termsOfServiceAgreement}
                                <a href="{$Setting.web_tos_url}" target="_blank">
                                    {$Lang.termsOfServiceLinkText}</a>
                                {$Lang.pleaseReadCarefully}</p>
                            </p>
                        </div>
                        </div>
                    </div>
                </div>
                <div class="form-ewy-group">
                    <label class="label"></label>
                    <button type="button" class="submit-btn"
                            onclick="formSubmitBtn();return false;">{$Lang.confirm_recharge}</button>
                </div>

            </div>
        </div>
    </div>
</div>
{include file="includes/paymodal"}

<script type="text/javascript"
        src="/themes/clientarea/default/assets/libs/qrcode/jquery.qrcode.min.js?v={$Ver}"></script>
<script src="/themes/clientarea/default/assets/libs/dropzone/min/dropzone.min.js?v={$Ver}"></script>
<script type="text/javascript">
    var intervalBox;
    var max = '{$Addfunds.addfunds.addfunds_maximum}',
        min = '{$Addfunds.addfunds.addfunds_minimum}'
        , _url = '';
</script>
<script src="/themes/clientarea/default/assets/js/addfunds.js?v={$Ver}"></script>
