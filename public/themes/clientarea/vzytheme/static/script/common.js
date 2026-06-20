$(document).ready(function () {
    // 如果存在.ewy-tabs 并且同级不存在.ewy-tabs.prevent
    $('.ewy-tabs').not('.prevent').each(function () {
        $(this).find('.ewy-tabs-item').click(function () {
            $(this).addClass('active').siblings().removeClass('active');

            $('.ewy-content-card').find('.ewy-tabs-row').eq($(this).index()).addClass('active').siblings().removeClass('active');
        });
    });

    //获取.ewy-container-fluid的高度，赋值给var(--nav-top-h-page)
    const navTopH = $('.ewy-container-fluid').height();
    document.documentElement.style.setProperty('--nav-top-h-page', `${navTopH}px`);


    $("#helpSearch-content").keydown(function (event) {
        if (event.keyCode === 13) {
            $("#helpSearch").click();
        }
    });

    $("#helpSearch").click(function () {
        var content = $("#helpSearch-content").val();
        if (content === "") {
            toastr.error("请输入搜索内容");
            return false;
        }
        window.location.href = "/knowledgebase?keywords=" + content;
    });


    function maxwidth() {
        const windowWidth = document.documentElement.clientWidth,
            windowHeight = document.documentElement.clientHeight;
        $('body').css('--windowWidth', windowWidth + 'px');
        if (windowWidth > 768) {
            $('.ewy-main-content').css({'max-width': windowWidth, 'min-height': windowHeight});
        }
    }

    maxwidth();

    if ($('.btnCopy').length) {
        let clipboard = new ClipboardJS('.btnCopy');
        // data-clipboard-text="内容"
        clipboard.on('success', function (e) {
            toastr.success('复制成功');
            e.clearSelection();
        });
        clipboard.on('error', function (e) {
            toastr.error('复制失败');
        });
    }
    tabsmore();
    //监控屏幕大小变化
    $(window).resize(function () {
        maxwidth();
    });
});

//消息提示
function messagePrompt(msg, code = 'error') {
    if (code === 'error') {
        toastr.error(msg);
    }
    if (code === 'success') {
        toastr.success(msg);
    }
    if (code === 'warning') {
        toastr.warning(msg);
    }
    if (code === 'info') {
        toastr.info(msg);
    }
}

function logid_init() {
    $(document).ready(() => {
        const windowWidth = document.documentElement.clientWidth;
        if (windowWidth > 768) {
            // 设置初始UI布局
            const setUILayout = () => {
                const height = $(window).height();
                $(".login-container").css("height", height);
                const footerHeight = $(".login-footer").height();
                const headHeight = $(".login-head").height();
                const maxheight = height - footerHeight - headHeight;
                $(".login-mian-form").css("max-height", maxheight - 40);
                $(".login-mian-container").css("height", maxheight);
            };

            // 初始化UI布局
            setUILayout();

            // 监听屏幕大小变化，实时更新UI布局
            $(window).resize(() => {
                setUILayout();
            });
        } else {
            const headHeight = $(".login-head").height();
            $(".login-mian").css("margin-top", headHeight + 30);
        }
        // 切换标签和表单显示状态
        const toggleTabAndForm = function () {
            $(".login-tab-item").removeClass('active');
            $(this).addClass('active');
            const dataId = $(this).attr("data-id");

            if (dataId === "email") {
                $("#email").addClass('active');
                $("#phone").removeClass('active');
            } else if (dataId === "phone") {
                $("#phone").addClass('active');
                $("#email").removeClass('active');
            }

            // 移动 transitionSwitching 元素
            moveTransitionSwitching($(this));
        };

        const moveTransitionSwitching = ($activeTab) => {
            const offset = $activeTab.position();
            const width = $activeTab.outerWidth();

            $(".transitionSwitching").css({
                left: `${offset.left}px`, width: `${width}px`,
            });
        };

        $(".login-tab-item").click(toggleTabAndForm);

        const $activeTab = $(".login-tab-item.active").first();
        if ($activeTab.length) {
            moveTransitionSwitching($activeTab);
        }


        const defaultCode = $('#phoneCodeSel').val();
        $('.custom-dropdown-list li').each(function () {
            if ($(this).data('value') === defaultCode) {
                const defaultText = $(this).text();
                $('.custom-dropdown-selection').text(defaultText); // 设置默认显示的文本
            }
        });

        $('.custom-dropdown-selection').click(() => {
            $('.custom-dropdown-list').toggle();
        });

        $('.custom-dropdown-list li').click(function () {
            const selectedText = $(this).text();
            const selectedValue = $(this).data('value');
            $('.custom-dropdown-selection').text(selectedText);
            $('.custom-dropdown-list').hide();
            $('#phoneCodeSel').val(selectedValue);
        });

        $(document).click((e) => {
            if (!$(e.target).closest('.custom-dropdown').length) {
                $('.custom-dropdown-list').hide();
            }
        });

        $('#customCheckbox').click(function () {
            $(this).toggleClass('checked');
            const isChecked = $(this).hasClass('checked');
            $('#agreePrivacy').val(isChecked ? '1' : '0');
        });
    });
}


