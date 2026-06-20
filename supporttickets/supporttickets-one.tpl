<div class="ewy-flex-container">
    <div class="ewy-column">
        <div class="ewy-flex-100 ">
            <div class="bgw">
                <div class="layui-elem-quote blue-theme">
                    <p>{$Lang.ticket_top_one}</p>

                    <p>{$Lang.ticket_top_two}</p>

                    <p>{$Lang.ticket_top_three}</p>

                    <p>{$Lang.ticket_top_four}</p>

                </div>
            </div>
        </div>

        <div class="ewy-flex-100 ">
            <div class="ewy-step">
                <ol>
                    <li class="step-item active">
                        <a class="step-item-title">
                            <span class="step-item-num">1</span>
                            {$Lang.select_department_type}
                        </a>
                        <div class="step-arrow"></div>
                    </li>
                    <li class="step-item ">
                        <a class="step-item-title">
                            <span class="step-item-num">2</span>
                            {$Lang.submit_content}
                        </a>
                        <div class="step-arrow"></div>
                    </li>
                    <li class="step-item ">
                        <a class="step-item-title">
                            <span class="step-item-num">3</span>
                            {$Lang.waitingForProcessing}
                        </a>
                    </li>
                </ol>
            </div>
        </div>
        <div class="ewy-flex-100 ">
            <div class="ewy-card selectDepartment">
                <div class="problemSearch">
                    <h1 class="ewy-title"> {$Lang.problemSearch}</h1>
                    <div class="input-group mb-3">
                        <input type="text" id="helpSearch-content" class="form-control"
                               placeholder="{$Lang.search_keywords}">
                        <div class="input-group-append">
                            <button class="btn btn-sm btn-primary" type="button"
                                    id="helpSearch"> {$Lang.search}</button>
                        </div>
                    </div>
                </div>
                <div class="selectDepartment-content">
                    <h1 class="ewy-title">{$Lang.select_department}</h1>
                    {if $SubmitTicket.department}
                    {assign name="arrdepartment" value=":issubmitticketActivate($SubmitTicket)"}
                    <div class="selectDepartment-row">
                        {foreach $arrdepartment as $department}
                            <a class="selectDepartment-item"
                                    {if $department.is_product_msg}
                                        onclick="toastr.error('{$Lang.JSerror}')"
                                    {else}
                                        href="submitticket?step=2&dptid={$department.id}&is_p={$department.is_product}"
                                    {/if} >
                                <div class="selectDepartment-item-text">
                                    <h5 class="selectDepartment-item-title">
                                        {$department.name}
                                    </h5>
                                    <p class="selectDepartment-item-content">{$department.description} </p>
                                </div>
                            </a>
                        {/foreach}
                    </div>
                </div>
                {else}
                {include file="error/alert" value="{$Lang.temporary_department}"}
                {/if}
            </div>
        </div>
    </div>
</div>
</div>
