<div class="card ststus-box">
    <div class="card-body p-5">
        <div class="container-fluid mt-5">
            <div class="row">
                <div class="mx-auto pt-4 pb-5 col-sm-9 border d-flex flex-column justify-content-center align-items-center">
                    <img class="mt-5" src="/themes/clientarea/default/assets_custom/img/Certification_fail.png" alt="">
                    <h3 class="mt-4">{$Lang.authentication_failed}</h3>
                    <span class="text-muet mt-2">{$Lang.real_authentication_failed}</span>
                    <div class="mt-5 ">
                        <p>{$Lang.reasons_failure}：{$Verified.certifi_message.auth_fail}</p>
                    </div>
                    <div class="mt-5 mb-5">
                        {if $PersonalCertifiStatus}
                            <a href="verified?action=enterprises&step=info" style="min-width:80px;" id="resubmit"
                               class="btn btn-primary">{$Lang.re_submit}</a>
                        {else}
                            <a href="/verified?status=home" style="min-width:80px;" id="resubmit"
                               class="btn btn-primary">{$Lang.re_submit}</a>
                        {/if}

                        <a href="/verified?status=closed" style="min-width:80px;border-color:#eaeaea;color:#adadad;"
                           id="closedsubmit" class="btn btn-default ml-3">{$Lang.return}</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>