function Menufold() {
    //手机端菜单显示隐藏
    $('.menuButtons').click(function () {
        $(this).closest('.menuButtons').find('.menu-btn').toggleClass('close');
        $('.ewy-sidebar').toggleClass('isswitch');
    });

    const sidebar = $('.ewy-sidebar');
    if (sidebar.length === 0) {
        return;
    }
    let isCollapsed = false; // 存储当前是否开启了收缩的状态
    const originalWidth = getComputedStyle(document.documentElement).getPropertyValue('--nav-l-w').trim();
    const menupadding = getComputedStyle(document.documentElement).getPropertyValue('--menupadding').trim();
    const menuiconWidth = 18;
    const collapsedWidth = `${parseFloat(menupadding) * 2 + menuiconWidth}px`;

    // 更新侧边栏宽度和样式
    const updateSidebar = (collapse) => {
        const width = collapse ? collapsedWidth : originalWidth;
        document.documentElement.style.setProperty('--nav-l-w', width);
        sidebar.toggleClass('collapsed', collapse);
    };

    // 切换侧边栏状态
    $('.navigationButtons').click(function () {
        isCollapsed = !isCollapsed;
        $(this).attr('data-original-title', isCollapsed ? '关闭折叠' : '开启折叠');
        sidebar.toggleClass('isswitch');
        updateSidebar(isCollapsed);
    });

    // 鼠标悬停逻辑
    sidebar.mouseenter(function () {
        if (isCollapsed) {
            updateSidebar(false); // 展开侧边栏
        }
    }).mouseleave(function () {
        if (isCollapsed) {
            updateSidebar(true); // 收回侧边栏
        }
    });
};


