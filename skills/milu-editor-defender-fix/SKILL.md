---
name: milu-editor-defender-fix
description: 修复「迷鹿自动化编辑器」（Limbus Company 图像界面自动化工具）因 Windows Defender 误报隔离其核心 COM 组件 qtmlin.dll 并连带清除 COM 注册，导致启动弹窗「软件启动加载失败」或运行报 COMError -2147319779（库没有注册）的问题。当用户报告该软件无法启动、曾出现杀软拦截/隔离记录时使用。本流程不预设安装路径、ThreatID 与 GUID，全部由检测记录现场发现；涵盖诊断、误报确认、排除、文件恢复、重注册、安全中心放行的完整步骤，并标明哪些环节必须由用户手动完成。
---

# 迷鹿自动化编辑器之 Defender 误报修复（特化流程）

## 适用场景与中止条件
满足任一条即适用本技能：
- 程序启动弹窗「软件启动加载失败，可以尝试用管理员运行，如果有杀毒软件可以添加信任」
- 运行报 `_ctypes.COMError: (-2147319779, '库没有注册')`（TYPE_E_LIBNOTREGISTERED）
- 窗口标题为「错误提示」或「Unhandled exception in script」

**中止条件**（不适用本技能，另寻原因）：
- `Get-MpThreatDetection` 查不到任何相关检测记录 → 优先排查缺依赖、运行库、路径权限
- 步骤 2 无法确认是误报 → 停止，不得放行任何威胁

## 原因（为什么会坏）
该软件是未签名 PyInstaller 打包的 Python 3.8 程序（PyQt5 界面 + win32com/comtypes 做窗口自动化），其核心 COM 组件 `qtmlin.dll`（ProgID `lw.lwsoft3`，32 位）会被 Defender 云查杀误判为木马（典型名 Tiggre!rfn，以实际记录为准）。清理时**同时删除 DLL 文件和它注册的三组 COM 表项**（CLSID / Interface / TypeLib）。云定义更新后会在数天到两周内复发——软件架构不变时本流程可无限重复。

## 事实分层（执行前先建立认知）
| 类别 | 内容 | 处理方式 |
|---|---|---|
| 稳定事实（架构绑定） | 目标 DLL 名 `qtmlin.dll`；32 位需 SysWOW64 的 regsvr32；ProgID `lw.lwsoft3`；软件目录内存在第二份副本（常在 `PyQt5\Qt5\plugins\platforms\` 下）可作恢复源；被杀时文件与 COM 注册一起被清 | 按本文件执行 |
| 易变事实（禁止依赖记忆） | 软件安装路径、被删文件的绝对路径、三组 GUID、ThreatID、文件哈希与大小 | **每次由步骤 1 的发现命令获取**；若记录显示其他文件被删，以记录为准 |

## 修复流程（模拟实际成功案例的顺序）

### 1. 诊断与发现（一切常量以发现为准）
- `Get-MpThreatDetection` 取最近数条记录：记下实际 ThreatID，`Resources` 字段列出全部被清理资源（`file:` / `clsid:` / `interface:` / `regkey: typelib:`）——**三组 GUID 的注册表路径直接从此抄写**
- `Get-ChildItem <软件目录> -Recurse -Filter qtmlin.dll`：找到两份即有一份可作恢复源
- 按发现的路径逐项 `Test-Path`：DLL 是否还在、三组注册表键（32 位组件在 `WOW6432Node` 视图下）是否存在

### 2. 确认误报（安全闸，不可跳过）
- `Get-FileHash` 比对两份 qtmlin.dll 的 SHA256 应一致（同源副本）
- 有条件时提交 VirusTotal，确认多数引擎 clean 或属已知误报家族
- 无法确认时停止并向用户说明风险；**用户知悉风险并明确授权放行的，可继续**（在对话中留有用户确认记录）

### 3. 添加排除（提权；必须先于恢复文件，避免恢复后立刻被再删）
- `Add-MpPreference -ExclusionPath <软件目录>`
- `Add-MpPreference -ExclusionProcess` 加入主程序 `迷鹿自动化编辑器.exe` 与 `main.pyd`

### 4. 恢复文件
从恢复源复制 qtmlin.dll 回被删时的原位（以步骤 1 发现的 `file:` 路径为准）。

### 5. 重注册 COM（提权）
- 32 位组件必须用 32 位注册器：`C:\Windows\SysWOW64\regsvr32.exe /s <DLL路径>`
- 注册会自动重建 CLSID / Interface / TypeLib 三组表项，无需手写
- regsvr32 无 exit 码输出 ≠ 失败，以注册表实际状态为准

### 6. 若实时防护持续删除（特征：文件复制后数秒内消失）
**已证实无效，不要尝试**：
- `Add-MpPreference -ThreatIDDefaultAction_*` 对云检测不生效
- 命令行关闭实时防护/行为监控会被篡改保护（Tamper Protection）锁死

**唯一可靠路径（必须交接给用户手动操作，AI 给出指引并等待确认）**：
1. Windows 安全中心 → 病毒和威胁防护 → 保护历史记录
2. 找到对应威胁记录 → 操作 → **允许在设备上**
3. 用户确认后，AI 重做步骤 4、5

### 7. 验证清单
- [ ] DLL 存在于原位，且启动程序后仍未消失
- [ ] 三组 GUID 注册表键 `Test-Path` 全 True
- [ ] 程序可启动，主窗口标题含「迷鹿自动化编辑器」+ 版本号（而非「错误提示」/「Unhandled exception」）
- 注意：提权脚本内 `Test-Path` 注册表可能滞后显示 False，脚本结束数秒后在外部会话复查

## 已知坑（执行前必读）
- **中文路径 + Windows PowerShell 5.1**：`-File` 运行 UTF-8 无 BOM 脚本会按 ANSI 误读中文路径 → 用 `-EncodedCommand`（UTF-16LE 的 base64）传脚本，或写脚本时 `Set-Content -Encoding Default`（GBK）
- 复发时排除项通常仍在，直接从步骤 1 诊断、步骤 4 重跑，不必重复加排除
- 长效方案：向 VirusTotal/微软提交误报申诉，或等作者更新版本（改特征码）
