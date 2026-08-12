#!/data/data/com.termux/files/usr/bin/bash
# ==============================================
# Termux Admin Shell Configuration v3.4
# 纯配置模板：由 install.sh 部署到 ~/.bashrc
#
# 分工说明：
#   - 本文件：环境变量 / 别名 / 提示符 / 启动画面
#   - ~/.termux_tool/tool.sh（工具箱）：tc / err / check
#     run / explain / verify / toggle_err 等命令
#     由仓库 tool.sh 安装脚本部署，本文件统一加载
# ==============================================

# ---------- 环境语言 ----------
export LANG=en_US.UTF-8
export LANGUAGE=en_US.UTF-8

# ---------- 命令别名 ----------
alias ll='ls -lha'
alias la='ls -A'
alias cls='clear'

# ---------- 管理员提示符 ----------
PS1="\[\033[31m\]─[管理员]\[\033[0m\]> "

# ---------- 启动画面开关（写入工具箱配置 switch.cfg） ----------
toggle_boot(){
    local cur="true"
    if declare -F get_config_value >/dev/null 2>&1; then
        cur=$(get_config_value "BOOT_ENABLE" "true")
    fi
    if [[ "$cur" == "true" ]]; then
        cur="false"
    else
        cur="true"
    fi
    if declare -F set_config_value >/dev/null 2>&1; then
        set_config_value "BOOT_ENABLE" "$cur"
    else
        mkdir -p ~/.termux_tool
        if [[ -f ~/.termux_tool/switch.cfg ]]; then
            grep -v "^BOOT_ENABLE=" ~/.termux_tool/switch.cfg > /tmp/sw.$$ 2>/dev/null || true
            echo "BOOT_ENABLE=$cur" >> /tmp/sw.$$
            mv /tmp/sw.$$ ~/.termux_tool/switch.cfg
        else
            echo "BOOT_ENABLE=$cur" > ~/.termux_tool/switch.cfg
        fi
    fi
    if [[ "$cur" == "true" ]]; then
        echo -e "\033[32m启动画面已开启\033[0m"
    else
        echo -e "\033[33m启动画面已关闭\033[0m"
    fi
}

# ---------- 启动画面 ----------
facility_boot(){
    clear
    echo -e "\033[31m◢▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓◣\033[0m"
    echo -e "\033[37m        ███  LOCAL TERMINAL CONTROL  ███\033[0m"
    echo -e "\033[37m      本地管理员终端 · SYSTEM FACILITY\033[0m"
    echo -e "\033[37m      FIRMWARE v3.4  ||  CLEARANCE: ADMIN\033[0m"
    echo -e "\033[31m◤▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓◥\033[0m"
    echo ""
    if [[ -f "$HOME/.termux_tool/tool.sh" ]]; then
        printf "\033[37m 加载智能工具箱 "; sleep 0.15; printf "……………………………………"; echo -e "\033[32m 已就绪 \033[0m"
    else
        printf "\033[37m 加载智能工具箱 "; printf "……………………………………"; echo -e "\033[33m 未安装 \033[0m"
        echo -e "\033[33m   提示：运行 bash tool.sh 安装工具箱（tc/err/check/run）\033[0m"
    fi
    if declare -F tc >/dev/null 2>&1; then
        printf "\033[37m 校验指令字典完整性 "; sleep 0.15; printf "………………………………"; echo -e "\033[32m 完整 \033[0m"
    else
        printf "\033[37m 校验指令字典完整性 "; printf "………………………………"; echo -e "\033[33m 缺失 \033[0m"
    fi
    printf "\033[37m 配置命令别名 "; sleep 0.15; printf "……………………………………"; echo -e "\033[32m 完成 \033[0m"
    printf "\033[37m 初始化终端环境 "; sleep 0.15; printf "……………………………………"; echo -e "\033[32m OK \033[0m"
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
    echo -e "\033[37m\"直面未知，执行指令。\"\033[0m"
    echo -e "\033[37m\"Face unknown, execute order.\"\033[0m"
    echo ""
    echo -e "\033[36m========== 按下回车进入管理员控制台 ==========\033[0m"
    read -r
    clear
}

# ---------- 加载工具箱（tc/err/check/run/explain/toggle_err 等，以工具箱为准） ----------
# Termux 工具箱
[[ -f "$HOME/.termux_tool/tool.sh" ]] && source "$HOME/.termux_tool/tool.sh"

# ---------- 交互式启动画面（通过 toggle_boot / switch.cfg 的 BOOT_ENABLE 控制） ----------
if [[ $- == *i* ]]; then
    BOOT_ENABLE="true"
    if declare -F get_config_value >/dev/null 2>&1; then
        BOOT_ENABLE=$(get_config_value "BOOT_ENABLE" "true")
    fi
    if [[ "$BOOT_ENABLE" == "true" ]]; then
        facility_boot
    fi
fi