function initMenuHighlighter(hiddenUrlMappings = []) {
    if ($('#ewynav-primary-menu').length === 0) {
        return;
    }

    //监听所有点击的a链接，存入localStorage
    $('a').on('click', function () {
        //如果访问的是servicedetail 不存储  同时不同于javascript:void(0);
        if (!this.href.includes('/servicedetail')
            && this.href !== ''
            && !this.href.includes('javascript')
        ) {
            localStorage.setItem('lastClickedMenu', this.href);
        }
    });

    const currentUrl = `${window.location.protocol}//${window.location.host}${window.location.pathname}`;
    const currentQueryString = window.location.search;
    const pathname = window.location.pathname;

    $('#ewynav-primary-menu a').each(function () {
        const menuUrl = this.href.split('?')[0];
        const menuQueryString = this.href.includes('?') ? this.href.substring(this.href.indexOf('?')) : '';

        if (menuUrl === currentUrl && (menuQueryString === currentQueryString || menuQueryString === '')) {

            highlightMenuItem($(this));
        }
    });

    // 检查是否需要根据localStorage中的信息高亮菜单项
    if (pathname.includes('/servicedetail')) {
        const lastClickedMenu = localStorage.getItem('lastClickedMenu');
        if (lastClickedMenu && lastClickedMenu.includes('/service')) {
            $('#ewynav-primary-menu a').each(function () {
                if (this.href === lastClickedMenu) {
                    highlightMenuItem($(this));
                }
            });
        }
    }

    Object.entries(hiddenUrlMappings).forEach(([key, value]) => {
        if (value.some(v => pathname.includes(v))) {
            $('#ewynav-primary-menu a').each(function () {
                const menuUrl = this.href.split('?')[0];
                if (menuUrl.includes(key)) {
                    highlightMenuItem($(this));
                }
            });
        }
    });

    $('.ewynav-dropdown-toggle').on('click', function (e) {
        e.preventDefault();
        $(this).toggleClass('active').parent().toggleClass('active').siblings().removeClass('active');
        const $submenu = $(this).next('.ewynav-dropdown-submenu');

        // 使用.stop(true, true)来清除队列并完成当前动画，避免动画堆积
        $submenu.stop(true, true).slideToggle();

        $submenu.attr('aria-expanded', $submenu.attr('aria-expanded') === 'true' ? 'false' : 'true');
    });

    function highlightMenuItem($item) {
        $item.addClass('itemactive').parents('li').addClass('active');
        $item.parents('.ewynav-dropdown-submenu').prev('.ewynav-dropdown-toggle').addClass('active');
        $item.parents('.ewynav-dropdown-submenu').addClass('active');
    }
}

function dropDownMenu(Switch, Dropdown, Speed = 230, add = 'active') {
    if (!Switch || !Dropdown) return;
    let timeout;
    const languageSwitch = Switch,
        sidebarLanguageDropdown = Dropdown,
        $dropdown = $(sidebarLanguageDropdown),
        animationSpeed = Speed;

    $(document).on('mouseenter', languageSwitch, function () {
        $dropdown.stop(true, true).slideDown(animationSpeed);
        $(languageSwitch).addClass('active');
    });

    $(document).on('mouseleave', languageSwitch + ', ' + sidebarLanguageDropdown, function () {
        clearTimeout(timeout);
        timeout = setTimeout(function () {
            $dropdown.stop(true, true).slideUp(animationSpeed);
            $(languageSwitch).removeClass('active');
        }, 300);
    });

    $(document).on('mouseenter', sidebarLanguageDropdown, function () {
        clearTimeout(timeout);
    });
}

function tabsmore() {
    if ($('.ewy-tabs').length === 0) {
        return;
    }
    var maxWidth = $('.ewy-tabs').outerWidth();
    var totalWidth = 0;

    // 创建下拉内容容器但不立即显示
    var dropdownContent = $('<div class="tabs-dropdown-content"></div>').css('display', 'none');
    $('.ewy-tabs').append(dropdownContent);

    $('.ewy-tabs-item').each(function () {
        totalWidth += $(this).outerWidth(true);
        if (totalWidth > maxWidth) {
            $(this).appendTo(dropdownContent);
        }
    });

    if (dropdownContent.children().length > 0) {
        $('.ewy-tabs').append('<div class="tabs-dropbtn"><i class="Uicon icon-jiantou_yemian_xiangyou"></i></div>');
        $('.tabs-dropbtn').click(function () {
            dropdownContent.toggle();
        });
    }
}


