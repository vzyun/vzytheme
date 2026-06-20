<!--- 侧边菜单 -->
<div class="ewynav-menu-wrapper">

    <!-- 开始左侧菜单 -->
    <ul class="ewynav-main-menu" id="ewynav-primary-menu">
        {foreach $Nav as $nv}
            <li class="ewynav-menu-item">
                <a href="{if $nv.child}javascript:void(0);{else}{$nv.url}{/if}"
                   class="{if $nv.child}mini{/if} ewynav-menu-link">
                    {if !$nv.child && $nv.fa_icon}
                        <i class="ewynav-menu-icon {$nv.fa_icon}"></i>
                    {/if}
                    <span>{$nv.name}</span>
                </a>
                {if $nv.child}
                    <ul class="ewynav-dropdown-menu" aria-expanded="false">
                        {foreach $nv.child as $subnav}
                            <li>
                                <a href="{if $subnav.child}javascript:void(0);{else}{$subnav.url}{/if}"
                                   class="ewynav-menu-link {if $subnav.child} ewynav-dropdown-toggle{/if}">
                                    {if $subnav.fa_icon}
                                        <i class="ewynav-menu-icon {$subnav.fa_icon}"></i>
                                    {/if}
                                    <span>{$subnav.name}</span>
                                </a>
                                {if $subnav.child}
                                    <ul class="ewynav-dropdown-submenu" aria-expanded="false">
                                        {foreach $subnav.child as $submenu}
                                            <li>
                                                <a href="{$submenu.url}"
                                                   class="ewynav-menu-link ewynav-submenu-item-link">
                                                    {if $submenu.fa_icon}
                                                        <i class="ewynav-menu-icon {$submenu.fa_icon}"></i>
                                                    {/if}
                                                    <span>{$submenu.name}</span>
                                                </a>
                                            </li>
                                            <!-- 第三级导航 -->
                                        {/foreach}
                                    </ul>
                                {/if}
                            </li>
                            <!-- 第二级导航 -->
                        {/foreach}
                    </ul>
                {/if}
            </li>
            <!-- 第一级导航 -->
        {/foreach}
    </ul>

</div>

