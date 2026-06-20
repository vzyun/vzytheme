<div class="ewy-flex-container tableFabout user-newscenter">
    <div class="ewy-flex-100">
        <div class="ewy-card">
            <div>
                <div class="new-center">
                    <div class="new-center-title">
                        {$KnowledgeBaseArticle.title}
                    </div>
                    <div class="new-center-information">
                        <span class="">
                               {$KnowledgeBaseArticle.cate_name}
                        </span>
                        <span>
                             <i class="far fa-clock"></i>
                               {$KnowledgeBaseArticle.push_time | date='Y-m-d H:i'}
                        </span>
                        <span>
                            <i class="far fa-eye"></i>
                               {$KnowledgeBaseArticle.read}
                        </span>
                    </div>
                </div>
                <div class="articleContent">
                    <div>
                        {$KnowledgeBaseArticle.content|raw}
                    </div>
                </div>
                {if $KnowledgeBaseArticle.label}
                    <div class="labelContent">
                        <h1 class="text-warning">{$Lang.label}:</h1>
                        <ul class="new-label">
                            {foreach $KnowledgeBaseArticle.label as $label}
                                <li class="new-label-item btn btn-light">{$label}</li>
                            {/foreach}
                        </ul>
                    </div>
                {/if}
                <div class="recommendedArticles">
                    {if $KnowledgeBaseArticle.prev}
                        <a href="knowledgebaseview?id={$KnowledgeBaseArticle.prev.id}"
                           class="text-primary">
                            {$Lang.previousArticle}： {$KnowledgeBaseArticle.prev.title}
                        </a>
                    {/if} {if $KnowledgeBaseArticle.next}
                        <a href="knowledgebaseview?id={$KnowledgeBaseArticle.next.id}"
                           class="text-primary">
                            {$Lang.nextArticle}： {$KnowledgeBaseArticle.next.title}
                        </a>
                    {/if}
                </div>
            </div>
        </div>
    </div>
</div>

