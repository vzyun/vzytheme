{php}
    include_once $_SERVER['DOCUMENT_ROOT']."/themes/clientarea/userCenter/static/config.php";
{/php}

<link rel="stylesheet" href="{$Templatespath}/static/css/typo.css?{$version}">
<link rel="stylesheet" href="{$Templatespath}/static/css/inherit.css?{$version}">
<link rel="stylesheet" href="{$Templatespath}/static/css/module.css?{$version}">
{if $client}
    <link rel="stylesheet" href="{$Templatespath}/static/css/mobileEnd.css?{$version}">
{/if}
<link rel="stylesheet" href="//at.alicdn.com/t/c/font_4454768_wll5sjcs77g.css">
<script src="{$Templatespath}/static/script/common.js?{$version}" type="text/javascript"></script>
<script>
    $(document).ready(() => {
            new dropDownMenu('.language-switch', '.sidebar-language-dropdown');
            new dropDownMenu('.ewy-user-info', '.ewy-dropdown-content', 100);
            new dropDownMenu('.cost-dropdown', '.ewy-dropdown-cost', 100);
            const hiddenUrlMappings = {
                '/billing': ['/viewbilling'],
                // '/service': ['/servicedetail'],
                '/supporttickets': ['/viewticket'],
                '/knowledgebase': ['/knowledgebaseview'],
                '/news': ['/newsview'],
                '/systemlog': ['/loginlog', '/systemlog', '/apilog'],
            };
            initMenuHighlighter(hiddenUrlMappings);
            Menufold();
        const links = document.querySelectorAll('a');
        links.forEach(function (link) {
            if (link.textContent.includes('©智简魔方')) {
                link.parentNode.removeChild(link);
            }
        });
    });
</script>