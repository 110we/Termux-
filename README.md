# Termux管理命令行配置

> 一个为Termux环境定制的增强型bash配置文件，提供美观的启动界面、命令参考字典、智能错误检测等功能。

## 🌟 项目特色

### 📚 内置命令字典
- 完整的Termux命令参考
- 中文详细说明和用法示例
- 按功能分类的命令清单
- 快速查询功能

### 🔍 智能错误检测
- 自动识别常见错误模式
- 提供针对性的解决方案
- 错误分类和优先级处理
- 实时错误提示

### 🛠️ 增强工具集
- 常用命令快捷别名
- 环境变量优化配置
- 进程监控工具
- 系统状态显示

## 📦 项目信息

- **项目地址**: [https://github.com/110we/Termux-Commandline-Config](https://github.com/110we/Termux-Commandline-Config)
- **开发语言**：Bash
- **运行环境**: Termux (Android)
- **许可证**: MIT
- **版本**: v2.5

## 🚀 快速安装

### 方法一：直接下载
```bash
# 下载配置文件
wget https://raw.githubusercontent.com/110we/Termux-Commandline-Config/main/.bashrc

# 备份原有配置
cp ~/.bashrc ~/.bashrc.backup

# 应用新配置
cp .bashrc ~/.bashrc
source ~/.bashrc
```

### 方法二：使用Git
```bash
# 克隆项目
git clone https://github.com/110we/Termux-Commandline-Config.git
cd Termux-Commandline-Config

# 备份原有配置
cp ~/.bashrc ~/.bashrc.backup

# 应用配置
cp .bashrc ~/.bashrc
source ~/.bashrc
```

### 方法三：手动安装
```bash
# 1. 创建备份
cp ~/.bashrc ~/.bashrc.backup

# 2. 下载配置
curl -o ~/.bashrc https://raw.githubusercontent.com/110we/Termux-Commandline-Config/main/.bashrc

# 3. 重新加载配置
source ~/.bashrc
```

## 📖 功能详解

### 1. 启动界面 (facility_boot)
每次打开终端时自动显示，包含：
- ASCII艺术风格的边框
- 系统初始化进度显示
- 系统状态信息
- 多语言欢迎信息

```bash
# 功能特点
- 清屏后显示启动界面
- 模拟系统初始化过程
- 显示内存、存储、进程状态
- 等待用户确认后进入主界面
```

### 2. 命令字典 (tc)
输入 `tc` 查看完整的Termux命令参考：

```bash
tc
```

**命令分类**：
- 📁 目录跳转｜基础
- 📄 文件列表｜基础  
- 🔧 文件操作｜基础
- 📝 文本阅读编辑｜基础&进阶
- 📦 软件包管理｜Termux核心
- ⚙️ 进程&系统｜进阶
- 🌐 网络工具｜进阶
- 🔍 查找过滤｜高阶常用

### 3. 错误排查 (err)
输入 `err` 查看常见错误解决方案：

```bash
err
```

**错误类型覆盖**：
- No such file or directory
- Permission denied
- command not found
- E: Unable to locate package
- Killed
- Segmentation fault
- port is already in use
- 401 Unauthorized
- 404 Not Found
- 502 Bad Gateway
- 529 Too Many Requests
- dpkg: error processing archive
- ModuleNotFoundError

### 4. 增强执行 (check)
使用 `check` 命令执行任意命令并自动检测错误：

```bash
check ls -la
check pkg install vim
check grep "error" log.txt
```

**功能特点**：
- 自动捕获命令输出
- 检测常见错误模式
- 提供针对性的解决方案
- 彩色错误提示

## ⚙️ 配置选项

### 环境变量配置
```bash
export LANG=en_US.UTF-8
export LANGUAGE=en_US.UTF-8
```

### 命令别名
```bash
alias ll='ls -lha'      # 详细列表显示
alias la='ls -A'        # 显示所有文件
alias cls='clear'       # 清屏
```

### 提示符样式
```bash
PS1="─[管理员]> "
```

## 🔧 高级配置

### 自定义启动界面
可以修改 `facility_boot()` 函数来自定义启动界面：

```bash
facility_boot(){
    # 自定义启动界面代码
    echo "自定义欢迎信息"
}
```

### 扩展错误检测
可以在 `check()` 函数中添加更多的错误检测模式：

```bash
check(){
    # 添加自定义错误检测
    if echo "$out" | grep -q "自定义错误"; then
        echo "自定义错误处理"
    fi
}
```

### 添加新命令
可以添加新的命令别名和函数：

```bash
# 添加新的命令别名
alias mycmd='echo "Hello World"'

# 添加新的函数
function myfunc(){
    echo "自定义函数"
}
```

## 📋 系统要求

- **操作系统**: Android 5.0+
- **终端应用**: Termux
- **Shell**: Bash
- **权限**: Termux基本权限（无需root）
- **存储**: 至少1MB可用空间

## ⚠️ 安全注意事项

### 🔒 安全提醒
1. **check函数限制**: 当前版本会执行任意命令，请谨慎使用
2. **文件权限**: 确保对家目录有完整访问权限
3. **备份配置**: 首次使用前请备份原有配置
4. **来源验证**: 确保从官方渠道下载配置文件

### 🛡️ 建议的安全措施
```bash
# 1. 验证文件完整性
sha256sum .bashrc

# 2. 检查文件内容
cat .bashrc | head -20

# 3. 测试运行环境
bash -n .bashrc

# 4. 逐步应用配置
source .bashrc
```

## 🐛 故障排除

### 常见问题

#### 1. 配置文件不生效
```bash
# 检查文件权限
ls -la ~/.bashrc

# 重新加载配置
source ~/.bashrc

# 检查Shell类型
echo $SHELL
```

#### 2. 颜色显示异常
```bash
# 检查终端支持
echo -e "\033[31m红色\033[0m"

# 尝试不同的终端应用
# Termux:Termux
# 其他: Hacker's Keyboard
```

#### 3. 命令字典不显示
```bash
# 检查函数定义
declare -f tc

# 重新加载配置
source ~/.bashrc
```

#### 4. 错误检测不工作
```bash
# 测试check函数
check echo "test"

# 检查函数定义
declare -f check
```

### 重置配置
如果遇到问题，可以重置配置：

```bash
# 恢复备份
cp ~/.bashrc.backup ~/.bashrc
source ~/.bashrc

# 或者恢复默认配置
rm ~/.bashrc
# 重新下载官方配置
```

## 📊 性能优化

### 内存优化
```bash
# 减少不必要的函数调用
# 只在交互式Shell中加载
if [[ $- == *i* ]];then
    facility_boot
fi
```

### 启动速度优化
```bash
# 减少启动时的计算
# 使用缓存机制
local cached_status
if [[ -f ~/.termux_status ]]; then
    cached_status=$(cat ~/.termux_status)
else
    cached_status="获取状态中..."
    echo "$cached_status" > ~/.termux_status
fi
```

## 🤝 贡献指南

### 如何贡献
1. **Fork 项目**
2. **创建功能分支**
3. **提交更改**
4. **创建Pull Request**

### 开发规范
- 遵循现有代码风格
- 添加适当的注释
- 测试功能完整性
- 更新相关文档

### 提交格式
```bash
git commit -m "feat: 添加新功能"
git commit -m "fix: 修复错误"
git commit -m "docs: 更新文档"
```

## 📞 联系方式

- **GitHub**: [https://github.com/110we/Termux-Commandline-Config](https://github.com/110we/Termux-Commandline-Config)
- **Issues**: [提交问题](https://github.com/110we/Termux-Commandline-Config/issues)
- **讨论区**: [GitHub Discussions](https://github.com/110we/Termux-Commandline-Config/discussions)

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

---

**⭐ 如果这个项目对您有帮助，请考虑给我们一个Star！**

> **最后更新**: 2024年
> **版本**: v2.5
> **维护者**: 110we

## 使用方法

### 使用方法（tool.sh 智能工具箱）
.bashrc 提供启动界面、命令字典与报错翻译；tool.sh 是配套工具箱，会安装到 ~/.termux_tool/ 并自动写入 .bashrc。
```bash
bash tool.sh
```
安装完成后可直接用：
```bash
tool_help      # 查看所有命令
run ls /tmp    # 测试报错翻译
toggle_err     # 开关自动翻译
```
