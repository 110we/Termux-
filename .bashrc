> ~/.bashrc
cat > ~/.bashrc <<'PART1'
#!/data/data/com.termux/files/usr/bin/bash
facility_boot(){
clear
echo -e "\033[31m◢▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓◣\033[0m"
echo -e "\033[37m        ███  LOCAL TERMINAL CONTROL  ███\033[0m"
echo -e "\033[37m      本地管理员终端 · SYSTEM FACILITY\033[0m"
echo -e "\033[37m      FIRMWARE v2.5  ||  CLEARANCE: ADMIN\033[0m"
echo -e "\033[31m◤▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓◥\033[0m"
echo ""
printf "\033[37m 初始化终端环境 "; sleep 0.22; printf "……………………………………"; echo -e "\033[32m OK \033[0m"
printf "\033[37m 校验ADB无线调试链路 "; sleep 0.22; printf "………………………………"; echo -e "\033[32m OK \033[0m"
printf "\033[37m 核验设备身份标识 "; sleep 0.22; printf "……………………………………"; echo -e "\033[32m 通过 \033[0m"
printf "\033[37m 加载本地配置数据库 "; sleep 0.22; printf "………………………………"; echo -e "\033[32m 已就绪 \033[0m"
printf "\033[37m 同步工具清单索引 "; sleep 0.22; printf "……………………………………"; echo -e "\033[32m 完成 \033[0m"
printf "\033[37m 校验指令字典完整性 "; sleep 0.22; printf "………………………………"; echo -e "\033[32m 完整 \033[0m"
printf "\033[37m 后台进程守护初始化 "; sleep 0.22; printf "………………………………"; echo -e "\033[32m 稳定 \033[0m"
echo ""
echo -e "\033[31m◢▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓◣\033[0m"
echo ""
echo -e "\033[37m          ◇ 身份校验已通过 ◇\033[0m"
echo ""
echo -e "\033[37m        欢 迎 回 来 ，管 理 员\033[0m"
echo -e "\033[37m      WELCOME BACK, ADMINISTRATOR\033[0m"
echo ""
echo -e "\033[31m◤▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓◥\033[0m"
echo ""
echo -e "\033[37m当前系统设施状态：\033[0m"
echo -e "\033[37m · 内存供给：\033[32m██████████████████\033[0m  正常"
echo -e "\033[37m · 存储单元：\033[32m██████████████████\033[0m  全数正常"
echo -e "\033[37m · 后台计数器：\033[32m██████\033[0m  STABLE"
echo -e "\033[37m · 今日任务目标：\033[32m 已完成 \033[0m"
echo ""
echo -e "\033[31m\"直面未知，执行指令。\"\033[0m"
echo -e "\033[37m\"Face unknown, execute order.\"\033[0m"
echo ""
echo -e "\033[36m========== 按下回车进入管理员控制台 ==========\033[0m"
read -r
clear
}
tc(){
echo -e "\033[35m==================== TERMUX 指令字典 TC ====================\033[0m"
echo -e "\033[33m########## 【一、目录跳转｜基础】##########\033[0m"
printf "%-20s %s\n" "pwd" "查看当前所在路径"
printf "%-20s %s\n" "cd 文件夹名" "进入指定文件夹"
printf "%-20s %s\n" "cd .." "返回上一级文件夹"
printf "%-20s %s\n" "cd ~" "回到家目录（主目录）"
printf "%-20s %s\n" "cd -" "返回上一次访问目录"
echo -e "\033[33m########## 【二、文件列表｜基础】##########\033[0m"
printf "%-20s %s\n" "ls" "列出目录内普通文件"
printf "%-20s %s\n" "ls -a" "显示全部，包含隐藏文件"
printf "%-20s %s\n" "ls -l" "查看权限、大小、时间详情"
printf "%-20s %s\n" "ll" "ls -lha 别名，完整详情"
printf "%-20s %s\n" "ls -R" "递归列出全部子目录文件"
echo -e "\033[33m########## 【三、文件操作｜基础】##########\033[0m"
printf "%-20s %s\n" "mkdir xxx" "新建文件夹"
printf "%-20s %s\n" "mkdir -p a/b/c" "一次性创建多级文件夹"
printf "%-20s %s\n" "touch file.txt" "新建空白文件"
printf "%-20s %s\n" "rm 文件名" "删除文件【谨慎】"
printf "%-20s %s\n" "rm -r 目录" "删除文件夹（高危）"
printf "%-20s %s\n" "rm -rf 目录" "强制递归删除，慎用！"
printf "%-20s %s\n" "cp A B" "复制A到B"
printf "%-20s %s\n" "cp -r A B" "复制整个文件夹"
printf "%-20s %s\n" "mv A B" "移动 / 重命名文件/文件夹"
echo -e "\033[33m########## 【四、文本阅读编辑｜基础&进阶】##########\033[0m"
printf "%-20s %s\n" "cat 文件" "直接打印文件全部内容"
printf "%-20s %s\n" "less 文件" "分页阅读大文件，q退出"
printf "%-20s %s\n" "head 文件" "查看文件开头10行"
printf "%-20s %s\n" "tail 文件" "查看文件末尾10行（日志）"
printf "%-20s %s\n" "tail -f 文件" "实时跟踪日志输出"
printf "%-20s %s\n" "nano 文件" "简易文本编辑器"
printf "%-20s %s\n" "> 文件名" "清空文件内容，不删除文件"
echo -e "\033[33m########## 【五、软件包管理｜Termux核心】##########\033[0m"
printf "%-20s %s\n" "pkg update" "更新软件源索引"
printf "%-20s %s\n" "pkg upgrade" "升级全部已安装软件"
printf "%-20s %s\n" "pkg install xxx" "安装软件包"
printf "%-20s %s\n" "pkg uninstall xxx" "卸载软件包"
printf "%-20s %s\n" "pkg list-installed" "查看已经安装的包"
printf "%-20s %s\n" "pkg search xxx" "搜索软件包"
echo -e "\033[33m########## 【六、进程&系统｜进阶】##########\033[0m"
printf "%-20s %s\n" "ps" "查看当前运行进程"
printf "%-20s %s\n" "ps aux" "全部进程详情"
printf "%-20s %s\n" "top" "实时系统资源监控，q退出"
printf "%-20s %s\n" "htop" "美化版进程监控（需安装）"
printf "%-20s %s\n" "kill 进程号" "结束进程"
printf "%-20s %s\n" "kill -9 PID" "强制杀死卡死进程"
printf "%-20s %s\n" "df -h" "查看磁盘存储空间"
printf "%-20s %s\n" "free -h" "查看内存占用"
printf "%-20s %s\n" "clear / cls" "清屏"
printf "%-20s %s\n" "exit" "退出终端会话"
echo -e "\033[33m########## 【七、网络工具｜进阶】##########\033[0m"
printf "%-20s %s\n" "curl 网址" "网络请求，调试API"
printf "%-20s %s\n" "wget 链接" "下载文件到本地"
printf "%-20s %s\n" "ping 域名" "测试网络连通性 Ctrl+C停止"
printf "%-20s %s\n" "ifconfig" "查看网卡IP（需net‑tools）"
echo -e "\033[33m########## 【八、查找过滤｜高阶常用】##########\033[0m"
printf "%-20s %s\n" "find . -name \"*.txt\"" "递归搜索文件"
printf "%-20s %s\n" "grep 关键词 文件" "在文件内搜索文字"
printf "%-20s %s\n" "history" "查看全部输入过的历史命令"
echo ""
echo -e "\033[36m输入 tc 再次打开本指令字典\033[0m"
echo -e "\033[35m==========================================================\033[0m"
}
err(){
echo -e "\033[34m==================== 增强版报错中文排查手册 ====================\033[0m"
printf "\033[33m%-28s\033[0m\n" "No such file or directory"
echo "含义：找不到文件或文件夹"
echo "排查：①文件名/路径输错 ②文件已删除 ③当前工作目录不对，pwd确认位置"
echo "操作：ls列出目录核对拼写大小写"
echo ""
printf "\033[33m%-28s\033[0m\n" "Permission denied"
echo "含义：权限拒绝"
echo "排查：Termux无真正root，不能访问系统目录"
echo "操作：只操作 ~ 家目录下面的文件，不要访问/data等系统路径"
echo ""
printf "\033[33m%-28s\033[0m\n" "command not found"
echo "含义：命令不存在"
echo "排查：软件没有安装；环境变量未刷新"
echo "操作：pkg search 查询对应软件包名称后安装"
echo ""
printf "\033[33m%-28s\033[0m\n" "E: Unable to locate package"
echo "含义：软件源找不到该软件包"
echo "排查：源未更新；包名字错误；该软件Termux不存在"
echo "操作：先执行pkg update，还报错代表没有这个包"
echo ""
printf "\033[33m%-28s\033[0m\n" "Killed"
echo "含义：安卓系统杀掉进程（内存不足）"
echo "排查：内存占用超限"
echo "操作：关闭后台其他程序，free -h查看剩余内存，减少并发运行程序"
echo ""
printf "\033[33m%-28s\033[0m\n" "Segmentation fault"
echo "含义：段错误，程序直接崩溃"
echo "排查：版本不兼容、文件损坏、proot容器架构问题"
echo "操作：更换程序版本，重新下载完整安装包"
echo ""
printf "\033[33m%-28s\033[0m\n" "port is already in use"
echo "含义：端口已经被别的程序占用"
echo "排查：上次程序没有正常退出，残留后台占用端口"
echo "操作：找到PID，kill -9杀掉残留进程再启动"
echo ""
printf "\033[33m%-28s\033[0m\n" "401 Unauthorized"
echo "含义：API鉴权失败"
echo "排查：API密钥错误、密钥前后带空格、账号余额耗尽"
echo "操作：复制密钥时去除首尾空格，核对账号余额"
echo ""
printf "\033[33m%-28s\033[0m\n" "404 Not Found"
echo "含义：接口地址不存在"
echo "排查：url复制错误，接口路径写错，资源已经被删除"
echo "操作：完整核对Base‑URL，不要多写、少写斜杠 /"
echo ""
printf "\033[33m%-28s\033[0m\n" "502 Bad Gateway"
echo "含义：中转服务器宕机"
echo "排查：上游API服务宕机，代理故障"
echo "操作：等待服务商恢复，切换备用中转地址"
echo ""
printf "\033[33m%-28s\033[0m\n" "529 Too Many Requests"
echo "含义：请求限流"
echo "排查：访问频率太高触发风控"
echo "操作：降低请求速度，等待冷却时间，或者换key"
echo ""
printf "\033[33m%-28s\033[0m\n" "dpkg: error processing archive"
echo "含义：deb包安装失败"
echo "排查：下载的安装包架构不对，不是aarch64版本"
echo "操作：确认arm64/aarch64版本，重新下载对应架构安装包"
echo ""
printf "\033[33m%-28s\033[0m\n" "ModuleNotFoundError"
echo "含义：Python缺少库模块"
echo "排查：需要的python依赖没有安装"
echo "操作：pip install 对应的模块名字"
echo ""
echo -e "\033[36m遇到新报错，把报错文字发给我，我帮你加到这个err字典里面\033[0m"
echo -e "\033[34m===========================================================\033[0m"
}
PART1
# 第二段
cat >> ~/.bashrc <<'PART2'
check(){
  local out code
  echo -e "\033[32m====== 执行命令：$* ======\033[0m"
  out=$("$@" 2>&1)
  code=$?
  echo "$out"
  if [[ $code -eq 0 ]]; then
    return 0
  fi
  local hit=0
  if echo "$out" | grep -q "No such file or directory"; then
    hit=1
    echo -e "\033[34m\n【自动检测：No such file or directory】\033[0m"
    echo "找不到文件/文件夹；核对路径、拼写大小写，用ls查看目录内容"
  fi
  if echo "$out" | grep -q "Permission denied"; then
    hit=1
    echo -e "\033[34m\n【自动检测：Permission denied】\033[0m"
    echo "权限拒绝；Termux不要用sudo，只操作 ~ 家目录下文件"
  fi
  if echo "$out" | grep -q "command not found"; then
    hit=1
    echo -e "\033[34m\n【自动检测：command not found】\033[0m"
    echo "命令不存在；软件未安装，pkg search 查询包名"
  fi
  if echo "$out" | grep -q "E: Unable to locate package"; then
    hit=1
    echo -e "\033[34m\n【自动检测：E: Unable to locate package】\033[0m"
    echo "源找不到软件包；先pkg update，依旧报错代表包不存在"
  fi
  if echo "$out" | grep -q "ModuleNotFoundError"; then
    hit=1
    echo -e "\033[34m\n【自动检测：ModuleNotFoundError】\033[0m"
    echo "Python缺少模块；执行 pip install 模块名"
  fi
  if echo "$out" | grep -q "port is already in use"; then
    hit=1
    echo -e "\033[34m\n【自动检测：port is already in use】\033[0m"
    echo "端口被占用；kill -9 杀掉残留进程再启动"
  fi
  if echo "$out" | grep -q "401 Unauthorized"; then
    hit=1
    echo -e "\033[34m\n【自动检测：401 Unauthorized】\033[0m"
    echo "API鉴权失败；检查密钥有无多余空格、余额是否充足"
  fi
  if echo "$out" | grep -q "404 Not Found"; then
    hit=1
    echo -e "\033[34m\n【自动检测：404 Not Found】\033[0m"
    echo "地址不存在；核对URL斜杠、拼写"
  fi
  if echo "$out" | grep -q "502 Bad Gateway"; then
    hit=1
    echo -e "\033[34m\n【自动检测：502 Bad Gateway】\033[0m"
    echo "上游服务挂掉，等待恢复或者切换中转"
  fi
  if echo "$out" | grep -q "529"; then
    hit=1
    echo -e "\033[34m\n【自动检测：529 请求限流】\033[0m"
    echo "请求太频繁，冷却一段时间再调用"
  fi
  if [[ $hit -eq 0 ]];then
    echo -e "\033[33m\n⚠自动检测未匹配到已知报错，如有异常复制完整输出给我扩充库\033[0m"
  fi
  return "$code"
}
export LANG=en_US.UTF-8
export LANGUAGE=en_US.UTF-8
PS1="\[\033[31m\]─[管理员]\[\033[0m\]> "
alias ll='ls -lha'
alias la='ls -A'
alias cls='clear'
if [[ $- == *i* ]];then
    facility_boot
fi
PART2
# 生效代码
source ~/.bashrc

