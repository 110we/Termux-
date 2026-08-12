# 项目优化改动

> Termux Admin Shell Configuration v3.4 的全部优化内容。
> 性质：重构 3 个文件 + 新增 1 个文件 + 修订 1 个文件。

---

## 📋 概述

| 文件 | 操作 | 核心变化 |
|---|---|---|
| `tool.sh` | 重构 | 修复 4 个严重 Bug + 6 项健壮性优化 |
| `.bashrc` | 重构 | 从"自引用安装器"改为纯配置模板，职责分离 |
| `install.sh` | 新增 | 一键安装器（备份、CRLF 处理、幂等部署） |
| `README.md` | 重写 | 修正致命安装错误、去死链、补工具箱文档、统一版本 |
| `LICENSE` | 修订 | 修复死链、更新文件清单与版权年份 |

---

## 一、`tool.sh` — 智能工具箱安装脚本（重构）

### 修复的严重 Bug（4 项）

| # | 原始问题 | 修复方式 |
|---|---|---|
| 1 | 首行是 `D7`（非注释文本），执行 `bash tool.sh` 立即报 `D7: command not found` | 改为标准 shebang `#!/bin/bash`，并清理全部版本标记混乱 |
| 2 | `run()` 函数**先 `rm -f "$tmp_out"` 再 `cat "$tmp_out"`**，导致 `$out` 永远为空，自动翻译永远走"未收录错误"分支，核心功能实际失效 | 修复为**先读取临时文件（>8KB 时截取头尾各一段）→ 再删除**，翻译恢复正常 |
| 3 | `OPEN_SOURCE_URL="https://github.com/xxx/termux-tool"` 是占位符死链 | 改为真实仓库 `https://github.com/110we/Termux-` |
| 4 | 向 `~/.bashrc` 追加加载行前**无任何备份**，出错即损毁用户配置 | 首次追加前自动 `cp ~/.bashrc ~/.bashrc.backup` |

### 健壮性优化（6 项）

1. **严格模式**：增加 `set -euo pipefail`，脚本出错即停止，避免带病执行
2. **版本统一**：注释中的"D6 修复/D7"混乱标记 → 全部统一为单一版本 `v3.4`
3. **交互式程序支持**：`verify()`/`check` 改为直接执行（不再捕获输出），`vim`/`python`/`nano` 不会被吞输出卡死
4. **卸载增强**：`uninstall_tool` 新增对 `.bashrc` 模板单行条件加载写法的清理，覆盖 `~` 与 `$HOME` 两种写法
5. **幂等安装**：检测 `# Termux 工具箱` 标记，重复执行安装脚本不会重复写入加载行
6. **配置扩展**：初始化 `switch.cfg` 时新增 `BOOT_ENABLE=true` 项，供启动画面开关使用

---

## 二、`.bashrc` — 从"自引用安装器"重构为纯配置模板

### 核心问题（原架构缺陷）

原文件本质是一个"自我覆写安装器"：

```bash
> ~/.bashrc                          # ① 截断目标文件
cat > ~/.bashrc <<'PART1' ...        # ② 覆盖写入
cat >> ~/.bashrc <<'PART2' ...      # ③ 追加写入
source ~/.bashrc                     # ④ 递归加载自身
```

一旦用户按 README 建议执行 `cp .bashrc ~/.bashrc`，会触发自我截断与递归加载，**毁掉原有配置**。

### 重构内容

| 变更 | 说明 |
|---|---|
| ❌ 移除安装器逻辑（自我截断/覆盖/递归 source） | ✅ 变为纯配置模板，可安全 `cp` 部署 |
| ❌ 修复游离非注释行 `第二段`/`生效代码`（会报 command not found） | ✅ 全部注释化 |
| ❌ 移除与工具箱重复定义的 `tc`/`err`/`check`（两套同名函数相互覆盖，行为不一致） | ✅ 统一由 tool.sh 提供，本文件仅加载 |
| ❌ 假进度文案（"校验ADB无线调试链路""身份标识通过"等虚假状态） | ✅ 真实检测：工具箱是否已安装、tc 字典是否完整 |
| ❌ 每次开终端强制等待 + 须按回车 | ✅ 新增 `toggle_boot` 开关，持久化到 switch.cfg |
| ✅ 保留：环境变量、别名、管理员提示符 | 保留原设计 |

### 重构后职责

```
.bashrc（模板）
├── 环境语言（LANG / LANGUAGE）
├── 命令别名（ll / la / cls）
├── 管理员提示符（PS1）
├── toggle_boot（启动画面开关）
├── facility_boot（启动画面，真实状态检测）
└── 加载 ~/.termux_tool/tool.sh（工具箱：tc/err/check/run/explain/verify/toggle_err）
```

---

## 三、`install.sh` — 新增一键安装器

### 功能流程

```
前置检查（确认仓库文件齐全）
   ↓
第 1 步：备份并部署 .bashrc 模板
   ├─ 仅首次备份（检测模板标记，避免覆盖原备份）
   ├─ 自动检测并转换 Windows CRLF 换行符
   └─ 拷贝模板到 ~/.bashrc
   ↓
第 2 步：运行 tool.sh 安装智能工具箱（幂等）
   ↓
第 3 步：输出完成提示 + 恢复原配置的命令指引
```

### 安全特性

- **自动备份**：原 `~/.bashrc` → `~/.bashrc.backup`（仅首次）
- **CRLF 防御**：从 Windows 下载的脚本自动转 LF，避免 `bad interpreter` 报错
- **幂等**：重复安装不重复备份、不重复写入
- **可恢复**：结尾给出 `cp ~/.bashrc.backup ~/.bashrc && source ~/.bashrc`

---

## 四、`README.md` — 重写

| 变更 | 说明 |
|---|---|
| ❌ 修复致命安装错误 | 原 README 的 `cp .bashrc ~/.bashrc` 会触发自我截断 → 改为推荐 `bash install.sh` |
| ❌ 修复死链 | raw 下载 URL 缺分支名（`raw.githubusercontent.com/110we/Termux-/.bashrc`）→ 移除；仓库不存在的 `install.sh`/`CONTRIBUTING.md` 引用 → 移除 |
| ✅ 补工具箱文档 | 原 README 完全未提及 tool.sh；现补充 run/explain/verify/check/toggle_err/toggle_boot/uninstall_tool 等 10 个命令的完整说明 |
| ✅ 配置文档 | 补充 `switch.cfg`（AUTO_ERR_TRANS / BOOT_ENABLE）说明 |
| ✅ 版本统一 | v2.5 → v3.4 |
| ✅ 文件结构 | 新增实际仓库结构说明（install.sh/.bashrc/tool.sh） |
| ✅ 故障排除 | 重写为针对新架构的排查指引 |

---

## 五、`LICENSE` — 修订

| 变更 | 说明 |
|---|---|
| ❌ 修复死链 | `github.com/110we/Termux`（项目不存在）→ `github.com/110we/Termux-` |
| ✅ 更新适用范围 | 移除不存在的文件（原 `install.sh`/`CONTRIBUTING.md`），改为实际文件：`.bashrc`/`tool.sh`/`install.sh`/`README.md` |
| ✅ 更新版权年份 | 2024 → 2024-2026 |

---



## 六、遗留事项

- [ ] **真实环境测试**：建议在 Termux 中执行 `bash install.sh` 验证完整安装流程