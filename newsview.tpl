<div class="ewy-flex-container tableFabout user-newscenter">
    <div class="ewy-flex-100">
        <div class="ewy-card">
            <div>
                <div class="new-center">
                    <div class="new-center-title">
                        {$ViewAnnouncement.title}
                    </div>
                    <div class="new-center-information">
                        <span class="">
                               {$ViewAnnouncement.cate_name}
                        </span>
                        <span>
                             <i class="far fa-clock"></i>
                               {$ViewAnnouncement.push_time | date='Y-m-d H:i'}
                        </span>
                        <span>
                            <i class="far fa-eye"></i>
                               {$ViewAnnouncement.read}
                        </span>
                    </div>
                </div>
                <div class="articleContent">
                    <div>
                        {$ViewAnnouncement.content|raw}
                    </div>
                </div>
                {if $ViewAnnouncement.label}
                    <div class="labelContent">
                        <h1 class="text-warning">{$Lang.label}:</h1>
                        <ul class="new-label">
                            {foreach $ViewAnnouncement.label as $label}
                                <li class="new-label-item btn btn-light">{$label}</li>
                            {/foreach}
                        </ul>
                    </div>
                {/if}
                <div class="recommendedArticles">
                    {if $ViewAnnouncement.prev}
                        <a href="newsview?id={$ViewAnnouncement.prev.id}"
                           class="text-primary">
                            {$Lang.previousArticle} ： {$ViewAnnouncement.prev.title}
                        </a>
                    {/if} {if $ViewAnnouncement.next}
                        <a href="newsview?id={$ViewAnnouncement.next.id}"
                           class="text-primary">
                            {$Lang.nextArticle}： {$ViewAnnouncement.next.title}
                        </a>
                    {/if}
                </div>
            </div>
        </div>
    </div>
</div>

