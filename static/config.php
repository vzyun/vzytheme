<?php

$Ucookie = cookie('YOFDCRU');

$JSexcludePage = ['login', 'register', 'pwreset', 'bind'];
$excludePage = ['login', 'register', 'pwreset', 'bind', 'loginaccesstoken', 'logout', 'product', 'configureproduct', 'viewcart', 'clientarea'];
$is_home = in_array($TplName, $excludePage);
$is_js = in_array($TplName, $JSexcludePage);

$Templatespath = '/themes/clientarea/userCenter';

$productStatusKG = 0;

$productset = [
    'btnstatus' => $productStatusKG ? '' : '-outline',
];

//是否为手机端
$client = request()->isMobile();
//版本号
//$version = $Ver = time();

$version = $Ver;
//主题切换
$systemuser['navTheme'] = 'lightTheme';
//$systemuser['navTheme'] = 'darkTheme';

$systemuser['logo'] = $Setting['web_logo'];

$systemuser['whitelogo'] = $Setting['web_logo_home'];

if ($TplName != 'login' && $TplName != 'register' && $TplName != 'pwreset' && $TplName != 'bind' && $TplName != 'loginaccesstoken') {
    $systemuser['logo'] = $systemuser['navTheme'] == 'lightTheme' ? $systemuser['logo'] : $systemuser['whitelogo'];
}

if ($client) {
    $systemuser['navTheme'] = 'lightTheme';
}

$loginbg = '/themes/clientarea/userCenter/static/images/bg.jpg';

$loginbgmin = $CustomDepot['loginbgmin'] ?? $Templatespath . '/static/images/img-1.png';

//登录页面LOGO大小
$systemuser['loginlogosize'] = $CustomDepot['loginlogosize'] ?? '34px';

//用户中心LOGO大小
$systemuser['userlogosize'] = $CustomDepot['userlogosize'] ?? '30px';

$year = date('Y');

$realNameReminder = $CustomDepot['realNameReminder'] ?? 1;

class ClassService
{
    protected $service = [];

    public function processNav($Nav, $groupid)
    {
        foreach ($Nav as $value) {
            $this->extractservice($value, $groupid);
        }
        return $this->service;
    }

    protected function extractservice($list, $groupid)
    {

        if ($list['templatePage'] == 'service') {
            if ($groupid == $list['id']) {
                $list['active'] = 'active';
                $this->service['active'] = $list;

            } else {
                $list['active'] = '';
                $this->service[] = $list;
            }
        }

        if (isset($list['child'])) {
            foreach ($list['child'] as $value) {
                $this->extractservice($value, $groupid);
            }
        }
    }

}

$obj = new ClassService();
$service_nav = $obj->processNav($Nav, $Get['groupid']);

//如果存在$Cart 或者$CartShopData  则为购物车页面

function client_ip()
{
    $ipaddress = '';
    if (isset($_SERVER['HTTP_CLIENT_IP']))
        $ipaddress = $_SERVER['HTTP_CLIENT_IP'];
    else if (isset($_SERVER['HTTP_X_FORWARDED_FOR']))
        $ipaddress = explode(',', $_SERVER['HTTP_X_FORWARDED_FOR'])[0]; // 取第一个IP
    else if (isset($_SERVER['HTTP_X_FORWARDED']))
        $ipaddress = $_SERVER['HTTP_X_FORWARDED'];
    else if (isset($_SERVER['HTTP_FORWARDED_FOR']))
        $ipaddress = $_SERVER['HTTP_FORWARDED_FOR'];
    else if (isset($_SERVER['HTTP_FORWARDED']))
        $ipaddress = $_SERVER['HTTP_FORWARDED'];
    else if (isset($_SERVER['REMOTE_ADDR']))
        $ipaddress = $_SERVER['REMOTE_ADDR'];
    else
        $ipaddress = 'UNKNOWN';
    return $ipaddress;
}


function remove_yuan($str)
{
    //判断是否存在元
    if (strpos($str, '元') === false) return $str;
    return str_replace('元', '', $str);
}

