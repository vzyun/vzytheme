{if $TplName != 'login' && $TplName != 'register' && $TplName != 'pwreset' && $TplName != 'bind' && $TplName != 'loginaccesstoken' }
    </div>
    </div>
    </div>
    {if $CustomDepot.bottomCopyright}
        <div class="ewy-footer-Copyright">
            <div class="copyright {$CustomDepot.bottomTextAlign|default='right'}">
                <p>{$CustomDepot.bottomText}</p>
            </div>
        </div>
    {/if}
{/if}
<script src="/themes/clientarea/default/assets/js/app.js?v={$Ver}"></script>
{php}$hooks=hook('client_area_footer_output');{/php}
{if $hooks}
    {foreach $hooks as $item}
        {$item}
    {/foreach}
{/if}
</body>

</html>