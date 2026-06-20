<div class="card ststus-box">
    <div class="card-body p-5">
        <div class="container-fluid mt-0">
            <div class="row">
                <div class="mx-auto pb-5 col-sm-9 d-flex flex-column justify-content-center align-items-center">
                    <h3 class="mt-4"><img class="mr-4" style="width:48px;"
                                          src="/themes/clientarea/default/assets_custom/img/Certification_pass.png"
                                          alt="">{$Lang.certification_complete}</h3>
                    <span class="text-muet mt-2">{$Verified.certifi_message.type=="certifi_person" || $Verified.certifi_message.show_type == '1' ? $Lang.congratulations :$Lang.enterprisecongratulations}</span>
                    <div class="border-bottom pt-4" style="width:60%;margin:0 auto;"></div>
                    <h5 class="pt-4 font-weight-bold" style="margin-bottom: 20px;">会员信息</h5>
                    <div class="mt-4 text-center" style="width: 300px">
                        <p class="d-flex justify-content-between">
                            <span>{$Lang.member_id}：</span><span>{$Verified.certifi_message.auth_user_id}</span></p>
                        <p class="d-flex justify-content-between">
                            <span>{$Lang.real_name}: </span><span>{$Verified.certifi_message.auth_real_name}</span></p>
                        <p class="d-flex justify-content-between">
                            <span>{$Lang.id_number}: </span><span>{$Verified.certifi_message.auth_card_number}</span>
                        </p>
                        {if ($Verified.certifi_message.img_one || $Verified.certifi_message.img_two || $Verified.certifi_message.img_three || (isset($Verified.certifi_message.img_four) && $Verified.certifi_message.img_four))}
                            <p class="d-flex justify-content-between">
                                <span>{$Lang.certificate_picture}: </span><span>{if ($Verified.certifi_message.img_one && $Verified.certifi_message.img_two)}{$Lang.uploaded}{else}{$Lang.not_uploaded}{/if}</span>
                            </p>
                        {/if}
                        <p class="d-flex justify-content-between">
                            <span>{$Lang.authentication_type}: </span><span>{$Verified.certifi_message.type=="certifi_person" || $Think.get.status == 'closed' ? $Lang.personal_certification :$Lang.enterprise_certification}</span>
                        </p>
                    </div>
                    {if $Verified.certifi_message.type == 'certifi_person' || $Think.get.status == 'closed'}
                        <a id="#go-enterprises" href="verified?action=enterprises&step=info"
                           class="btn btn-primary mt-5 mb-5">{$Lang.goto_enterprise_certification}</a>
                    {/if}
                </div>
            </div>
        </div>
    </div>
</div>