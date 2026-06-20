{include file="includes/cancelrequire"}
{include file="includes/pop"}
<script src="themes/clientarea/default/assets/libs/echarts/echarts.min.js?v={$Ver}"></script>
<style>
    .server_header_box {
        height: auto;
        background-image: linear-gradient(87deg, #4d83ff 0%, #3656ff 100%);
        border-radius: 15px;
        padding: 20px 25px;
        color: #ffffff;
    }

    .left_wrap_btn {
        display: inline-block;
        width: 80px;
        height: 20px;
        background-color: #5f88fe;
        box-shadow: 0px 6px 14px 2px rgba(6, 31, 179, 0.26);
        border-radius: 4px;
        color: #ffffff;
        text-align: center;
        border: none;
    }

    .custom-button {
        background-color: #6f87fc;
        box-shadow: 0px 6px 14px 2px rgba(6, 31, 179, 0.26);
        border-radius: 4px;
        font-size: 12px;
        color: #fff;
        border: none;
    }

    .box_left_wrap {
        border-left: 1px solid rgba(255, 255, 255, 0.25);
        min-height: 74px;
    }

    @media screen and (max-width: 1367px) {
        .form-control {
            width: 46%;
        }

        .server_header_box {
            height: auto;
        }

        .power_box {
            max-width: 300px;
        }

        .left_wrap_btn {
            width: 60px !important;
        }

        .bottom-box {
            margin-top: 3rem !important;
        }

        .osbox {
            max-width: 150px;
        }
    }

    @media screen and (max-width: 976px) {
        .server_header_box {
            height: auto;
            padding: 20px;
            margin-top: 10px;
        }

        .domain,
        .box_left_wrap {
            margin-bottom: 20px;
            border-left: none;
        }

        .power_box {
            margin-bottom: 20px;
        }
    }

    .tuxian {
        cursor: pointer;
    }

    .tuxian:hover {
        color: rgba(224, 224, 224, 0.877);
    }

    #copyIPContent:hover {
        color: #FCA426
    }

    #copyOneIp:hover {
        color: #FCA426
    }

    .dc {
        color: #5f88fe
    }

    .rsb {
        height: 20px;
        padding: 0px 10px;
    }

    .mg-0 {
        margin: 0;
    }

    .plr-0 {
        padding-left: 0px;
        padding-right: 0px;
        margin-bottom: 0;
    }

    .text-nowrap {
        text-overflow: ellipsis;
        white-space: nowrap;
        overflow: hidden;
    }

    .text-right {
        text-align: right;
    }

    .pre-money-box {
        background: url("/themes/clientarea/default/assets/images/money.png") no-repeat;
        background-position-x: right;
        background-position-y: bottom;
    }

    .w-75 {
        width: 75% !important;
    }

    .ll-flex {
        display: flex;
        align-items: center;
        justify-content: space-between;
    }

    .xf-bg {
        display: none;
        position: absolute;
        background: #fff;
        padding: 10px 15px;
        border-radius: 4px;
        top: -40px;
        left: 0px;
        box-shadow: 0px 3px 5px 0px rgba(0, 28, 144, 0.21);
        font-size: 12px;
    }

    .xf-bg-text {
        color: #333;
        word-break: break-all;
    }

    .restall-btn {
        border-radius: 25px;
        margin-left: 20px;
    }

    .fr {
        float: right;
    }

    .flex-wrap {
        display: flex !important;
        flex-flow: wrap;
    }

    .configuration-btn-down {
        width: 100%;

        text-align: center;
        line-height: 36px;
        color: #5F88FE;
    }

    .configuration-btn-down::after {
        content: '';
        display: inline-block;
        width: 8px;
        height: 8px;
        margin-left: 8px;
        background-color: transparent;
        transform: rotate(225deg);
        border: 1px solid #5F88FE;
        border-bottom: none;
        border-right: none;
        transform-origin: 2px;
        transition: all .2s;
    }

    .configuration-btn-down.isClick::after {
        transform: rotate(45deg);
    }
</style>
<div class="cloudServer">
    <div class="ewy-flex-container">
        <div class="ewy-column">
            <div class="ewy-flex-100">
                {include file="servicedetail/tabpanes"}
            </div>
        </div>
    </div>
</div>

<!-- 电源状态 -->
<script>
    var showPowerStatus = '{$Detail.module_power_status}';
    var powerStatus = {
        status: '',
        des: ''
    }

    $(function () {
        if (showPowerStatus == '1') {
            getPowerStatuscloud('{$Think.get.id}','{$Lang.unknown}')
        }

        $('#powerBox').on('click', function () {
            getPowerStatuscloud('{$Think.get.id}','{$Lang.unknown}')
        });
    })

    var timeOut = null
    var timeInterval = null
