<p align="center">
  <h1 align="center">tmux 配置</h1>
  <p align="center">一套「无前缀键」驱动的现代 tmux 配置：免前缀快捷键、自绘状态栏、AI agent 集成、会话持久化。</p>
</p>

<p align="center">
  <img alt="tmux" src="https://img.shields.io/badge/tmux-3.6%2B-brightgreen" />
  <img alt="platform" src="https://img.shields.io/badge/platform-macOS%20%2F%20Linux-lightgrey" />
  <img alt="license" src="https://img.shields.io/badge/license-MIT-blue" />
</p>

---

## 目录

- [这是什么？](#这是什么)
- [为什么做这个仓库](#为什么做这个仓库)
- [面向人群](#面向人群)
- [功能亮点](#功能亮点)
- [目录结构](#目录结构)
- [依赖](#依赖)
- [安装（新机器零配置）](#安装新机器零配置)
- [快捷键速查](#快捷键速查)
- [状态栏说明](#状态栏说明)
- [测试环境](#测试环境)
- [原作者致谢](#原作者致谢)
- [常见问题](#常见问题)

---

## 这是什么？

一套**开箱即用**的 tmux 配置。核心理念与传统 tmux 的 `C-b` 前缀键不同——这套配置把 90% 的日常操作直接绑定到免前缀按键（`Alt`/`Option` + 字母、`Ctrl` + 数字），让切换窗口、分屏、跳转 pane 像打字一样快，不需要先按前缀再按命令。

同时它集成了：

- **自绘状态栏**：左侧多 session 标签页、右侧任务/目标状态、pane 边框实时显示目录 + git 分支 + Python 虚拟环境
- **AI agent 集成**：`Alt-S` 打开 agent 面板、每个窗口的线程/目标/待办管理、任务完成系统通知
- **会话持久化**：`tmux-resurrect` + `tmux-continuum`，每 5 分钟自动保存，重启机器也能恢复

本仓库配置源自 theniceboy 的开源配置文件，经提取、整理、适配为独立可安装的仓库（详见 [原作者致谢](#原作者致谢)）。

## 为什么做这个仓库

theniceboy 的 `.config` 是一整套完整的桌面 Linux 配置（窗口管理器、终端、邮件、编辑器等），tmux 配置只是其中一部分。直接 clone 它并不适合想要「只用 tmux」的人。因此本仓库：

1. **只保留 tmux 相关部分**：主配置 + 28 个辅助脚本 + 状态栏脚本，去掉与 tmux 无关的一切
2. **适配 macOS**：修改剪贴板、通知等平台相关脚本（`pbcopy`/`osascript`），并保留 Linux 兼容性
3. **做成 XDG 标准路径**：`~/.config/tmux/tmux.conf`，tmux 3.1+ 原生识别，无需软链接
4. **依赖全部可自动安装**：TPM 插件、甚至 agent-tracker 本体都通过 TPM 一键安装，新机器只需三条命令

## 面向人群

适合以下用户：

- **重度 tmux 用户**，对「按两次前缀 + 组合键」感到繁琐，想要更快的操作方式
- 喜欢 **`Alt`+方向键导航**、`Alt`+数字切窗口这类编辑器式键位的开发者
- 在 tmux 里运行 **AI 编程 agent**（opencode / claude / codex 等）的人，需要任务追踪与状态栏联动
- 希望**重启后还能恢复工作现场**的人
- 被 theniceboy 的配置文件吸引、但只想用其中 tmux 部分的人

如果你更习惯 tmux 原生的 `C-b` 前缀键工作流，这套配置可能让你不太适应；但它的免前缀设计值得一试。

## 功能亮点

| 亮点 | 说明 |
|---|---|
| 🚀 **免前缀快捷键** | `Alt`+字母直接完成窗口/pane 切换、分屏、跳转，无需按前缀 |
| 🪟 **窗口一键直达** | `Alt+1~9` 直接跳到第 N 个窗口；`Alt+Shift+数字` 把 pane 合并到第 N 个窗口 |
| 🗺️ **方向键式导航** | `Alt+n/e/u/i` 一套键走遍 pane 导航/分屏/调整大小/复制模式 |
| 📊 **自绘状态栏** | 多 session 标签（含任务图标 🔔⏳❌）、右侧目标路径、pane 标题实时 starship 渲染 |
| 🤖 **AI agent 集成** | `Alt-S` 打开 agent palette，`C-s t/g/b` 管理线程/目标/阻塞，完成任务弹系统通知 |
| 💾 **会话持久化** | resurrect + continuum 每 5 分钟自动存档，`C-s C-r` 一键恢复 |
| 📋 **系统剪贴板** | `y` 复制进系统剪贴板，`Alt-V`/`Ctrl-Shift-V` 粘贴，与 macOS/Linux 剪贴板打通 |
| 🔄 **自动环境同步** | tmux hooks 驱动脚本自动刷新状态栏、记录 MRU pane、同步 agent 状态 |

## 目录结构

```
~/.config/tmux/
├── tmux.conf                 # 主配置（所有绑定、插件、钩子）
├── fzf_panes.tmux            # pane 模糊查找 / MRU 记录
├── starship-tmux.toml        # pane 标题栏 starship 配置
├── scripts/                  # 28 个辅助脚本（分屏、布局、会话管理、watch 等）
│   ├── pane_starship_title.sh   # pane 标题：starship 渲染 目录+git+venv
│   ├── open_shell_here.sh       # 在当前路径分屏/开窗口
│   ├── layout_builder.sh        # 一键构建左右/上下分屏布局
│   ├── watch_pane.sh            # 监视某个 pane 的 agent 运行
│   └── ...
└── tmux-status/              # 状态栏渲染脚本
    ├── left.sh                   # 左侧多 session 标签
    ├── right.sh                  # 右侧（委托给 agent-tracker）
    ├── window_task_icon.sh       # 窗口任务图标
    └── ...
```

## 依赖

**必装**

| 依赖 | 用途 | 安装 |
|---|---|---|
| `tmux` 3.6+（建议 3.7+） | 本体 | `brew install tmux` |
| `tpm` | 插件管理器 | `git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm` |
| `bash` | 几乎所有脚本 | macOS 自带 3.2，建议 `brew install bash` |
| `python3` | 会话管理/内存监控脚本 | macOS 自带 |
| `jq` | JSON 解析（状态栏/agent 脚本） | `brew install jq` |
| `fzf` | 模糊查找（切 pane、选目标） | `brew install fzf` |
| `starship` | pane 标题渲染 | `brew install starship` |

**自动安装（通过 TPM）**

| 插件 | 作用 |
|---|---|
| `tmux-resurrect` | 保存/恢复会话（`C-s C-s` 保存，`C-s C-r` 恢复） |
| `tmux-continuum` | 每 5 分钟自动保存 |
| `agent-tracker` | 任务追踪器（本配置刚需），TPM 克隆后自动编译 + 注册服务 |

> **agent-tracker 的编译需要 `go`，注册后台服务需要 `brew`。** 这两者缺失时它会被跳过（配置对它有完整容错），但会失去状态栏任务图标和通知功能。

## 安装（新机器零配置）

```bash
# 1. 安装 tmux 和 TPM
brew install tmux
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

# 2. 克隆本仓库到 ~/.config/tmux（无需任何 GitHub 密钥）
git clone https://github.com/BohnChen/tmux.git ~/.config/tmux

# 3. 启动 tmux
tmux

# 4. 安装所有插件（resurrect / continuum / agent-tracker）
#    在 tmux 里按：C-s 然后 M-F12
```

> `C-s` 是本配置的前缀键；TPM 的安装键被改成了 `M-F12`（`Option+F12`），因为默认的 `I` 被其它键占用了。
> agent-tracker 会在 TPM 安装后自动：拷贝到 `~/.config/agent-tracker` → 编译 → 注册 brew 服务。

**升级配置**：`git -C ~/.config/tmux pull`，然后 `tmux source ~/.config/tmux/tmux.conf`。

## 快捷键速查

### 前缀键：`C-s`

| 按键 | 功能 |
|---|---|
| `C-s C-c` | 新建 session |
| `C-s C-s` | 保存会话（resurrect） |
| `C-s C-r` | 恢复会话（resurrect） |
| `C-s t` | 重命名当前窗口的线程（agent-tracker） |
| `C-s g` | 设置目标（fzf 选择器，agent-tracker） |
| `C-s b` | 设置阻塞线程（agent-tracker） |
| `C-s P` | 切换系统通知开关 |
| `C-s .` | 重命名 session |
| `C-s ,` | 重命名窗口 |
| `C-s 1~9, 0` | 把当前窗口移动到第 N 个 session |
| `C-s W` | 选择窗口/会话（tree，带缩放） |
| `C-s S` / `C-s V` | 选择窗口并把 pane 移入（水平/垂直） |
| `C-s b` | 列出剪贴板缓冲区 |
| `C-s p` | 粘贴缓冲区 |
| `C-s l` / `C-s y` | 把当前 session 移到左边/右边 |
| `C-s >` / `C-s <` | 把当前 pane 向下/向上交换 |
| `C-s \|` | 交换两个 pane |
| `C-s Space` | 切换 pane 方向（左右 ↔ 上下） |
| `C-s I` / `N` / `U` / `E` | 一键构建 右/左/上/下 分屏布局 |
| `C-s C-g` | 切换 pane 同步输入 |

### 免前缀导航（无需按前缀）

| 按键 | 功能 |
|---|---|
| `Alt+1~9` | 直接跳到第 1~9 个窗口 |
| `Alt+n` / `e` / `u` / `i` | 选择 pane：左 / 下 / 上 / 右 |
| `Alt+N` / `E` / `U` / `I` | 调整 pane 大小：左 / 下 / 上 / 右（每次 3 格） |
| `Alt+l` / `Alt+y` | 上一个 / 下一个窗口 |
| `Alt+L` / `Alt+Y` | 在 session 内左移 / 右移窗口 |
| `Ctrl+p` / `Ctrl+n` | 上一个 / 下一个窗口（可连按） |
| `Alt+o` | 在当前路径新建窗口 |
| `Alt+Q` | 杀掉当前 pane |
| `Alt+f` | 最大化 / 还原 pane |
| `Alt+S` | 新建 session |
| `Alt+O` | 把 pane 拆成新窗口 |
| `Alt+a` | 聚焦左侧 pane（按位置） |
| `Alt+r` | 聚焦右下 pane |
| `Alt+g` | 聚焦右上 pane |
| `Alt+/` | 打开 scratch 窗口 |
| `Alt+b` | 切换「未读」标记 |
| `Alt+w` | 监视当前 pane 的 agent 运行 |
| `Alt+m` | 跳到最近完成通知的 pane |
| `Alt+M` | 跳回上次离开的 origin |
| `Alt-s` | 打开 agent palette（`display-popup`） |
| `Alt+Shift+1~9` | 把当前 pane 合并到第 N 个窗口 |
| `Ctrl+1~9` / `F1~F5` | 按序号切换 session |

### 分屏（在当前位置）

| 按键 | 功能 |
|---|---|
| `C-s u` | 上方分屏（新 shell） |
| `C-s e` | 下方分屏 |
| `C-s n` | 左侧分屏 |
| `C-s i` | 右侧分屏 |

> 分屏、导航、调整大小用的都是同一套 `n/e/u/i`（左/下/上/右），记忆成本很低。

### 复制模式（`Alt+v` 进入，vi 风格）

| 按键 | 功能 |
|---|---|
| `v` | 开始选择 |
| `Ctrl+v` | 矩形选择切换 |
| `n` / `i` / `u` / `e` | 光标 左 / 右 / 上 / 下 |
| `h` | 跳到下一个词尾 |
| `N` / `I` | 行首 / 行尾 |
| `U` / `E` | 上 / 下移动 5 行 |
| `Y` | 复制到行尾 |
| `y` | 复制到系统剪贴板并退出 |
| `Ctrl+u` / `Ctrl+e` | 上 / 下滚动 5 行 |

### 剪贴板

| 按键 | 功能 |
|---|---|
| `Ctrl+Shift+v` / `Alt+V` | 从系统剪贴板粘贴 |

## 状态栏说明

```
┌─ ~  via ⬢ v26.7.0 ❯ ─────────────── ① pane 标题（当前目录+git+venv）──
│
├─ ① ─ ② ─ ③  ← 状态栏
```

- **① pane 标题**：`pane-border-format` 实时渲染 `目录 + git分支 + git状态 + Python venv`（starship）
- **② 左侧多 session 标签**：每个 session 一个标签，当前高亮；带任务图标（`🔔` 待确认 / `⏳` 进行中 / `❌` 失败 / `❓` 提问中）
- **③ 右侧**：continuum 自动保存指示 + 当前 pane 的 goal/thread 路径

## 测试环境

- **macOS 14 / 15**（Apple Silicon，arm64），`tmux 3.5a`（Homebrew）
- macOS 自带 `zsh` 作为默认 shell（`set -g default-shell /bin/zsh`）
- 依赖版本：`jq 1.7+`、`fzf 0.5x+`、`starship 1.21+`、`go 1.25+`
- 原作者环境为 **Linux + i3**；本仓库保持跨平台兼容，但 macOS 是主要测试平台

## VENTUNO Q（Linux 板）适配说明（`ventuno-q` 分支）

本分支把配置适配到了 **Arduino VENTUNO Q**（Linux，Ubuntu，默认 shell 为 bash）：

- **默认 shell**：`set -g default-shell /bin/bash`；`open_shell_here.sh` / `new_session.sh` / `layout_builder.sh` 的 fallback 从 `/bin/zsh` 改为 `/bin/bash`
- **tmux 3.4 兼容**：`pane-scrollbars`（tmux ≥ 3.5）用 `if-shell` 版本判断，旧版自动跳过
- **agent-tracker 已移除**：板子无 `go`/`brew`，从插件列表、绑定、hooks、状态栏脚本中整体去除；`status` 回到单行；删除 `goal_pick_*`、`open_agent_palette`、`restore_agent_tracker_mapping`、`right.sh`/`session_task_icon`/`tracker_cache` 等死脚本
- **opencode 路径**：`restart_opencode_pane.sh` 增加 Linux 下的 `~/.opencode/bin/opencode` 匹配（原先只匹配 macOS Homebrew 路径）
- **插件**：仅保留 `tmux-resurrect` + `tmux-continuum`；TPM 安装后由 `TMUX_PLUGIN_MANAGER_PATH`（默认 `~/.config/tmux/plugins/`）管理
- **剪贴板**：`copy_to_clipboard.sh` / `paste_from_clipboard.sh` 已内置 Linux 回退（`wl-copy`/`xclip`/`xsel`），板子无 X/Wayland 时退化为 tmux 缓冲区
- **状态栏**：无 starship 时 `pane_starship_title.sh` 自动使用 fallback（`<cmd> — <dir>`）；右侧简化为时钟 + continuum 保存指示

> 注意：板子网络访问 GitHub HTTPS 受限，本机已配置 `git config --global url.git@github.com:.insteadOf https://github.com/`（含 `https://git::@github.com/`）使 TPM/git 走 SSH。

> 提示：macOS 上 `Alt/Option` 键默认不触发 `Alt+字母`，需要把终端（iTerm2/kitty）的 `Option` 键设置为 **`+Esc`**（iTerm2：Preferences → Keys → ⌥ 设为 Esc+）。

## 原作者致谢

本仓库的 tmux 配置、辅助脚本与状态栏脚本源自 **theniceboy** 的开源配置文件：

- **原作者**：[theniceboy](https://github.com/theniceboy)
- **原配置文件**：<https://github.com/theniceboy/.config>

theniceboy 的 `.config` 是一套完整的 Linux 桌面工作流（i3、zsh、vim、tmux 等），其中 `tmux` 部分（`.tmux.conf`、`tmux/`、`starship-tmux.toml`）被本仓库提取、整理并适配到 macOS。感谢原作者的开源分享。

## 常见问题

**Q：为什么前缀不是 `C-b`？**
原配置把 `C-b` 解绑，改成了 `C-s`，并把日常操作改为免前缀。`C-s` 在终端里默认是「冻结输出」（XOFF），tmux 捕获了它所以无冲突；但如果你的 shell 或远端有 XOFF 依赖，请注意。

**Q：agent-tracker 是什么？**
它是在 tmux 里跟踪 AI agent 任务进度的工具（原配置刚需）。TPM 会尝试自动编译安装；如果新机器没有 `go`/`brew`，它会被跳过，tmux 依然能正常用，只是状态栏没有任务图标。`ventuno-q` 分支已将其整体移除。手动安装见 [agent-tracker 仓库](https://github.com/BohnChen/agent-tracker)。

**Q：如何卸载？**
```bash
rm -rf ~/.config/tmux ~/.tmux/plugins ~/.config/agent-tracker
```

**Q：插件更新？**
在 tmux 里按 `C-s M-F12`（TPM 的 update 键被统一改成了 `M-F12`）。

---

<p align="center">
  Made with ❤️ for the tmux community · 配置源自 <a href="https://github.com/theniceboy/.config">theniceboy/.config</a>
</p>
