<div class="card ststus-box">
    <div class="card-body p-5">
        <div class="container-fluid mt-5">
            <div class="row">
                <div class="mx-auto pt-4 pb-5 col-sm-9 border d-flex flex-column justify-content-center align-items-center">
                    <img class="mt-5" src="/themes/clientarea/default/assets_custom/img/Certification_review.png"
                         alt="">
                    <h3 class="mt-4">{$Lang.under_review}</h3>
                    <span class="text-muet mt-2">{$Lang.wait_for}</span>
                    <div class="mt-5 mb-5">
                        <p>{$Lang.member_id}：{$Verified.certifi_message.auth_user_id}</p>
                        <p>{$Lang.real_name}: {$Verified.certifi_message.auth_real_name}</p>
                        <p>{$Lang.id_number}: {$Verified.certifi_message.auth_card_number}</p>
                        {if ($Verified.certifi_message.img_one || $Verified.certifi_message.img_two || $Verified.certifi_message.img_three || (isset($Verified.certifi_message.img_four) && $Verified.certifi_message.img_four))}
                            <p>{$Lang.certificate_picture}
                                : {if ($Verified.certifi_message.img_one || $Verified.certifi_message.img_two || $Verified.certifi_message.img_three || $Verified.certifi_message.img_four)}{$Lang.uploaded}{else}{$Lang.not_uploaded}{/if}</p>
                        {/if}
                        <p>{$Lang.authentication_type}
                            : {$Verified.certifi_message.type=="certifi_person" ? $Lang.personal_certification :$Lang.enterprise_certification}</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>