function productManagement(serviceList, client) {

    //传入参数，验证 inspect
    function validateinspect() {
        let arr = []
        for (let i = 0; i < serviceList.length; i++) {
            let item = serviceList[i]
            arr.push(item.status)
        }
        return arr
    }

    if (serviceList.length > 0) {

    }
    // 初始化表格
    if ($('.row-checkbox:checked').length) {
        $('#readBtn').removeAttr('disabled').removeClass('not-allowed');
    } else {
        $('#readBtn').attr('disabled', 'disabled').addClass('not-allowed');
    }

    let inspect = ['已激活', '已暂停', '已暫停', '已啟動', 'Active', 'Suspended'];
    let inspectplStatus = ['已激活', '已啟動', 'Active'];

    // 初始化时检查每个复选框
    $('.row-checkbox').each(function () {
        let thisStatus = $(this).closest('tr').find('td').eq(2).find('.badge-pill').text();
        // 去掉空格等
        thisStatus = thisStatus.replace(/\s*/g, "");
        if (!inspect.includes(thisStatus)) {
            $(this).prop('disabled', true);
        }
    });

    // 表格多选
    $('input[name="headCheckbox"]').on('change', function () {

        $('.row-checkbox:not(:disabled)').prop("checked", $(this).is(':checked'))
        if ($('.row-checkbox:checked').length) {
            $('#readBtn').removeAttr('disabled').removeClass('not-allowed');
        } else {
            $('#readBtn,#bulkOperation').attr('disabled', 'disabled').addClass('not-allowed');
        }

        // 以产品状态来判断批量操作按钮是否启用
        let xfStatus = true;
        let plStatus = true;
        // 仅包含未被禁用的复选框
        const allCheck = [...$('.row-checkbox:checked').not(':disabled')];

        allCheck.forEach(res => {
            let thisStatus = $(res).closest('tr').find('.badge-pill').text();
            thisStatus = thisStatus.replace(/\s*/g, "");
            if (!inspect.includes(thisStatus)) {
                xfStatus = false;
            }
        });
        allCheck.forEach(res => {
            let thisStatus = $(res).closest('tr').find('.badge-pill').text();
            thisStatus = thisStatus.replace(/\s*/g, "");
            if (!inspectplStatus.includes(thisStatus)) {
                plStatus = false;
            }
        });


        // 处理续费
        if (xfStatus && allCheck.length > 0) {
            $("#readBtn").removeAttr("disabled").removeClass('not-allowed');
        } else {
            $("#readBtn").attr("disabled", "disabled").addClass('not-allowed');
        }

        // 处理批量操作
        if (plStatus && allCheck.length > 0) {
            $("#bulkOperation").removeAttr("disabled").removeClass('not-allowed');
            $('.batch').removeAttr('disabled');
        } else {
            $("#bulkOperation").attr("disabled", "disabled").addClass('not-allowed');
            $('.batch').attr('disabled', 'disabled');
        }
    });

    //单选
    $('.row-checkbox').on('change', function () {

        $('input[name="headCheckbox"]').prop('checked', $('.row-checkbox:not(:disabled)').length === $('.row-checkbox:checked:not(:disabled)').length)


        // 下面这个判断处理底部按钮的disabled
        if ($('.row-checkbox:checked').length) {
            $('#readBtn,#bulkOperation').removeAttr('disabled').removeClass('not-allowed');
        } else {
            $('#readBtn,#bulkOperation').attr('disabled', 'disabled').addClass('not-allowed');
        }

        let statusArr = getCheckStatus() // 获取所有勾选的状态
        if (statusArr.every(i => i == 'Pending')) {
            $('#bulkOperation').addClass('not-allowed').attr('disabled', 'disabled');
        } else {
            $('#bulkOperation').removeClass('not-allowed').removeAttr('disabled');
        }


        // 以产品状态来判断批量操作按钮是否启用
        let xfStatus = true;
        let plStatus = true;

        const allCheck = [...$('.row-checkbox:checked').not(':disabled')];

        allCheck.forEach(res => {
            let thisStatus = $(res).closest('tr').find('.badge-pill').text();
            thisStatus = thisStatus.replace(/\s*/g, "");
            if (!inspect.includes(thisStatus)) {
                xfStatus = false;
            }
        })
        allCheck.forEach(res => {
            let thisStatus = $(res).closest('tr').find('.badge-pill').text();
            thisStatus = thisStatus.replace(/\s*/g, "");
            if (!inspectplStatus.includes(thisStatus)) {
                plStatus = false;
            }
        })

        // 处理续费
        if (xfStatus && allCheck.length > 0) {
            $("#readBtn").removeAttr("disabled").removeClass('not-allowed');
        } else {
            $("#readBtn").attr("disabled", "disabled").addClass('not-allowed');
        }

        // 处理批量操作
        if (plStatus && allCheck.length > 0) {
            $("#bulkOperation").removeAttr("disabled").removeClass('not-allowed');
            $('.batch').removeAttr('disabled');
        } else {
            $("#bulkOperation").attr("disabled", "disabled").addClass('not-allowed');
            $('.batch').attr('disabled', 'disabled');
        }
    });

    $('#readBtn').on('click', function () {
        var idArr = getCheckbox()
        var str = idArr.reduce(function (total, item) {
            return total + '&host_ids[]=' + item
        }, '')
        location.href = '/mulitrenew?' + str
    })

    // 获取所有勾选项的id
    const getCheckbox = function () {
        // 勾选的id
        const ids = []
        // 所有表格内的checkbox
        const allCheck = [...$('.row-checkbox:checked').not(':disabled')];
        for (const key in allCheck) {
            if (Object.hasOwnProperty.call(allCheck, key)) {
                const item = allCheck[key];
                ids.push(item.id.substring(11))
            }
        }
        return ids
    }
    // 获取所有勾选项的Status
    const getCheckStatus = function () {
        // 勾选的id
        const statusArr = []
        // 所有表格内的checkbox
        const allCheck = [...$('.row-checkbox:checked').not(':disabled')];
        for (const key in allCheck) {
            if (Object.hasOwnProperty.call(allCheck, key)) {
                const item = allCheck[key];
                statusArr.push($(item).attr('data-status'))
            }
        }
        return statusArr
    }

    // 给当前页数据加属性
    for (let i = 0; i < serviceList.length; i++) {
        const item = serviceList[i]
        item.loading = false
        item.status = {
            data: {
                des: '',
                status: ''
            },
            status: 0
        }
    }

    getStatus(serviceList, client) // 请求列表电源状态
}

