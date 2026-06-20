<style>
    div {
        display: flex;
        gap: 10px;
        margin-bottom: 10px;
    }
</style>
<body class="inherit">
<h2>标准按钮样式</h2>
<div>
    <button class="btn btn-primary">主要按钮</button>
    <button class="btn btn-secondary">次要按钮</button>
    <button class="btn btn-success">成功按钮</button>
    <button class="btn btn-danger">危险按钮</button>
    <button class="btn btn-warning">警告按钮</button>
    <button class="btn btn-info">信息按钮</button>
    <button class="btn btn-light">亮色按钮</button>
    <button class="btn btn-dark">暗色按钮</button>
</div>

<h2>渐变按钮样式</h2>
<div>
    <button class="btn btn-primary-gradient">主要渐变按钮</button>
    <button class="btn btn-success-gradient">成功渐变按钮</button>
    <button class="btn btn-warning-gradient">警告渐变按钮</button>
    <button class="btn btn-danger-gradient">危险渐变按钮</button>
    <button class="btn btn-info-gradient">信息渐变按钮</button>
    <button class="btn btn-default-gradient">默认渐变按钮</button>
</div>

<h2>轮廓按钮样式</h2>
<div>
    <button class="btn btn-outline-primary">主要轮廓按钮</button>
    <button class="btn btn-outline-secondary">次要轮廓按钮</button>
    <button class="btn btn-outline-success">成功轮廓按钮</button>
    <button class="btn btn-outline-danger">危险轮廓按钮</button>
    <button class="btn btn-outline-warning">警告轮廓按钮</button>
    <button class="btn btn-outline-info">信息轮廓按钮</button>
    <button class="btn btn-outline-light">亮色轮廓按钮</button>
    <button class="btn btn-outline-dark">暗色轮廓按钮</button>
</div>

<h2>文字按钮样式</h2>
<div>
    <button class="btn btn-text-primary">主要文字按钮</button>
    <button class="btn btn-text-secondary">次要文字按钮</button>
    <button class="btn btn-text-success">成功文字按钮</button>
    <button class="btn btn-text-danger">危险文字按钮</button>
    <button class="btn btn-text-warning">警告文字按钮</button>
    <button class="btn btn-text-info">信息文字按钮</button>
    <button class="btn btn-text-light">亮色文字按钮</button>
    <button class="btn btn-text-dark">暗色文字按钮</button>
</div>

<h2>文本颜色样式</h2>
<div>
    <p class="text-primary">主要文本颜色</p>
    <p class="text-secondary">次要文本颜色</p>
    <p class="text-success">成功文本颜色</p>
    <p class="text-danger">危险文本颜色</p>
    <p class="text-warning">警告文本颜色</p>
    <p class="text-info">信息文本颜色</p>
    <p class="text-light">亮色文本颜色</p>
    <p class="text-dark">暗色文本颜色</p>
</div>

<h2>背景颜色样式</h2>
<div>
    <div class="bg-dark text-light">深色背景与亮色文本</div>
</div>

<div class="layui-elem-quote alert-icon icon-info fz12">
    默认主题的引用块。
</div>

<div class="layui-elem-quote red-theme">
    红色主题的引用块。
</div>

<div class="layui-elem-quote green-theme">
    绿色主题的引用块。
</div>

<div class="layui-elem-quote yellow-theme">
    黄色主题的引用块。
</div>

<div class="layui-elem-quote blue-white-theme">
    蓝白色主题的引用块。
</div>

<div class="layui-elem-quote purple-theme">
    紫色主题的引用块。
</div>

<div class="layui-elem-quote orange-theme">
    橙色主题的引用块。
</div>

<div class="layui-elem-quote info-theme">
    信息主题的引用块。
</div>

<div class="layui-elem-quote grey-theme">
    灰黑主题的引用块。
</div>

<div class="layui-elem-quote blue-theme">
    蓝色主题的引用块。
</div>
</body>


<script>
    document.addEventListener('DOMContentLoaded', function () {
        const elements = document.querySelectorAll('.btn, p, .layui-elem-quote');
        elements.forEach(element => {
            element.addEventListener('click', function () {
                const tempInput = document.createElement('input');
                tempInput.value = this.className;
                document.body.appendChild(tempInput);
                tempInput.select();
                document.execCommand('copy')
                document.body.removeChild(tempInput);
                toastr.options = {
                    "timeOut": "500000",
                }
                toastr.error('已复制: ' + tempInput.value);
            });
        });
    });
</script>
