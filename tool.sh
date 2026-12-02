#!/bin/bash
# ===== 第一部分：基础配置、错误字典、版本号、帮助、配置读写 =====
mkdir -p ~/.termux_tool
cat > ~/.termux_tool/tool.sh <<'TOOL_PART1'
#!/bin/bash
# ======================================
# Termux 智能工具箱 v3.5
# 修复 heredoc 嵌套、run() 临时文件读取顺序、多词错误键排序等问题
# ======================================
TOOL_VERSION="3.5"
SELF_DIR="$HOME/.termux_tool"
SWITCH_CONF="$SELF_DIR/switch.cfg"
OPEN_SOURCE_URL="https://github.com/110we/Termux-"
FEEDBACK_EMAIL="3925692002@qq.com"
RED="\033[31m"; GREEN="\033[32m"; CYAN="\033[36m"; BLUE="\033[34m"
PURPLE="\033[35m"; YELLOW="\033[33m"; GRAY="\033[90m"; RESET="\033[0m"
# ---------- 错误字典 ----------
declare -gA ERR_GLOBAL=(
    ["no such file or directory"]="文件或目录不存在，检查路径"
    ["permission denied"]="权限不足，请操作家目录(~)下的文件"
    ["command not found"]="命令未安装，使用 pkg install 安装"
    ["unable to locate package"]="软件源找不到包，先执行 pkg update"
    ["killed"]="内存不足，系统杀死了进程"
    ["segmentation fault"]="段错误，程序崩溃，重装或换版本"
    ["port is already in use"]="端口被占用，kill 占用进程"
    ["modulenotfounderror"]="Python缺少模块，用 pip install 安装"
    ["401 unauthorized"]="API认证失败，检查密钥或权限"
    ["404 not found"]="URL地址不存在，检查路径"
    ["502 bad gateway"]="上游服务器故障，等待恢复"
    ["529 too many requests"]="请求太频繁，降低频率"
    ["read-only file system"]="文件系统只读，不能写入系统目录"
    ["dpkg: error processing archive"]="deb包架构不匹配，下载arm64版"
    ["invalid option"]="命令参数错误，检查选项"
    ["syntax error near unexpected token"]="脚本语法错误（括号/引号）"
    ["out of memory"]="内存耗尽，关闭其他程序"
    ["connection refused"]="连接被拒绝，目标服务未启动"
    ["timeout"]="网络超时，检查连接"
    ["disk full"]="磁盘空间已满"
    ["bad interpreter"]="脚本换行符为CRLF，需转换"
)
declare -gA WARN_GLOBAL=(
    ["warning"]="程序运行警告"
    ["deprecated"]="此功能已废弃，请更新"
)
# ---------- 版本号 ----------
tool_version() {
    echo -e "${GREEN}Termux 智能工具箱 v${TOOL_VERSION}${RESET}"
}
# ---------- 总览帮助 ----------
tool_help() {
    cat <<'EOF'
==================== 工具箱命令速查 =================
run 命令        → 执行命令并智能翻译（实时输出）
explain "错误"  → 手动解释错误信息
err             → 查看完整报错手册
tc              → 查看指令手册
toggle_err      → 开关自动翻译
verify 命令     → 验证命令是否存在并测试执行
check 命令      → verify 的别名
setup_prompt    → 启用/关闭管理员提示符
tool_version    → 显示当前工具箱版本
tool_help       → 显示本帮助
uninstall_tool  → 完全卸载工具箱
========================================================
EOF
}
# ---------- 配置读写（异常时返回错误，不覆盖） ----------
get_config_value() {
    local key="$1"; local default="$2"; local value="$default"
    if [[ -f "$SWITCH_CONF" && -r "$SWITCH_CONF" ]]; then
        local line
        line=$(grep -E "^[[:space:]]*${key}[[:space:]]*=" "$SWITCH_CONF" 2>/dev/null | head -1)
        if [[ -n "$line" ]]; then
            value=$(echo "$line" | cut -d'=' -f2- | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
        fi
    fi
    [[ -z "$value" ]] && value="$default"
    echo "$value"
}
set_config_value() {
    local key="$1"; local value="$2"
    local temp
    temp=$(mktemp)
    if [[ -f "$SWITCH_CONF" && -r "$SWITCH_CONF" ]]; then
        grep -v "^[[:space:]]*${key}[[:space:]]*=" "$SWITCH_CONF" > "$temp" 2>/dev/null || {
            cat "$SWITCH_CONF" > "$temp" 2>/dev/null || {
                rm -f "$temp"
                echo -e "${RED}错误：无法读取配置文件，操作中止${RESET}" >&2
                return 1
            }
        }
    fi
    echo "${key}=${value}" >> "$temp"
    mv "$temp" "$SWITCH_CONF"
    chmod 600 "$SWITCH_CONF"
    return 0
}
TOOL_PART1
echo -e "\033[32m✅ 第一部分完成（基础、字典、版本号、帮助、配置读写）\033[0m"

# ===== 第二部分：核心功能函数 =====
cat >> ~/.termux_tool/tool.sh <<'TOOL_PART2'
# ---------- 辅助 ----------
to_lower() { echo "$1" | tr '[:upper:]' '[:lower:]'; }
# ---------- 按键长度倒序输出（每行一个，保留含空格的键） ----------
sort_keys_by_length() {
    local keys=("$@")
    local i j tmp
    for ((i=0; i<${#keys[@]}; i++)); do
        for ((j=i+1; j<${#keys[@]}; j++)); do
            if [[ ${#keys[i]} -lt ${#keys[j]} ]]; then
                tmp="${keys[i]}"; keys[i]="${keys[j]}"; keys[j]="$tmp"
            fi
        done
    done
    printf '%s\n' "${keys[@]}"
}
# ---------- 翻译核心（错误和警告均按长度排序） ----------
translate_error() {
    local msg="$1"; local code="$2"
    local lower_msg
    lower_msg=$(to_lower "$msg")
    if [[ $code -eq 0 ]]; then
        local warn_keys=()
        mapfile -t warn_keys < <(sort_keys_by_length "${!WARN_GLOBAL[@]}")
        for key in "${warn_keys[@]}"; do
            if [[ -n "$key" && "$lower_msg" == *"$key"* ]]; then
                echo -e "${PURPLE}【提示】${WARN_GLOBAL[$key]}${RESET}"
                return 0
            fi
        done
        return 0
    fi
    local err_keys=()
    mapfile -t err_keys < <(sort_keys_by_length "${!ERR_GLOBAL[@]}")
    local matched=0
    for key in "${err_keys[@]}"; do
        if [[ -n "$key" && "$lower_msg" == *"$key"* ]]; then
            echo -e "${BLUE}【翻译】${ERR_GLOBAL[$key]}${RESET}"
            matched=1
            break
        fi
    done
    if [[ $matched -eq 0 ]]; then
        echo -e "${YELLOW}【未收录错误】${RESET}"
        echo -e "${CYAN}反馈：$FEEDBACK_EMAIL${RESET}"
        echo -e "${GRAY}${msg:0:200}${RESET}"
    fi
}
# ---------- run() 管道执行，保证退出码、实时输出与错误翻译 ----------
run() {
    [[ "$AUTO_ERR_TRANS" != "true" ]] && { "$@"; return $?; }
    local tmp_out old_trap out code
    tmp_out=$(mktemp)
    old_trap=$(trap -p EXIT)
    trap 'rm -f "$tmp_out"; if [ -n "$old_trap" ]; then eval "$old_trap"; fi' EXIT
    "$@" 2>&1 | tee "$tmp_out"
    code=${PIPESTATUS[0]}
    out=$(cat "$tmp_out" 2>/dev/null)
    trap - EXIT
    rm -f "$tmp_out"
    if [ -n "$old_trap" ]; then
        eval "$old_trap"
    fi
    translate_error "$out" "$code"
    return "$code"
}
# ---------- explain（多参数） ----------
explain() {
    [[ $# -eq 0 ]] && echo -e "${YELLOW}用法：explain \"错误信息\"${RESET}" && return 1
    translate_error "$*" 1
}
# ---------- verify/check ----------
verify() {
    echo -e "${GREEN}====== 验证并执行：$* ======${RESET}"
    command -v "$1" &>/dev/null || { echo -e "${RED}命令不存在${RESET}"; return 1; }
    "$@"
    local r=$?
    [[ $r -eq 0 ]] && echo -e "${GREEN}执行成功${RESET}" || echo -e "${RED}失败，返回码：$r${RESET}"
    return $r
}
check() { verify "$@"; }
# ---------- 智能分页 ----------
smart_pager() {
    if command -v less &>/dev/null; then
        less -R
    else
        cat
    fi
}
# ---------- 手册 ----------
err() {
    cat <<'EOF' | smart_pager
==================== 完整报错手册 =================
【文件/路径】
No such file or directory   → 路径错误，检查拼写
Permission denied            → 权限不足，操作家目录
Read-only file system        → 只读文件系统，勿写系统区
【软件包】
command not found            → 未安装，使用 pkg install
Unable to locate package     → 源未更新，先 pkg update
dpkg error processing        → 架构不匹配，下载 arm64
【系统资源】
Killed / out of memory       → 内存不足，关闭后台程序
Segmentation fault           → 程序崩溃，重装或换版本
Disk full                    → 空间不足，清理文件
【网络/API】
Connection refused           → 服务未启动或端口关闭
Timeout                      → 网络超时，检查连接
401 Unauthorized             → 认证失败，检查密钥
404 Not Found                → URL不存在
502 Bad Gateway              → 上游服务器故障
529 Too Many Requests        → 请求限流，降低频率
【编程/脚本】
ModuleNotFoundError          → Python缺模块，pip install
Invalid option               → 参数错误，查看帮助
Syntax error near token      → 脚本语法错误
Bad interpreter              → 换行符问题（CRLF）
Port is already in use       → 端口被占用，kill进程
========================================================
EOF
}
tc() {
    cat <<'EOF' | smart_pager
==================== 常用指令大全 =================
【文件操作】 ls, cd, pwd, mkdir, rm, cp, mv, touch
【文本查看】 cat, less, head, tail, tail -f, nano
【包管理】   pkg update/upgrade/install/uninstall/list/search
【系统监控】 ps, top, htop, df -h, free -h, kill
【网络工具】 curl, wget, ping, ifconfig
【搜索过滤】 find, grep, history
【工具箱】   run, explain, err, tc, toggle_err, verify, tool_help
========================================================
EOF
}
# ---------- 开关 ----------
toggle_err() {
    local current
    current=$(get_config_value "AUTO_ERR_TRANS" "true")
    if [[ "$current" == "true" ]]; then
        current="false"
        echo -e "${RED}自动翻译已关闭${RESET}"
    else
        current="true"
        echo -e "${GREEN}自动翻译已开启${RESET}"
    fi
    set_config_value "AUTO_ERR_TRANS" "$current"
    AUTO_ERR_TRANS="$current"
}
# ---------- 卸载函数 ----------
uninstall_tool() {
    local ans
    read -r -p "${YELLOW}确认删除？(y/N)${RESET}" ans
    [[ "$ans" =~ ^[Yy]$ ]] || { echo -e "${CYAN}取消${RESET}"; return; }
    rm -rf "$SELF_DIR"
    sed -i.bak '/^[[:space:]]*#.*Termux 工具箱/d' ~/.bashrc
    sed -i.bak '/^[[:space:]]*source[[:space:]]*~\/\.termux_tool\/tool\.sh/d' ~/.bashrc
    sed -i.bak "/^[[:space:]]*source[[:space:]]*${HOME//\//\\/}\/\.termux_tool\/tool\.sh/d" ~/.bashrc
    rm -f ~/.bashrc.bak
    echo -e "${GREEN}已卸载${RESET}"
}
# ---------- 可选提示符 ----------
setup_prompt() {
    local ans
    read -r -p "${YELLOW}启用管理员提示符？(y/N)${RESET}" ans
    [[ "$ans" =~ ^[Yy]$ ]] && export PS1="${RED}─[管理员]${RESET}> " && echo -e "${GREEN}已启用${RESET}"
}
# ---------- 初始化 ----------
init_tool() {
    AUTO_ERR_TRANS=$(get_config_value "AUTO_ERR_TRANS" "true")
    if [[ -z "$_TOOL_INIT_DONE" ]]; then
        echo -e "${GREEN}工具箱 v${TOOL_VERSION} 已加载${RESET}"
        echo -e "${CYAN}输入 tool_help 查看所有命令${RESET}"
        _TOOL_INIT_DONE=1
    fi
}
# ---------- 交互式终端自动加载 ----------
if [[ $- == *i* ]]; then
    init_tool
fi
TOOL_PART2
echo -e "\033[32m✅ 第二部分完成（核心功能已写入）\033[0m"

# ===== 第三部分：权限配置、.bashrc 自动加载、立即生效 =====
touch ~/.bashrc
chmod 700 ~/.termux_tool/tool.sh
if [[ ! -f ~/.termux_tool/switch.cfg ]]; then
    echo "AUTO_ERR_TRANS=true" > ~/.termux_tool/switch.cfg
    chmod 600 ~/.termux_tool/switch.cfg
fi
if ! grep -q '# Termux 工具箱' ~/.bashrc; then
    echo -e "\n# Termux 工具箱" >> ~/.bashrc
    echo 'source ~/.termux_tool/tool.sh' >> ~/.bashrc
    echo -e "\033[32m已添加到 .bashrc\033[0m"
fi
_TOOL_INIT_DONE=1
source ~/.termux_tool/tool.sh
echo -e "\033[32m============================================\033[0m"
echo -e "\033[32m✅ Termux 工具箱安装完成！\033[0m"
echo -e "\033[36m快速开始：\033[0m"
echo "  tool_help    - 查看所有命令"
echo "  run ls /tmp  - 测试翻译功能（使用管道，退出码准确）"
echo "  toggle_err   - 开关自动翻译"
echo ""
echo -e "\033[33m版本：v${TOOL_VERSION}\033[0m"
echo -e "\033[32m============================================\033[0m"