</script>
<script>
    var showPWd = true
    $(function () {
        $(".nav-tabs-custom").find('.nav-item').find("a").removeClass('active')
        $(".nav-tabs-custom").find('.nav-item').eq(0).find("a").addClass('active')
        // 暂停状态悬浮原因
        $('.container-fluid').on('mouseover', '.status-suspended', function () {
            $('.xf-bg').show();
        })
        $('.container-fluid').on('mouseout', '.status-suspended', function () {
            $('.xf-bg').hide();
        })
        let ips = {:json_encode($Detail.host_data.assignedips)};
        if (ips.length < 2) {
            // 复制IP
            var clipboard1 = new ClipboardJS('#copyIPContent', {
                text: function (trigger) {
                    return $('#copyIPContent').text()
                }
            });
            clipboard1.on('success', function (e) {
                toastr.success('{$Lang.copy_succeeded}');
            })
        }
        // 一个ip时，不弹框，复制ip
        var clipboard = new ClipboardJS('.copyOneIp', {
            text: function (trigger) {
                return $('#copyOneIp').text()
            }
        });
        clipboard.on('success', function (e) {
            toastr.success('{$Lang.copy_succeeded}');
        })

        // 查看密码
        // $('#copyPwdContent').hide()
        $('#hidePwdBox').hide()

        // 复制密码
        var clipboard2 = new ClipboardJS('.btnCopyPwd', {
            text: function (trigger) {
                return $('#copyPwdContent').text()
            }
        });
        clipboard2.on('success', function (e) {
            toastr.success('{$Lang.copy_succeeded}');
        })
    })

    function togglePwd() {
        showPWd = !showPWd

        if (showPWd) {
            $('#copyPwdContent').show()
            $('#hidePwdBox').hide()
        }
        if (!showPWd) {
            $('#copyPwdContent').hide()
            $('#hidePwdBox').show()
        }
    }

    //点击更多信息
    function isShowConfiguration(first = true) {
        let time = 0
        if (first) {
            time = 500
        }
        for (let i = 0; i < 99; i++) {
            if (i > 3) {
                $('.configuration').eq(i).toggle(time)
            }
        }
        $('.configuration-btn-down').toggleClass('isClick')
        $('.configuration-btn-down').html('查看更多信息')
        $('.configuration-btn-down.isClick').html('收起更多信息')
        if ($('.configuration_list').length < 4) {
            $('.configuration-btn-down').hide()
        }
    }

    isShowConfiguration(false)
    // 远程地址 建站解析
    // 复制授权码
    var clipboardnat_aclBox = new ClipboardJS('#btnCopyaclBox', {
        text: function (trigger) {
            return $('#nat_aclBox').text()
        }
    });
    clipboardnat_aclBox.on('success', function (e) {
        toastr.success('{$Lang.copy_succeeded}');
    })

    // 复制授权码
    var clipboardnat_webBox = new ClipboardJS('#btnCopywebBox', {
        text: function (trigger) {
            return $('#nat_webBox').text()
        }
    });
    clipboardnat_webBox.on('success', function (e) {
        toastr.success('{$Lang.copy_succeeded}');
    })
</script>


