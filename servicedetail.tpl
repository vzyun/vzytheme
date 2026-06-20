<style>
    .error-tip{
        color: #f46a6a;
        margin: 0;
        padding: 0;
        line-height: 36px;
        margin-left:13rem;
        display: none;
    }
    .ml-8{
        margin-left:8.3rem
    }
    .contract_mc{
        width: 100%;
        height: 100%;
        position: fixed;
        right: 0px;
        top: 0px;
        background: #000;
        z-index: 999999;
        opacity: 0.4;
    }
    .pt-9{
        padding-top:9px;
    }
    .must-reinstall-check:before{
        content: '*';
        color: red;
    }
    .d-flex-cl{
        flex-direction: column;
    }
    .d-flex-cl .reinstallAgreeCheckbox{
        color: #ff0000;
    }
</style>
<script src="/themes/clientarea/default/assets/libs/moment/moment.js?v={$Ver}"></script>
<script src="/themes/clientarea/default/assets/libs/clipboard/clipboard.min.js?v={$Ver}"></script>
<!-- select -->
<link rel="stylesheet" href="/themes/clientarea/default/assets/libs/bootstrap-select/css/bootstrap-select.min.css?v={$Ver}">
<script src="/themes/clientarea/default/assets/libs/bootstrap-select/js/bootstrap-select.min.js?v={$Ver}"></script>
<script src="/themes/clientarea/default/assets/js/public.js?v={$Ver}"></script>
<!-- <link rel="stylesheet" href="{$Request.domain}{$Request.rootUrl}/vendor/dcimcloud/css/layui.css"> 隐藏layui把用到layui样式的地方改成bootstrap的样式 -->
<link rel="stylesheet" href="{$Request.domain}{$Request.rootUrl}/vendor/dcimcloud/css/selectFilter.css">
<script src="{$Request.domain}{$Request.rootUrl}/vendor/dcimcloud/js/sweetAlert2.min.js"></script>
<script src="{$Request.domain}{$Request.rootUrl}/vendor/dcimcloud/js/selectFilter.js"></script>
<script src="/themes/clientarea/default/assets/libs/echarts/echarts.min.js?v={$Ver}"></script>
<div class="ewy-servicedetail ">
{if $Detail.host_data.type == "hostingaccount"}
    {include file="servicedetail/hosting"}
{elseif $Detail.host_data.type == "server" /}
    {include file="servicedetail/dedicated"}
{elseif $Detail.host_data.type == "cloud" /}
    {include file="servicedetail/cloud"}
{elseif $Detail.host_data.type == "dcimcloud" /}
    {include file="servicedetail/zjmfcloud"}
{elseif $Detail.host_data.type == "dcim" /}
    {include file="servicedetail/zjmfdcim"}
{elseif $Detail.host_data.type == "software" /}
    {include file="servicedetail/software"}
{elseif $Detail.host_data.type == "cdn" /}
    {include file="servicedetail/cdn"}
{elseif $Detail.host_data.type == "other" /}
    {include file="servicedetail/general"}
{elseif $Detail.host_data.type == "ssl" /}
    {include file="servicedetail/ssl"}
{else /}
{/if}

</div>
{if $ErrorMsg}{include file="error/alert" value="$ErrorMsg"}{/if}
{include file="includes/modal"}
{include file="servicedetail/upgrade"}
{include file="servicedetail/upgrade-configoptions"}
<!-- 合同蒙层 -->
{if $ForceContract}
<div class="contract_mc"></div>
<div class="modal" style="display: block;z-index:999999;width: 100%">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title">合同签订提示</h5>
			</div>
			<div class="modal-body">
                <span>该产品需要签订, 请 {if $ForceContract.base || $ForceContract.has_contract}<a href="/contract">前往签订</a>{else}<a href="/contracthost?keywords={$Detail.host_data.id}">前往签订</a>{/if}
                    {if $ForceContract.force}，逾期{$ForceContract.suspended}天未签订会{if $ForceContract.suspended_type=='suspended'}暂停产品服务{else}无法访问产品内页{/if}</span>
                {/if}
			</div>
			<div class="modal-footer">
                {if $ForceContract.base || $ForceContract.has_contract}
                    <button type="button" class="btn btn-primary" onclick="javascript: location.href='/contract'">{$Lang.determine}</button>
                {else}
                    <button type="button" class="btn btn-primary" onclick="javascript: location.href='/contracthost?keywords={$Detail.host_data.id}'">{$Lang.determine}</button>
                {/if}
                {if $ForceContract.regdated == 0 || $ForceContract.force == 0}
				<button type="button" class="btn btn-outline-light qd_cancel">{$Lang.cancel}</button>
                {/if}
			</div>
		</div>
	</div>
</div>
{/if}
<!-- 服务器内页 修改备注 弹窗 -->
<div class="modal fade" id="modifyRemarkModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalCenterTitle"
	aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered" role="document">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title" id="exampleModalCenterTitle">{$Lang.modify_remarks}</h5>
				<button type="button" class="close" data-dismiss="modal" aria-label="Close">
					<span aria-hidden="true">&times;</span>
				</button>
			</div>
			<div class="modal-body">
				<form>
					<div class="form-group row">
						<label class="col-sm-2 col-form-label text-right">{$Lang.remarks}</label>
						<div class="col-sm-9">
							<div class="input-group">
								<input id="remarkInp" type="text" value="{$Detail.host_data.remark}" class="form-control api_password"
									placeholder="{$Lang.please_input}" />
							</div>
						</div>
					</div>
				</form>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-outline-light" data-dismiss="modal">{$Lang.cancel}</button>
				<button type="button" class="btn btn-primary" onclick="modifyRemarkSubmit({$Think.get.id})">{$Lang.determine}</button>
			</div>
		</div>
	</div>
</div>
<!-- 重置密码弹窗 -->
{include file="servicedetail/model/resetPassword"}
<!-- 重装系统弹窗 -->
{include file="servicedetail/model/reinstallTheSystem"}
<!-- 升降级商品 -->
<!-- 升降级商品 -->
<div id="upgradeProductDiv"></div>
<div id="upgradeConfigDiv"></div>
<div id="orderFlowDiv"></div>
<div id="renewDiv"></div>

<script>
    // 重置密码密码校验规则
    var passwordRules =  {:json_encode($Detail.host_data.password_rule.rule)};
    var setting_web_url = '';
    //console.log('passwordRules',passwordRules)
    $(document).on('blur', '.getPassword', function(){
        veriPassword()
    })
    function veriPassword(){

        let result = checkingPwd1($(".getPassword").val(), passwordRules.num, passwordRules.upper, passwordRules.lower, passwordRules.special)

        if(result.flag) {
            $('#password-error-tip').css('display','none');
            $('.getPassword').removeClass("is-invalid");
        }else{
            $("#password-error-tip").html(result.msg);
            $(".getPassword").addClass("is-invalid");
            $('#password-error-tip').css('display','block');
        }
    }
    $(function(){
        $("#resetPassword").on('click',".create_random_pass",function(e){
            veriPassword()
        })
        $('.qd_cancel').on('click',function(){
            $('.contract_mc,.modal').hide()
        })
    })

    $(".getForce").change(function () {
        if($(this).is(':checked')){
            $('#force-error-tip').css('display', 'none');
        }else{
            $("#force-error-tip").html('请勾选同意强制关机');
            $('#force-error-tip').css('display', 'block');
        }
    });
</script>
<script src="/themes/clientarea/default/assets/js/servicedetail.js?v={$Ver}"></script>