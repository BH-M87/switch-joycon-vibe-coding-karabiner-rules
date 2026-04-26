# switch-joycon-vibe-coding-karabiner-rules

[English](./README.md) | 简体中文

这个项目的目标，是把 Nintendo Switch 的 Joy-Con 变成一个适合 Agent 编程场景的轻量控制器，用来代替电脑上一部分高频操作。

它通过 Karabiner-Elements 把 Joy-Con 的按键映射成常用键盘快捷键，让你在使用 Claude Code 或其他 Agent 编程工具时，更方便地切换会话、输入指令和执行常见控制操作。

## 这个项目适合做什么

它主要面向 Agent 辅助编程工作流，适合下面这些场景：

- 在多个不同的 Claude Code 会话之间快速切换
- 配合语音输入法，更快把你的想法转成 Agent 能理解的指令
- 把一些高频操作放到 Joy-Con 上，减少频繁伸手回键盘的次数

## 当前覆盖的常用操作

这套映射目前重点覆盖了几类在 Agent 编程时经常会用到的按键：

- `enter`
- `escape`
- `delete_or_backspace`
- `cmd+enter`
- `ctrl+c`
- `cmd+c`
- `cmd+v`

## 目录结构

- `src/json/joycon.json`：可编辑的规则源文件
- `dist/joycon.json`：可直接导入的 Karabiner 规则文件
- `scripts/install.sh`：将规则安装到本机 Karabiner complex modifications 目录的脚本
- `assets/screenshots/`：用于 GitHub README 展示的截图目录

## 安装方式

```bash
./scripts/install.sh
```

安装后打开：

`Karabiner-Elements > Complex Modifications > Add rule`

找到标题为 `Switch Joycon Vibe Coding Karabiner Rules` 的规则集，然后启用 `Joycon`。

## 安装流程截图

### 1. 运行安装脚本

这一步会把本地规则文件复制到 Karabiner 的 `complex_modifications` 目录里。

![运行安装脚本](./assets/screenshots/01-run_script.png)

### 2. 导入并启用规则

打开 `Karabiner-Elements > Complex Modifications > Add rule`，找到 `Switch Joycon Vibe Coding Karabiner Rules`，然后启用 `Joycon`。

![导入并启用规则](./assets/screenshots/02-add_rule_and_enable.png)

### 3. 确认规则已经启用

启用之后，`Joycon` 会出现在当前生效的 Complex Modifications 列表中。

![确认 Joycon 规则已启用](./assets/screenshots/03_added.png)

### 4. 查看或编辑规则内容

如果需要，也可以直接在 Karabiner 的编辑视图里查看导入后的 JSON 内容。

![查看导入后的 Joycon 规则内容](./assets/screenshots/04-result.png)

## 当前按键映射

- `button11` -> `cmd+tab`
- `dpad_left` -> `cmd+ctrl+[`
- `dpad_right` -> `cmd+ctrl+]`
- `dpad_down` -> `cmd+shift+[`
- `dpad_up` -> `cmd+shift+]`
- `button5` -> `cmd+c`
- `button6` -> `cmd+v`
- `button9` -> `delete_or_backspace`
- `button16` -> `right_option`
- `button14` -> `cmd+grave_accent_and_tilde`
- `button2` -> `cmd+enter`
- `button1` -> `ctrl+c`
- `button3` -> `escape`
- `button4` -> `enter`
- `button12` -> `right_option+right_shift`
- `button15` -> `right_option+spacebar`

## 说明

如果你后续要新增规则，推荐优先修改 `src/json/joycon.json`，确认无误后再同步到 `dist/joycon.json`。这样仓库会更容易维护，也更适合后续继续扩展更多手柄映射。
