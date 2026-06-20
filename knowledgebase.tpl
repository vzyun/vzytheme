<div class="ewy-flex-container tableFabout user-news">
    <div class="ewy-flex-66">
        <div class="ewy-card">
            {if $HelpList}
                <div class="news-list-group">
                    {foreach $HelpList as $news}
                        <a href="./knowledgebaseview?id={$news.id}"
                           class="news-list-item">
                            <div class="item-title">
                                {$news.title}
                            </div>
                            <div class="item-information">
                                <div class="information-row">
                                    <div>
                                        <i class="far fa-clock"></i>
                                        <span class="news-list-item-date">{$news.push_time|date='Y-m-d H:i'}</span>
                                    </div>
                                    <div>
                                        <i class="far fa-eye"></i>
                                        <span class="news-list-item-reading">{$news.read}</span>
                                    </div>
                                </div>
                                <div class="news-list-item-reading cutOneSHair hide-xs">
                                    {$Lang.readMore}
                                </div>
                            </div>
                        </a>
                    {/foreach}
                </div>
            {/if}
            <!-- 表单底部调用开始 -->
            {include file="includes/tablefooter" url="news"}
        </div>
    </div>

    <div class="ewy-flex-33">
        <div class="ewy-card">
            <h1 class="ewy-title">{$Lang.search}</h1>
            <div class="search-box">
                <div class="table-search">
                    <div class="row justify-content-end">
                        <div class="col-sm-12">
                            <div class="search-box">
                                <div class="position-relative">
                                    <input type="text" class="form-control" id="searchInp"
                                           placeholder="{$Lang['search_by_keyword']}">
                                    <i class="bx bx-search-alt search-icon" id="searchIcon"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <hr class="my-4">
            <div>
                <p class="text-muted">{$Lang.classification}</p>
                <ul class="list-unstyled font-weight-medium">
                    {foreach $HelpCate as $classify}
                        <li><a href="./knowledgebase?cate={$classify.id}" class="text-muted py-2 d-block"><i
                                        class="mdi mdi-chevron-right mr-1"></i> {$classify.title} <span
                                        class="badge badge-soft-success badge-pill float-right ml-1 font-size-12">{$classify.count}
                </span></a></li>
                    {/foreach}
                </ul>
            </div>
        </div>
    </div>
</div>

<script>
    $('#searchInp').on('keydown', function (e) {
        if (e.keyCode == 13) {
            location.href = 'news?keywords=' + $('#searchInp').val()
        }
    })
</script>