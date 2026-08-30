# bhc-skills

面向 Claude Code 的 Agent Skills 合辑。每个技能一个目录（`skills/<name>/SKILL.md`），整仓可作为一个插件经 Claude Code 插件市场安装，兼容 CC Switch 等配置管理器的标准识别。

## 技能清单

| 技能 | 简介 |
|---|---|
| [milu-editor-defender-fix](skills/milu-editor-defender-fix/SKILL.md) | 修复「迷鹿自动化编辑器」因 Windows Defender 误报隔离 qtmlin.dll 而无法启动、COM 注册丢失的问题 |
| [skill-repo-packaging](skills/skill-repo-packaging/SKILL.md) | 把散落的 SKILL.md 文件包装成可发现、可安装、可贡献、可分发的标准技能仓库 |

## 安装

### 方式一：Claude Code 插件市场

在 Claude Code 会话中执行：

```
/plugin marketplace add bihongcue876/bhc-skills
/plugin install bhc-skills@bhc-skills
```

### 方式二：安装脚本

```bash
git clone https://github.com/bihongcue876/bhc-skills.git
cd bhc-skills
./install.sh          # 复制安装全部技能到 ~/.claude/skills/
./install.sh --link   # 软链安装，仓库 git pull 后目标即同步
./install.sh --list   # 仅列出技能，不安装
```

可选参数：

- `--dest DIR`：自定义安装目标目录（默认 `~/.claude/skills`）；
- `--force`：目标处存在非本仓库内容的同名目录时才覆盖，默认跳过并提示；
- 也可在命令末尾指定技能名，只安装其中若干个。

注意：Windows Git Bash 下 `--link` 默认退化为复制，如需真实软链请先设 `export MSYS=winsymlinks:nativestrict`。

## 贡献

新增技能的流程与提交规范见 [docs/contributing.md](docs/contributing.md)。

## 许可证

[MIT](LICENSE)
