#!/bin/bash
# ==============================================
# Termux Admin Shell Configuration v3.4 一键安装器
# 功能：
#   1. 备份并部署 .bashrc 纯配置模板
#   2. 运行 tool.sh 安装智能工具箱（幂等）
# 用法：bash install.sh
# ==============================================

set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
BASH_RC_TEMPLATE="$REPO_DIR/.bashrc"
TOOL_INSTALLER="$REPO_DIR/tool.sh"
TOOL_VERSION="3.4"

RED="\033[31m"; GREEN="\033[32m"; CYAN="\033[36m"; YELLOW="\033[33m"; RESET="\033[0m"

# ---------- 0. 前置检查 ----------
if [[ ! -f "$BASH_RC_TEMPLATE" ]]; then
    echo -e "${RED}错误：找不到 $BASH_RC_TEMPLATE，请确认在仓库根目录执行${RESET}" >&2
    exit 1
fi
if [[ ! -f "$TOOL_INSTALLER" ]]; then
    echo -e "${RED}错误：找不到 $TOOL_INSTALLER，请确认在仓库根目录执行${RESET}" >&2
    exit 1
fi

# ---------- 1. 备份并部署 .bashrc 模板 ----------
echo -e "${CYAN}====== 第 1 步：部署 .bashrc 模板 ======${RESET}"

# 仅在用户已有 .bashrc 且当前不含本模板标记时备份，避免重复备份覆盖原备份
NEED_BACKUP=0
if [[ -f ~/.bashrc ]] && ! grep -q 'Termux Admin Shell Configuration' ~/.bashrc 2>/dev/null; then
    NEED_BACKUP=1
fi
if [[ $NEED_BACKUP -eq 1 ]]; then
    cp ~/.bashrc ~/.bashrc.backup
    echo -e "${YELLOW}已备份原配置 → ~/.bashrc.backup${RESET}"
fi

# 检测 clone 下来的文件是否带 CRLF（从 Windows 下载常见），自动转换
if grep -q $'\r' "$BASH_RC_TEMPLATE" 2>/dev/null; then
    echo -e "${YELLOW}检测到 CRLF 换行符，自动转换为 LF...${RESET}"
    sed 's/\r$//' "$BASH_RC_TEMPLATE" > /tmp/bashrc.template.$$
    cp /tmp/bashrc.template.$$ ~/.bashrc
    rm -f /tmp/bashrc.template.$$
else
    cp "$BASH_RC_TEMPLATE" ~/.bashrc
fi
echo -e "${GREEN}✅ .bashrc 模板已部署${RESET}"

# ---------- 2. 安装智能工具箱 ----------
echo -e "${CYAN}====== 第 2 步：安装智能工具箱 ======${RESET}"

# 检测 tool.sh 是否带 CRLF（从 Windows 下载/编辑常见），自动转换后执行
if grep -q $'\r' "$TOOL_INSTALLER" 2>/dev/null; then
    echo -e "${YELLOW}检测到 tool.sh 含 CRLF 换行符，自动转换为 LF 后执行...${RESET}"
    sed 's/\r$//' "$TOOL_INSTALLER" > /tmp/tool.installer.$$
    bash /tmp/tool.installer.$$
    rm -f /tmp/tool.installer.$$
else
    bash "$TOOL_INSTALLER"
fi

# ---------- 3. 完成提示 ----------
echo -e "${GREEN}============================================${RESET}"
echo -e "${GREEN}✅ 全部安装完成！Termux Admin Shell v${TOOL_VERSION}${RESET}"
echo -e "${CYAN}下一步：${RESET}"
echo "  直接新开终端会话查看启动画面，或执行："
echo "  source ~/.bashrc"
echo ""
echo -e "${YELLOW}常用命令：${RESET}"
echo "  tool_help    - 工具箱全部命令"
echo "  tc           - 指令手册"
echo "  err          - 报错手册"
echo "  run 命令     - 执行并智能翻译错误"
echo "  toggle_boot  - 开关启动画面"
echo "  uninstall_tool - 卸载工具箱"
echo ""
echo -e "${YELLOW}如遇问题，恢复原配置：${RESET}"
echo "  cp ~/.bashrc.backup ~/.bashrc && source ~/.bashrc"
echo -e "${GREEN}============================================${RESET}"