<script>
    // 用量tabs

    let usedChart = null

    let usedStartTime

    let usedEndTime


    $(document).ready(function () {
        chartOption()

        if ($('#startingTime,#endTime').length > 0) getData()

        window.addEventListener('resize', function () {

            usedChart.resize()

        })


        $('#usedLi').on('click', function () {

            setTimeout(() => {

                usedChart.resize()

            }, 0);

        });


        $('#startingTime,#endTime').change(function () {

            usedStartTime = $('#startingTime').val()

            usedEndTime = $('#endTime').val()

            getData()

        });


        // 图表配置

        function chartOption() {
            if ($('#usedChartBox').length == 0) {
                return;
            }

            usedChart = echarts.init(document.getElementById('usedChartBox'))

            usedChart.setOption({

                backgroundColor: '#fff',

                title: {

                    subtext: '',

                    left: 'center',

                    textAlign: 'left',

                    subtextStyle: {

                        lineHeight: 400

                    }

                },

                tooltip: {

                    backgroundColor: '#fff',

                    padding: [10, 20, 10, 8],

                    textStyle: {

                        color: '#000',

                        fontSize: 12

                    },

                    trigger: 'axis',

                    axisPointer: {

                        type: 'line',

                        lineStyle: {

                            color: '#7dcb8f'

                        }

                    },

                    formatter: function (params, ticket, callback) {

                        //

                        const res = `

                    <div>

                      <div>{$Lang.traffic_usage}：${params[0].value}GB </div>

                      <div>${params[0].axisValue}</div>

                    </div>

                    `

                        return res

                    },

                    extraCssText: 'box-shadow: 0px 4px 13px 1px rgba(1, 24, 167, 0.1);'

                },

                grid: {

                    left: '80',

                    top: 20,

                    x: 70,

                    x2: 50,

                    y2: 80

                },

                xAxis: {

                    offset: 15,

                    type: 'category',

                    data: [],

                    boundaryGap: false,

                    axisTick: {

                        show: false

                    },

                    // 改变x轴颜色

                    axisLine: {

                        lineStyle: {

                            type: 'dashed',

                            color: '#ddd',

                            width: 1

                        }

                    },

                    axisLabel: {

                        show: true,

                        textStyle: {

                            color: '#999'

                        }

                    }

                },

                yAxis: {

                    type: 'value',

                    // 轴网格

                    splitLine: {

                        show: true,

                        lineStyle: {

                            color: '#ddd',

                            type: 'dashed'

                        }

                    },

                    axisTick: {

                        show: false // 轴刻度不显示

                    },

                    axisLine: {

                        show: false

                    },

                    axisLabel: {

                        show: true,

                        textStyle: {

                            color: '#999'

                        },

                        formatter: '{value}GB'

                    }

                },

                series: [{

                    name: '用量',

                    type: 'line',

                    smooth: true,

                    showSymbol: true,

                    symbol: 'circle',

                    symbolSize: 3,

                    // data: ['1200', '1400', '1008', '1411', '1026', '1288', '1300', '800', '1100', '1000', '1118', '123456'],

                    data: [],

                    areaStyle: {

                        normal: {

                            color: '#d4d1da',

                            opacity: 0.2

                        }

                    },

                    itemStyle: {

                        normal: {

                            color: '#0061ff' // 主要线条的颜色

                        }

                    },

                    lineStyle: {

                        normal: {

                            width: 4,

                            shadowColor: 'rgba(0,0,0,0.4)',

                            shadowBlur: 10,

                            shadowOffsetY: 10

                        }

                    }

                }]

            })

        }


        // 获取数据

        async function getData() {

            usedChart.showLoading({

                text: '数据正在加载...',

                color: '#999',

                textStyle: {

                    fontSize: 30,

                    color: '#444'

                },

                effectOption: {

                    backgroundColor: 'rgba(0, 0, 0, 0)'

                }

            })


            const obj = {

                id: '{$Think.get.id}',

                start: usedStartTime,

                end: usedEndTime

            }

            $.ajax({

                type: "get",

                url: '/host/trafficusage',

                data: obj,

                success: function (data) {


                    usedChart.hideLoading()

                    if (data.status !== 200) return false

                    const xData = []

                    const seriesData = [];

                    (data.data || []).forEach(item => {

                        xData.push(item.time)

                        seriesData.push(item.value)

                    })

                    usedChart.setOption({

                        title: {

                            subtext: xData.length ? '' : '暂无数据'

                        },

                        xAxis: {

                            data: xData

                        },

                        series: [{

                            data: seriesData

                        }]

                    })

                    // 如果初始查询没有时间, 则设置默认时间为返回数据的第一个和最后一个时间

                    if (!usedStartTime || !usedEndTime) {

                        if (data.data.length) {

                            usedStartTime = new Date().getFullYear() + '-' + data.data[0].time

                            usedEndTime = new Date().getFullYear() + '-' + data.data[data.data.length - 1].time

                            $('#startingTime').val(new Date().getFullYear() + '-' + data.data[0].time);

                            $('#endTime').val(new Date().getFullYear() + '-' + data.data[data.data.length - 1].time);

                        }

                    }

                }

            });

        }


        // 分辨率改变, 重绘图表

        function resize() {

            usedChart.resize()

        }


        // 时间选择改变

        function dateChange() {

            const startTimeStamp = new Date(usedStartTime).getTime()

            const endTimeStamp = new Date(usedEndTime).getTime()

            if (usedStartTime && usedEndTime && startTimeStamp < endTimeStamp) {

                getData()

            }

        }
    })
</script>