// 获取所有勾选项的id
var getCheckbox = function () {
    // 勾选的id
    const ids = []
    // 所有表格内的checkbox
    const allCheck = [...$('.row-checkbox:checked')]
    for (const key in allCheck) {
        if (Object.hasOwnProperty.call(allCheck, key)) {
            const item = allCheck[key];
            ids.push(item.id.substring(11))
        }
    }
    return ids
};

let loopStatusTimer = null; // 循环定时器
let batchObj = { // 发请求用的对象
    id: [],
    func: '',
    code: ''
};
let tableMul = getCheckbox()

function handleOperating(command) { // 批量操作
    clearInterval(loopStatusTimer)
    batchObj.id.length = 0
    batchObj.func = command
    tableMul = getCheckbox()
    // vue那边的逻辑，直接赋值也行，因为那边的item是row，这边的item直接就是id，所以可以直接push
    for (let i = 0; i < tableMul.length; i++) {
        const item = tableMul[i]
        batchObj.id.push(item)
    }

    $.ajax({
        type: "post",
        url: '' + '/provision/default',
        data: batchObj,
        success: function (data) {
            if (data.status == 200) {
                toastr.success(data.msg)

                loopGetStatus(serviceList)
            }
        }
    });
};

function getStatus(items, client) { // 获取列表电源状态
    const obj = {
        id: [],
        func: 'status ',
        code: ''
    }
    items = items.filter(i => {
        if (i.status.data) return i.status.data.status !== 'on';
        //return i.status?.data?.status !== 'on'
    })
    if (Array.isArray(items)) {
        for (let i = 0; i < items.length; i++) {
            const element = items[i]
            obj.id.push(element.id)
        }
    }
    if (!obj.id.length) {
        clearInterval(loopStatusTimer)
        loopStatusTimer = null
        return
    }

    $.ajax({
        type: "post",
        url: '' + '/provision/default',
        data: obj,
        success: function (data) {
            for (const k in data.data) {
                const element = data.data[k]
                if (element.status === 200) {
                    $(`#service${k}`)
                        .show()
                        .attr('data-original-title', element.data.des);
                    client ? m_setColor(element, k) : setColor(element, k)
                }
            }
        }
    });

};