//从昵称中截取第一个字符，如果是英文则返回大写，如果是中文则返回拼音首字母大写
function getFirstCharter($str)
{
    $str = trim($str);
    if (empty($str)) {
        return '';
    }

    $fchar = ord($str{0});
    //如果为数字
    if ($fchar >= ord('0') && $fchar <= ord('9')) return $str{0};
    if ($fchar >= ord('A') && $fchar <= ord('z')) return strtoupper($str{0});
    $s1 = iconv('UTF-8', 'gb2312', $str);
    $s2 = iconv('gb2312', 'UTF-8', $s1);
    $s = $s2 == $str ? $s1 : $str;
    $asc = ord($s{0}) * 256 + ord($s{1}) - 65536;

    if ($asc >= -20319 && $asc <= -20284) return 'A';
    if ($asc >= -20283 && $asc <= -19776) return 'B';
    if ($asc >= -19775 && $asc <= -19219) return 'C';
    if ($asc >= -19218 && $asc <= -18711) return 'D';
    if ($asc >= -18710 && $asc <= -18527) return 'E';
    if ($asc >= -18526 && $asc <= -18240) return 'F';
    if ($asc >= -18239 && $asc <= -17923) return 'G';
    if ($asc >= -17922 && $asc <= -17418) return 'H';
    if ($asc >= -17417 && $asc <= -16475) return 'J';
    if ($asc >= -16474 && $asc <= -16213) return 'K';
    if ($asc >= -16212 && $asc <= -15641) return 'L';
    if ($asc >= -15640 && $asc <= -15166) return 'M';
    if ($asc >= -15165 && $asc <= -14923) return 'N';
    if ($asc >= -14922 && $asc <= -14915) return 'O';
    if ($asc >= -14914 && $asc <= -14631) return 'P';
    if ($asc >= -14630 && $asc <= -14150) return 'Q';
    if ($asc >= -14149 && $asc <= -14091) return 'R';
    if ($asc >= -14090 && $asc <= -13319) return 'S';
    if ($asc >= -13318 && $asc <= -12839) return 'T';
    if ($asc >= -12838 && $asc <= -12557) return 'W';
    if ($asc >= -12556 && $asc <= -11848) return 'X';
    if ($asc >= -11847 && $asc <= -11056) return 'Y';
    if ($asc >= -11055 && $asc <= -10247) return 'Z';
    return null;
}

function calculateUserScore($Userinfo)
{
    $score = 0;

    if ($Userinfo['user']['second_verify']) {
        $score += 20;
    }

    if ($Userinfo['user']['certifi']['status'] == 1) {
        $score += 20;
    }

    if ($Userinfo['user']['email']) {
        $score += 20;
    }

    if ($Userinfo['user']['phonenumber']) {
        $score += 20;
    }

    if ($Userinfo['user']['is_password']) {
        $score += 20;
    }

    $data['score'] = $score;

    if ($score <= 40) {
        $data['color'] = 'yellow';
        $data['level'] = '极低';
    } else if ($score <= 79) {
        $data['color'] = 'orange';
        $data['level'] = '中等';
    } else {
        $data['color'] = 'green';
        $data['level'] = '安全';
    }
    return $data;
}


//删除^前面的字符
function remove_str($str)
{
    return substr($str, strpos($str, '^') + 1);
}

//到期时间,传入到期时间戳返回多少天后
function expire_time($expire_time)
{
    $expire_time = $expire_time - time();
    if ($expire_time < 0) {
        return ['class' => 'danger', 'text' => '已到期'];
    }

    $day = floor($expire_time / 86400);
    if ($day > 0) {
        $calss = $day < 7 ? 'warning' : 'success';
        return ['class' => $calss, 'text' => $day . '天后到期'];
    }

    $hour = floor(($expire_time % 86400) / 3600);
    if ($hour > 0) {
        return ['class' => 'danger', 'text' => $hour . '小时后到期'];
    }

    $minute = floor(($expire_time % 3600) / 60);
    return ['class' => 'danger', 'text' => $minute . '分钟后到期'];
}

//获取证件号码
function identificationNumber($UserinfoID, $type)
{
    if (!$UserinfoID) {
        return '查询失败';
    }
    if ($type == 'certifi_person') {
        $data = db('certifi_person')
            ->where('auth_user_id', $UserinfoID)
            ->value('auth_card_number');
    } else {
        $data = db('certifi_company')
            ->where('auth_user_id', $UserinfoID)
            ->value('auth_card_number');
    }
    if (!$data) {
        return '查询失败';
    }
    //只显示前面2位和后面2位
    return substr($data, 0, 2) . '****************' . substr($data, -2);
}

