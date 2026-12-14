<#
.SYNOPSIS
  实机联机测试: 两台电脑(例如 Tailscale 虚拟局域网)各跑一个游戏, 真人操作对战
.DESCRIPTION
  两台电脑跑同一条命令. 脚本按本机的 IPv4 地址判断自己是 L 还是 R,
  绑定 0.0.0.0:<Port>, 连接 <对方IP>:<Port>.
  先启动的一方会停在黑屏等握手, 另一方启动后两边自动开始.
.EXAMPLE
  .\tools\_rbtest\run_online.ps1 -IpL 100.64.35.24 -IpR 100.107.251.49
  .\tools\_rbtest\run_online.ps1 -IpL 100.64.35.24 -IpR 100.107.251.49 -Side R      # 自动判断失败时手动指定本机是哪一侧
  .\tools\_rbtest\run_online.ps1 -IpL 100.64.35.24 -IpR 100.107.251.49 -Latency 60  # 额外加 60ms 人为延迟
  LOVE 默认用当前目录的 lovec.exe(没有就找 love.exe / PATH), 也可以 -Love <路径> 指定
.NOTES
  两边必须是同一个版本(protocol.lua 的 BUILD 不同会打印 BUILD MISMATCH), 角色 / 关卡参数也要两边一致.
  两边都要放行 UDP <Port> 入站(Windows 防火墙), 否则握手收不到包.
  日志: tools\_rbtest\online_<L|R>.log(desync 报告在 LOVE 存档目录 desync_<帧>_<L|R>_s<session>.txt)
  运行期间会临时改写本窗口的 NETWORK_* / DEV_MODE 环境变量, 结束(或 Ctrl+C)后恢复原样.
#>
param(
    [Parameter(Mandatory = $true)][string]$IpL,
    [Parameter(Mandatory = $true)][string]$IpR,
    [ValidateSet('','L','R')][string]$Side = '',
    [int]$Port = 28961,
    [int]$LP = 4,
    [int]$RP = 4,
    [string]$Stage = 'alpha',
    [int]$Latency = 0,
    [switch]$NoLog,
    [string]$Love = ''
)
$ErrorActionPreference = 'Stop'
$Game = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
# ---- LOVE: 没用 -Love 指定时, 依次找 当前目录的 lovec.exe -> 当前目录的 love.exe -> PATH 里的 lovec.exe ----
if ($Love -eq '') {
    $here = (Get-Location).Path
    foreach ($name in @('lovec.exe','love.exe')) {
        $candidate = Join-Path $here $name
        if (Test-Path $candidate) { $Love = $candidate; break }
    }
    if ($Love -eq '') {
        $cmd = Get-Command lovec.exe -ErrorAction SilentlyContinue
        if ($null -ne $cmd) { $Love = $cmd.Source }
    }
    if ($Love -eq '') {
        throw "当前目录($here)里没有 lovec.exe / love.exe, PATH 里也没有: 先 cd 到 LOVE 所在的文件夹再运行, 或者用 -Love 指定路径"
    }
}
if (-not (Test-Path $Love)) { throw "找不到 LOVE: $Love" }
Write-Host "[online] LOVE: $Love"
if ($IpL -eq $IpR) { throw "IpL 和 IpR 不能相同" }

# ---- 本机是哪一侧: 看本机 IPv4 地址里有 IpL 还是 IpR ----
if ($Side -eq '') {
    $localIps = @(Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue | ForEach-Object { $_.IPAddress })
    if ($localIps -contains $IpL) { $Side = 'L' }
    elseif ($localIps -contains $IpR) { $Side = 'R' }
    else {
        throw ("本机 IPv4 地址里既没有 {0} 也没有 {1} (本机: {2}); 确认 Tailscale 已连接, 或者用 -Side L / -Side R 手动指定" -f `
            $IpL,$IpR,($localIps -join ', '))
    }
}
if ($Side -eq 'L') { $SelfIp = $IpL; $PeerIp = $IpR } else { $SelfIp = $IpR; $PeerIp = $IpL }
Write-Host ('[online] 本机 {0} = {1}, 对方 = {2}:{3}' -f $Side,$SelfIp,$PeerIp,$Port) -ForegroundColor Cyan
Write-Host ('[online] 角色 LP={0} RP={1}, 关卡 {2}, 人为延迟 {3}ms' -f $LP,$RP,$Stage,$Latency)
if (-not (Test-Connection -ComputerName $PeerIp -Count 1 -Quiet -ErrorAction SilentlyContinue)) {
    Write-Host "[online] ping 不通 $PeerIp (对方没开机 / Tailscale 没连上 / 对方禁 ping), 照常启动" -ForegroundColor Yellow
}

# ---- 环境变量: 启动前清空测试相关的变量再设置, 结束后恢复 ----
function Test-IsTestEnv($name) { return ($name -like 'NETWORK_*' -or $name -eq 'DEV_MODE') }
$SavedEnv = @{}
Get-ChildItem env: | Where-Object { Test-IsTestEnv $_.Name } | ForEach-Object { $SavedEnv[$_.Name] = $_.Value }
function Clear-TestEnv {
    Get-ChildItem env: | Where-Object { Test-IsTestEnv $_.Name } | ForEach-Object { Remove-Item -Path ('env:' + $_.Name) }
}
$Vars = [ordered]@{
    DEV_MODE               = '1'
    NETWORK_ONLINE_TEST    = '1'            # GAME_MODE = 联机训练, 打开联机总开关
    NETWORK_UDP_SIDE       = $Side
    NETWORK_UDP_BIND       = "0.0.0.0:$Port"
    NETWORK_UDP_PEER       = "${PeerIp}:$Port"
    NETWORK_UDP_HASHCHECK  = '1'            # 定期比对两边状态 hash, 不一致打印 DESYNC
    NETWORK_UDP_LOG        = '1'            # 打印回滚 / 断线等联机日志
    NETWORK_UDP_LATENCY_MS = [string]$Latency
    NETWORK_TEST_LP        = [string]$LP
    NETWORK_TEST_RP        = [string]$RP
    NETWORK_TEST_STAGE     = $Stage
}
$Log = Join-Path $PSScriptRoot ('online_' + $Side + '.log')
try {
    Clear-TestEnv
    foreach ($k in $Vars.Keys) { Set-Item -Path ('env:' + $k) -Value $Vars[$k] }
    # Windows PowerShell 5.1: Stop 模式下合并原生程序的 stderr 会直接抛异常(LOVE 退出时会往 stderr 写 AL lib 的提示)
    $ErrorActionPreference = 'Continue'
    if ($NoLog) {
        & $Love $Game
    } else {
        Write-Host "[online] 日志: $Log"
        & $Love $Game 2>&1 | ForEach-Object { "$_" } | Tee-Object -FilePath $Log
    }
    Write-Host ('[online] 结束, 退出码 {0}' -f $LASTEXITCODE)
} finally {
    Clear-TestEnv
    foreach ($name in $SavedEnv.Keys) { Set-Item -Path ('env:' + $name) -Value $SavedEnv[$name] }
}
