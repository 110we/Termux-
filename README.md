# Termux Admin Shell Configuration

> 一个为 Termux 环境定制的增强型 Bash 配置 + 智能工具箱，提供启动画面、命令参考字典、智能错误翻译等功能。

## 🌟 项目特色

### 🎨 启动画面
- ASCII 艺术风格的终端横幅
- 真实检测工具箱加载状态（不再是假进度）
- 可通过 `toggle_boot` 一键开关

### 📚 内置命令手册
- `tc` — 完整 Termux 指令分类手册（文件/包管理/系统/网络/搜索等）
- `err` — 常见报错中文排查手册（21 类错误）

### 🔍 智能错误翻译
- `run 命令` — 实时输出 + 捕获退出码 + 自动翻译常见错误
- `explain "错误信息"` — 手动查询任意报错
- 21 条错误 + 2 条警告词典，按长度降序匹配避免误判
- 未收录错误自动提示反馈邮箱

### 🛠️ 增强工具集
- 常用别名（`ll`/`la`/`cls`）
- 管理员提示符（可开关）
- `verify`/`check` 命令存在性验证
- 启动画面、自动翻译均可配置开关

## 📦 项目信息

- **项目地址**: [https://github.com/110we/Termux-](https://github.com/110we/Termux-)
- **开发语言**: Bash
- **运行环境**: Termux (Android)
- **许可证**: MIT
- **版本**: v3.4

## 📁 文件结构

```
Termux-
├── install.sh   # 一键安装器（推荐）
├── .bashrc      # 纯配置模板（环境/别名/提示符/启动画面）
├── tool.sh      # 智能工具箱安装脚本（部署到 ~/.termux_tool/tool.sh）
├── README.md
└── LICENSE
```

## 🚀 安装

### 方法一：一键安装（推荐）

```bash
git clone https://github.com/110we/Termux-.git
cd Termux-
bash install.sh
```

自动完成：
1. 备份原 `~/.bashrc` → `~/.bashrc.backup`（仅首次）
2. 部署 `.bashrc` 模板（自动处理 Windows CRLF 换行符）
3. 安装智能工具箱到 `~/.termux_tool/tool.sh`
4. 幂等追加加载行（重复安装不会重复写入）
5. 立即生效

### 方法二：手动安装

```bash
git clone https://github.com/110we/Termux-.git
cd Termux-

# 1. 备份原配置
cp ~/.bashrc ~/.bashrc.backup

# 2. 部署 .bashrc 模板
cp .bashrc ~/.bashrc

# 3. 安装智能工具箱
bash tool.sh

# 4. 加载配置
source ~/.bashrc
```

### 卸载

```bash
# 卸载工具箱（自动清理 .bashrc 中相关加载行）
uninstall_tool
```

## 📖 功能详解

### 1. 启动画面（facility_boot）

每次打开交互式终端时自动显示（可通过 `toggle_boot` 关闭）：

- ASCII 艺术横幅
- 真实检测：工具箱是否已安装、指令字典是否完整
- 回车进入终端

```bash
toggle_boot    # 开启/关闭启动画面
```

### 2. 指令手册（tc）

```bash
tc
```

按类别列出常用指令：文件操作、文本查看、包管理、系统监控、网络工具、搜索过滤。

### 3. 报错手册（err）

```bash
err
```

21 类常见错误的排查方案，覆盖：
文件/路径、软件包、系统资源、网络/API、编程/脚本。

### 4. 智能执行与翻译（run）

```bash
run ls /nonexistent    # 实时输出 + 自动翻译错误
run pkg install vim
```

特点：
- 实时输出（管道 + tee，不吞输出）
- 退出码准确（`PIPESTATUS[0]`）
- 输出超过 8KB 时自动截取头尾再匹配，避免内存过高

### 5. 手动解释错误（explain）

```bash
explain "No such file or directory"
explain "401 Unauthorized"
```

### 6. 命令验证（verify / check）

```bash
verify echo hello      # 验证命令存在并直接执行
check pkg list-installed
```

交互式程序（`vim`、`nano`、`python` 等）直接用 `verify` 即可，不会被吞输出。

### 7. 其他命令

| 命令 | 功能 |
|---|---|
| `toggle_err` | 开关 `run` 的自动翻译 |
| `tool_version` | 显示版本 |
| `tool_help` | 显示全部命令 |
| `setup_prompt` | 启用管理员提示符 |
| `uninstall_tool` | 卸载工具箱 |

## ⚙️ 配置项

配置持久化在 `~/.termux_tool/switch.cfg`：

```ini
AUTO_ERR_TRANS=true    # run 自动翻译开关
BOOT_ENABLE=true       # 启动画面开关
```

## 🔧 高级配置

### 自定义启动画面
编辑 `.bashrc` 中的 `facility_boot()` 函数。

### 扩展错误词典
编辑 `~/.termux_tool/tool.sh` 中的 `ERR_GLOBAL` / `WARN_GLOBAL` 关联数组。

### 添加命令别名
在 `.bashrc` 的 `# ---------- 命令别名 ----------` 区域追加 `alias` 即可。

## 📋 系统要求

- **操作系统**: Android 5.0+
- **终端应用**: Termux
- **Shell**: Bash
- **权限**: Termux 基本权限（无需 root）
- **存储**: 至少 1MB 可用空间

## 🐛 故障排除

### 配置文件不生效
```bash
ls -la ~/.bashrc
source ~/.bashrc
echo $SHELL
```

### 颜色显示异常
```bash
echo -e "\033[31m红色\033[0m"
```

### 启动画面不显示
```bash
toggle_boot          # 确认开关
cat ~/.termux_tool/switch.cfg
```

### 安装后无 tc/err/run 命令
```bash
ls -la ~/.termux_tool/tool.sh
# 重建工具箱：
bash tool.sh
```

### 恢复原配置
```bash
cp ~/.bashrc.backup ~/.bashrc && source ~/.bashrc
```

## 🤝 贡献指南

1. Fork 项目
2. 创建功能分支
3. 提交更改（遵循 `feat:` / `fix:` / `docs:` 格式）
4. 创建 Pull Request

## 📞 联系方式

- **GitHub**: [https://github.com/110we/Termux-](https://github.com/110we/Termux-)
- **Issues**: [提交问题](https://github.com/110we/Termux-/issues)

## 📄 许可证

本项目采用 MIT 许可证 — 查看 [LICENSE](LICENSE) 文件了解详情。

---

**⭐ 如果这个项目对您有帮助，请给一个 Star！**

> **版本**: v3.4
> **维护者**: 110we、皓月千里