//姓名截取
function nameExtraction($name)
{
    $len = mb_strlen($name, 'utf-8');
    if ($len == 1) {
        return $name;
    }
    return mb_substr($name, 0, 1, 'utf-8') . str_repeat('*', $len - 1);
}


function issubmitticketActivate($Submit)
{
    $department = [];
    $ticket_department = db('ticket_department')->column('*', 'id');
    $hotcount = count($Submit['ticketpage']['host_list']);
    foreach ($Submit['department'] as $value) {
        if (isset($ticket_department[$value['id']])) {
            $value['is_product_msg'] = 0;
            $value['is_product'] = 0;
            if ($ticket_department[$value['id']]['is_product_order']) {
                $value['is_product'] = true;
                if ($hotcount <= 1) {
                    $value['is_product_msg'] = 1;
                }
            }
            $department[] = $value;
        }
    }
    return $department;
}

//根据工单级别高中低返回对应的颜色calss
function ticketLevel($level)
{
    switch ($level) {
        case '低':
            return 'danger';
        case '中':
            return 'warning';
        case '高':
            return 'success';
    }
}

//根据工单状态返回对应的颜色calss
function ticketStatus($status)
{
    switch ($status) {
        case '1':
            return 'warning';
        case '2':
            return 'success';
        case '3':
            return 'success';
        case '4':
            return 'danger';
    }
}

//传入类型，获取对应值
function config_options($data, $type, $value)
{

    foreach ($data as $val) {
        if ($val['option_type'] == $type) {
            return $val[$value];
        }
    }
    return '';
}

//根据类型返回状态
function pagehead($type)
{
    $id = ['cloud', 'dcimcloud'];
    //如果是云主机
    if (in_array($type, $id)) {
        return true;
    }
    return false;
}

function ZjmfconfigurationType($data)
{
    $instanceInformation = ['area', 'node', 'node_group', ''];
    $networkCardInformation = ['network_type', 'ip_num', 'ipv6_num', 'ip_group'];
    $configCardInformation = ['os', 'cpu', 'memory', 'system_disk_size', 'data_disk_size', 'bw', 'in_bw', 'flow_limit', 'snap_num', 'backup_num', 'nat_acl_limit', 'nat_web_limit'];

    $list = [
        'example' => [],
        'network' => [],
        'config' => [],
        'other' => [],

    ];
    foreach ($data as $value) {
        if (in_array($value['name_k'], $instanceInformation)) {
            $list['example'] = $value['value'];
            continue;
        }
        if (in_array($value['name_k'], $networkCardInformation)) {
            $list['network'] = $value['value'];
            continue;
        }
        if (in_array($value['name_k'], $configCardInformation)) {
            $list['config'] = $value['value'];
            continue;
        }

        $list['other'] = $value['value'];
    }
    return $list;
}


function systemIcon($system)
{

    $system = strtolower($system);
    $icon = [
        'windows' => '1',
        'centos' => '2',
        'ubuntu' => '3',
        'debian' => '4',
        'esxi' => '5',
        'xenserver' => '6',
        'freebsd' => '7',
        'fedora' => '8',
    ];
    return isset($icon[$system]) ? $icon[$system] : 'other';
}

function isactive($status)
{
    return $status == 'Active';
}

function issuspendactive($status)
{
    //如果等于暂停或者激活
    return $status == 'Suspended' || $status == 'Active';
}

function systemPort($system, $defaults)
{
    $system = strtolower($system);
    $port = [
        'windows' => '3389',
        'centos' => '22',
        'ubuntu' => '22',
        'debian' => '22',
        'esxi' => '443',
        'xenserver' => '443',
        'freebsd' => '22',
        'fedora' => '22',
    ];
    return isset($port[$system]) ? $port[$system] : $defaults;
}

// 从QQ邮箱提取QQ号
function isQQEmail($user)
{
    if (empty($user['email'])) {
        return false;
    }
    
    $email = $user['email'];
    
    // 检查是否为QQ邮箱
    if (preg_match('/^(\d+)@qq\.com$/i', $email, $matches)) {
        return $matches[1]; // 返回QQ号
    }
    
    return false;
}