function getSingleStatus(id, client = false) { // 单个查状态
    const loadingIcon = `<i class="bx bx-loader bx-spin font-size-14 text-dark" style="position: relative; top: -1px;"></i>`
    if (client) {
        $(`#service${id}`).removeClass().addClass('bx bx-loader');
    } else {
        $(`#service${id}`).removeClass().addClass('dots ing_color').html(loadingIcon);
    }
    const obj = {
        id: [id],
        func: 'status ',
        code: ''
    }
    $.ajax({
        type: "post",
        url: '' + '/provision/default',
        data: obj,
        success: function (data) {

            const result = data.data[id]
            if (result.status === 200) {
                $(`#service${id}`)
                    .show()
                    .attr('data-original-title', result.data.des);
                $(`#service${id}`).removeClass().addClass('dots');
                client ? m_setColor(result, id) : setColor(result, id)
            }
        }
    });
};

function m_setColor(item, id) {

    let powerStatus = item.data;
    $("[id^='service']").removeClass();
    $(`#servicestatus${id}`).text(item.data.des);
    if (powerStatus.status === 'process') {
        $(`#service${id}`).addClass('bx bx-loader')
    } else if (powerStatus.status === 'on') {
        $(`#service${id}`).addClass('instance-start')
    } else if (powerStatus.status === 'off') {
        $(`#service${id}`).addClass('instance-closed')
    } else if (powerStatus.status === 'waiting') {
        $(`#service${id}`).addClass('instance-waitOn')
    } else if (powerStatus.status === 'suspend') {
        $(`#service${id}`).addClass('instance-pause')
    } else if (powerStatus.status === 'wait_reboot' || powerStatus.status === 'wait') {
        $(`#service${id}`).addClass('instance-waiting')
    } else if (powerStatus.status === 'cold_migrate') {
        $(`#service${id}`).addClass('iconfont icon-shujuqianyi')
    } else if (powerStatus.status === 'hot_migrate') {
        $(`#service${id}`).addClass('iconfont icon-shujuqianyi')
    } else {
        $(`#service${id}`).addClass('instance-unknown')
    }

}


function setColor(item, id) {
    if (item.data.status === 'on') {
        $(`#service${id}`).removeClass().addClass('dots on_color').html('');
    } else if (item.data.status === 'off') {
        $(`#service${id}`).removeClass().addClass('dots off_color').html('');
    } else if (item.data.status === 'unknown') {
        $(`#service${id}`).removeClass().addClass('dots unknown_color').html('');
    } else if (item.data.status === 'process') {
        const loadingIcon = `<i class="bx bx-loader bx-spin font-size-14 text-dark" style="position: relative; top: -1px;"></i>`
        $(`#service${id}`).removeClass().addClass('dots ing_color').html(loadingIcon);
    }
};

function loopGetStatus(items) { // 循环5分钟
    if (loopStatusTimer !== null) { // 如果不是初始值，则恢复成初始值
        clearInterval(loopStatusTimer)
    }
    let endTime = 0
    getStatus(items) // 先调用一次
    loopStatusTimer = setInterval(async () => {
        if (endTime >= 300) { // 超过300秒
            clearInterval(loopStatusTimer)
            loopStatusTimer = null
            return
        }
        getStatus(serviceList)
        endTime += 15
    }, 15 * 1000)
};


// 修改备注
var rowId = 0

function editNotesHandleClick(id, notes) {
    rowId = id
    $('#modifyNotesModal').modal('show')
    $('#notesInp').val(notes)
}

