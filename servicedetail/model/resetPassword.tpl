<div class="modal fade" id="moduleResetPass" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel"
     aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title mt-0">{$Lang.reset_password}</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <form id="resetPassword">
                <div class="modal-body">
                    <div class="form-group row mb-4">
                        <label for="horizontal-firstname-input"
                               class="col-md-3 col-form-label d-flex justify-content-end">{$Lang.password}</label>
                        <div class="col-md-6">
                            <input type="text" class="form-control getPassword" name="password">
                        </div>
                        <div class="col-md-1 fs-18 d-flex align-items-center">
                            <i class="fas fa-dice create_random_pass pointer" onclick="create_random_pass()"></i>
                        </div>
                        <label id="password-error-tip" class="control-label error-tip" for="password"></label>
                    </div>
                    <div class="form-group row ">
                        <label for="horizontal-firstname-input"
                               class="col-md-3 col-form-label d-flex justify-content-end">温馨提示</label>
                        <div class="col-md-8 pt-9">
                            <div class="layui-elem-quote orange-theme  centered">
                                <p>{$Lang.reset_pwd_tip_one}</p>
                                <p> {$Lang.reset_pwd_tip_two}</p>
                                <p>{$Lang.reset_pwd_tip_three} </p>
                            </div>
                        </div>
                    </div>
                    <div class="form-group row">
                        <label for="horizontal-firstname-input"
                               class="col-md-3 col-form-label d-flex justify-content-end">强制关机</label>
                        <div class="col-md-9 pt-9">
                            <div class="custom-control custom-checkbox">
                                <input type="checkbox" class="custom-control-input getForce" id="force" name="force">
                                <label class="custom-control-label" for="force">同意强制关机</label>
                            </div>
                        </div>
                        <label for="horizontal-firstname-input"
                               class="col-md-3 col-form-label d-flex justify-content-end"></label>
                        <div class="col-md-8">
                            <label id="force-error-tip" class="control-label text-danger" style="display:none"
                                   for="force">请同意强制关机</label>
                        </div>
                    </div>
                </div>


                <input type="hidden" name="func" value="crack_pass">
                <input type="hidden" name="id" value="{$Think.get.id}">
            </form>
            <div class="modal-footer">
                <button type="button" class="btn btn-default" data-dismiss="modal">{$Lang.cancel}</button>
                <button type="button" class="btn btn-primary submit"
                        onclick="moduleResetPass($(this))">{$Lang.determine}</button>
            </div>
        </div>
    </div>
</div>