<script>
    // 获取基础数据

    const obj = {

        host_id: '{$Think.get.id}'

    }

    $.ajax({

        type: "get",

        url: '/host/dedicatedserver',

        data: obj,

        success: function (data) {

            const totalFlow = data.data.host_data.bwlimit // 总流量

            const usedFlow = data.data.host_data.bwusage.toFixed(1) // 已用流量

            const remainingFlow = (totalFlow - usedFlow).toFixed(1)

            let percentUsed = 100 - parseInt((usedFlow / totalFlow) * 100) || 0

            $('#totalProgress')
                .css('width', percentUsed + '%')
                .attr('aria-valuenow', percentUsed)
                .text(`${percentUsed}%`);

            $('#usedFlowSpan').text(`${usedFlow > 1024 ? ((usedFlow / 1024).toFixed(2) + 'TB') : (usedFlow + 'GB')}`);
            $('#remainingFlow').text(
                `${remainingFlow > 1024 ? ((remainingFlow / 1024).toFixed(2) + 'TB') : (remainingFlow + 'GB')}`);

            // 产品状态
            $('#statusBox').append(`<span class="sprite2 ${data.data.host_data.domainstatus}"></span>`)

        }

    });
</script>


<script>
    const logObj = {

        id: '{$Think.get.id}',

        action: 'log_page'

    }

    $.ajax({

        type: "get",

        url: '/servicedetail',

        data: logObj,

        success: function (data) {

            $(data).appendTo('#settings1');

        }

    });

    // 财务的append

    const financeObj = {

        id: '{$Think.get.id}',

        action: 'billing_page'

    }

    $.ajax({

        type: "get",

        url: '/servicedetail',

        data: financeObj,

        success: function (data) {

            $(data).appendTo('#finance');

        }

    });
</script>


<script>
    var clipboard = null
    var clipboardpoppwd = null
    var ips = {:json_encode($Detail.host_data.assignedips)};

    $(document).on('click', '#copyIPContent', function () {
        // if (ips.length<=1) {
        //         return
        //     }
        $('#popModal').modal('show')
        $('#popTitle').text('IP地址')
        var iplist = ''
        if (clipboard) {
            clipboard.destroy()
        }
        for (let item in ips) {
            iplist += `
        <div>
          <span class="copyIPContent${item}">${ips[item]}</span>
          <i class="bx bx-copy pointer text-primary ml-1 btn-copy btnCopyIP${item}" data-clipboard-action="copy" data-clipboard-target=".copyIPContent${item}"></i>
        </div>
      `

            // 复制IP
            clipboard = new ClipboardJS('.btnCopyIP' + item, {
                text: function (trigger) {
                    return $('.copyIPContent' + item).text()
                },
                container: document.getElementById('popModal')
            });
            clipboard.on('success', function (e) {
                toastr.success('{$Lang.copy_succeeded}');
            })
        }

        $('#popContent').html(iplist)
    });


    // 复制用户密码
    $(document).on('click', '#logininfo', function () {
        $('#popModal').modal('show')
        $('#popTitle').text('登录信息')

        $('#popContent').html(`
      <div>{$Lang.user_name}：{$Detail.host_data.username}</div>
      <div>
        {$Lang.password}：<span id="poppwd">{$Detail.host_data.password}</span>
        <i class="bx bx-copy pointer text-primary ml-1 btn-copy" id="poppwdcopy" data-clipboard-action="copy" data-clipboard-target="#poppwd"></i>
      </div>
      <div>{$Lang.port}：{if $Detail.host_data.port == '0'}{$Lang.defaults}{else/}{$Detail.host_data.port}{/if}</div>
      <div>
        {if in_array('crack_pass', array_column($Detail.module_button.control, 'func')) && $Detail.host_data.domainstatus=="Active"}
        <button type="button" class="service_module_button ml-2 mt-2 left_wrap_btn fs-12" data-func="crack_pass"
          data-type="default"
          onclick="service_module_button($(this), '{$Think.get.id}', '{$Detail.host_data.type}')">{$Lang.reset_password}</button>
        {/if}
      </div>
    `)
    });


    $('#popModal').on('shown.bs.modal', function () {
        if (clipboardpoppwd) {
            clipboardpoppwd.destroy()
        }
        clipboardpoppwd = new ClipboardJS('#poppwdcopy', {
            text: function (trigger) {
                return $('#poppwd').text()
            },
            container: document.getElementById('popModal')
        });
        clipboardpoppwd.on('success', function (e) {
            toastr.success('{$Lang.copy_succeeded}');
        })
    })
</script>


