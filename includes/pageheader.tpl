<div class="ewy-container-fluid">
    {assign name="isCloud" value=':pagehead($Detail.host_data.type)'}
    {if $TplName == 'viewbilling'}
        <h4 class="mb-0 font-size-18">{$Title} - {$Get.id}</h4>
    {elseif $TplName == 'newsview'}
        <div class="breadcrumbsTitle">
            <div class="ewy-row-txt">
                {if $client}
                    <h4>{$Lang.fullText}</h4>
                {else}
                    <h4>{$ViewAnnouncement.title}</h4>
                    <span class="text-dark"> _ {$ViewAnnouncement.push_time | date='Y-m-d H:i'}</span>
                {/if}
            </div>
            <div>
                <a class="btn btn-primary" href="javascript:history.go(-1);">{$Lang.returnToList}</a>
            </div>
        </div>
    {elseif $TplName == 'knowledgebaseview'}
        <div class="breadcrumbsTitle">
            <div class="ewy-row-txt">
                {if $client}
                    <h4>{$Lang.fullText}</h4>
                {else}
                    <h4>{$KnowledgeBaseArticle.title}</h4>
                    <span class="text-dark"> _ {$KnowledgeBaseArticle.push_time | date='Y-m-d H:i'}</span>
                {/if}
            </div>
            <div>
                <a class="btn btn-primary" href="javascript:history.go(-1);">{$Lang.returnToList}</a>
            </div>
        </div>
    {elseif $TplName == 'service'}
        <div class="breadcrumbsTitle">
            <div class="ewy-row-txt">
                <h4>{$Title}
                    <span class="numberOfInstances">({$Total})</span>
                </h4>
            </div>
            <div>
                {if $client && $nav_info.orderFucUrl}
                    <div class="productList_page">
                        <a href="{$nav_info.orderFucUrl}" class="productList_page_pus">
                            <i class="Uicon icon-fenxiang1"></i>
                            <p>{$Lang.createAnInstance}</p>
                        </a>
                        <a class="productList_page_search" onclick="openPopUpWindow('#searchModal')">
                            <i class="Uicon icon-sousuo1"></i>
                        </a>

                        <a class="productList_page_screen" onclick="openPopUpWindow('#screenModal')">
                            <i class="Uicon icon-jiangxu1"></i>
                        </a>
                    </div>
                {/if}
            </div>
        </div>
    {elseif $TplName == 'servicedetail' && $isCloud }
        <style>
            :root {
                --nav-top-h-page: fit-content;
            }

            .dropdown-item {
                padding: 0.35rem 0.5rem;
                display: inline-block;
                width: fit-content;
            }
        </style>
        {include file="servicedetail/cloudhead"}

    {elseif $TplName == 'viewticket' }
        <div class="breadcrumbsTitle">
            <div class="ewy-row-txt">
                <h4>{$Title}</h4>
            </div>
            <div>
                <a href="/supporttickets" class="btn  btn-light">
                    {$Lang.cancel}
                </a>
            </div>
        </div>
    {elseif $TplName == 'clientarea'}
        <div class="breadcrumbsTitle">
            <h4>{$Title}</h4>
        </div>
        <!--      为防范支付风险，保护您的账号安全，结合相关法律规定，请在购买云服务资源前完成实名认证 -->
    {else}
        <div class="breadcrumbsTitle">
            <h4>{$Title}</h4>
        </div>
    {/if}
</div>
<script>
    $(function () {
        $('.backBtn').hide()
    })
</script>