function openPopUpWindow(id) {
    $(id).modal('show')
}


//切换部门
function changeDepartment(e) {
    window.location.href = 'submitticket?step=2&is_p=' + e.find('option:selected').data('isp') + '&dptid=' + e.val()
}

//提交工单
function submitTicket(viewticket = null) {
    const uploadBtn = document.querySelector('.upload-btn');
    const imageContainer = document.getElementById('image-container');
    const fileUpload = document.getElementById('file-upload');
    const forms = document.querySelectorAll('.needs-validation');
    let selectedFiles = [];
    const urlParams = new URLSearchParams(window.location.search);
    const isP = urlParams.get('is_p') || 0;

    uploadBtn.addEventListener('click', () => {
        if (imageContainer.querySelectorAll('.image-preview').length < 4) {
            fileUpload.click();
        } else {
            toastr.error('添加失败，最多只能上传4张图片');
        }
    });

    fileUpload.addEventListener('change', (e) => {
        const files = e.target.files;
        if (files.length > 0) {
            const file = files[0];
            const fileType = file.type;
            const validTypes = ['image/jpeg', 'image/jpg', 'image/gif', 'image/png'];
            const validFilename = /^[a-zA-Z0-9_.\-\p{L}]*$/u.test(file.name);
            if (validTypes.includes(fileType) && file.size <= 2097152 && validFilename) { // 2MB
                const reader = new FileReader();
                reader.onload = (e) => {
                    const imgContainer = document.createElement('div');
                    imgContainer.className = 'image-preview';
                    imgContainer.style.backgroundImage = `url(${e.target.result})`;

                    const deleteBtn = document.createElement('button');
                    deleteBtn.className = 'delete-btn';
                    deleteBtn.textContent = '×';
                    deleteBtn.onclick = function () {
                        const index = selectedFiles.indexOf(file);
                        if (index > -1) {
                            selectedFiles.splice(index, 1); // 从数组中移除
                        }
                        this.parentNode.remove();
                        if (!imageContainer.querySelector('.image-preview')) {
                            const placeholderDiv = document.createElement('div');
                            placeholderDiv.className = 'placeholder';
                            placeholderDiv.textContent = '';
                            imageContainer.appendChild(placeholderDiv);
                        }
                    };

                    const filenameDiv = document.createElement('div');
                    filenameDiv.className = 'filename';
                    filenameDiv.textContent = file.name;

                    imgContainer.appendChild(deleteBtn);
                    imgContainer.appendChild(filenameDiv);
                    imageContainer.appendChild(imgContainer);

                    if (imageContainer.querySelector('.placeholder')) {
                        imageContainer.removeChild(imageContainer.querySelector('.placeholder'));
                    }
                    selectedFiles.push(file); // 添加到数组中
                };
                reader.readAsDataURL(file);
            } else {
                if (!validTypes.includes(fileType)) {
                    toastr.error('上传失败，只允许上传 jpg, jpeg, gif, png 格式的文件');
                } else if (!validFilename) {
                    toastr.error('上传失败，文件名不能包含特殊符号或空格，请修改文件名后再次上传');
                } else {
                    toastr.error('上传失败，文件必须小于2MB');
                }
            }
        }
        fileUpload.value = '';
    });

    forms.forEach(form => {
        form.addEventListener('submit', event => {
            event.preventDefault();
            event.stopPropagation();
            if (!form.checkValidity()) {
                toastr.error('提交失败，标题或内容不能为空！');
                event.preventDefault();
                event.stopPropagation();
            } else if (isP == 1 && (!document.getElementById('hostid').value || document.getElementById('hostid').value === '0')) {
                toastr.error('提交失败，请先选择相关产品后再提交');
                event.preventDefault();
                event.stopPropagation();
            } else {
                const formData = new FormData(form);

                // 将所有选中的图片添加到FormData
                selectedFiles.forEach((file, index) => {
                    formData.append(`attachments[${index}]`, file, file.name);
                });

                const submitBtn = document.querySelector('.submitBtn');
                submitBtn.innerHTML = `<i class="bx bx-loader bx-spin font-size-16 align-middle mr-2"></i>提交工单`;
                submitBtn.disabled = true;

                fetch('', {
                    method: 'POST',
                    body: formData,
                }).then(response => {
                    if (response.ok) {
                        if (viewticket === 'viewticket') {
                            toastr.success('提交成功！');
                            let url = window.location.href;
                            window.location.href = url;
                        } else {
                            toastr.success('提交成功，感谢您的反馈！');
                            window.location.href = '/supporttickets';
                        }
                    } else {
                        toastr.error('服务器处理请求失败');
                        throw new Error('服务器处理请求失败。');
                        window.location.reload();
                    }
                });

            }

            form.classList.add('was-validated');
        }, false);
    });
}


