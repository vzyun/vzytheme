<article class="cube-tile">
  {if isset($title)}<div class="title">{$title}</div>{/if}
  {if isset($value)}<div class="value">{$value}</div>{/if}
  {if isset($tag)}<div class="tag">{$tag}</div>{/if}
  {if isset($extra)}{$extra}{/if}
</article>