// 云服务器获取电源状态
function getPowerStatuscloud(queryid, queryunknown) {

    $('#powerStatusIcon').removeClass()
    $('#powerStatusIcon').addClass('loader')


    const RescueForceDiv = () => {
        $('#moduleDcimCloudRescueForceDiv').show();
        $('#moduleDcimCloudRescueForceDiv').addClass('force_show');
    }
    $.ajax({
        type: "POST",
        url: '/provision/default',
        data: {
            id: queryid,
            func: 'status'
        },
        success: function (data) {
            $('#powerStatusIcon').attr('data-content', data.data ? data.data.des : data.msg)

            if (data.data && data.data.des == '开机') data.data.des = '运行中'

            $('#statusText').text(data.data ? data.data.des : data.msg)
            $('#powerStatusIcon').removeClass()
            if (data.status != 200) {
                powerStatus.status = 'unknown'
                powerStatus.des = data.msg
                $('#powerStatusIcon').addClass('instance-unknown')
            } else {
                powerStatus.status = data.data ? data.data.status : 'unknown'
                powerStatus.des = data.data ? data.data.des : queryunknown
                //
                $('#moduleDcimCloudRescueForceDiv').hide();
                $('#moduleDcimCloudRescueForceDiv').removeClass('force_show');
                if (powerStatus.status === 'process') {
                    $('#powerStatusIcon').addClass('bx bx-loader')
                    RescueForceDiv()
                } else if (powerStatus.status === 'on') {
                    $('#powerStatusIcon').addClass('instance-start')
                    RescueForceDiv()
                } else if (powerStatus.status === 'off') {
                    $('#powerStatusIcon').addClass('instance-closed')
                } else if (powerStatus.status === 'waiting') {
                    $('#powerStatusIcon').addClass('instance-waitOn')
                } else if (powerStatus.status === 'suspend') {
                    $('#powerStatusIcon').addClass('instance-pause')
                } else if (powerStatus.status === 'wait_reboot' || powerStatus.status === 'wait') {
                    $('#powerStatusIcon').addClass('instance-waiting')
                } else if (powerStatus.status === 'cold_migrate') {
                    $('#powerStatusIcon').addClass('iconfont icon-shujuqianyi')
                } else if (powerStatus.status === 'hot_migrate') {
                    $('#powerStatusIcon').addClass('iconfont icon-shujuqianyi')
                } else {
                    $('#powerStatusIcon').addClass('instance-unknown')
                }

                if (data.data.status !== 'process') { // 状态改变, 清除定时器
                    if (timeInterval) {
                        location.reload();
                    }
                    clearInterval(timeInterval)
                }
            }

        }
    });
}

//隐藏系统救援按钮
function hideRescueForce(type) {
    if (type) {
        $('a[data-func="rescue_system"]').css('display', 'block');
        $('a[data-func="exitRescue"]').css('display', 'none');
    } else {
        $('a[data-func="rescue_system"]').css('display', 'none');
        $('a[data-func="exitRescue"]').css('display', 'block');
    }
}