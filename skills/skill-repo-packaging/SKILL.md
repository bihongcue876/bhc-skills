---
name: skill-repo-packaging
description: 技能仓库的包装架构与流程：把散落的 SKILL.md 文件变成可发现、可安装、可贡献、可分发的标准仓库。覆盖仓库目录约定、SKILL.md frontmatter 校验点、README/LICENSE/贡献指南的必答内容、Claude Code 插件清单（marketplace.json / plugin.json）填写、免配置安装脚本设计、以及「盘点 → 补壳 → 验证 → 发布」的完整流程。新建技能仓库、给裸技能仓库补配套、或往已包装仓库新增技能/发布新版时使用。
---

# 技能仓库包装

## 1. 定位

散落的技能文件有四个问题：不可发现（别人不知道有哪些技能）、不可安装（无安装路径）、不可贡献（无规范）、不可分发（无许可证与清单）。包装就是给 `skills/` 补一层「壳」，让这四件事各有一个文件负责：

| 问题 | 负责文件 |
|---|---|
| 不可发现 | `README.md`（技能清单 + 简介） |
| 不可安装 | `install.sh` + `.claude-plugin/`（两条安装路径） |
| 不可贡献 | `docs/contributing.md`（写作与提交流程） |
| 不可分发 | `LICENSE` + `.claude-plugin/marketplace.json` |

壳与肉严格分离：包装文件描述「仓库怎么用」，不描述「技能讲了什么」——技能内容只在 `skills/*/SKILL.md` 里演进。

## 2. 目标形态

```
├── .claude-plugin/
│   ├── marketplace.json    # 市场清单：仓库级元数据 + plugins 数组
│   └── plugin.json         # 插件元数据（source 指向本仓库时必需）
├── docs/
│   └── contributing.md     # 贡献指南
├── skills/
│   └── <skill-name>/
│       └── SKILL.md        # 一个技能一个目录，目录名即标识
├── LICENSE                 # 许可证全文
├── README.md               # 定位、技能清单、安装方式
└── install.sh              # 免配置安装脚本
```

## 3. 入仓校验（对技能本身）

包装前逐项核对，不合规先修技能：

- [ ] 每个技能目录下有且仅有一个 `SKILL.md`；
- [ ] frontmatter 的 `name` 与目录名完全一致（kebab-case）；
- [ ] `description` 同时包含「做什么」（内容范围）与「何时用」（触发条件）——这是 Agent 决定是否加载的唯一线索；
- [ ] description 不超过 500 字符，超出说明边界过宽，先拆分。

## 4. 壳文件要求

### README.md

必答三个问题：

1. 这是什么：仓库定位一两句；
2. 有哪些技能：清单表，每个技能一行（链接 + 一句话简介），与 `skills/` 目录一一对应；
3. 怎么装：至少两条路径——插件市场命令、安装脚本（或手动复制），命令可复制即用。

### LICENSE

- 选定一种许可证后放**全文**，不放假链接或空文件；
- 拼写自检：文件名是 `LICENSE`，不是 `LISENCE`（高频笔误）。

### docs/contributing.md

- 目录结构约定（新技能放哪、怎么命名）；
- frontmatter 与正文骨架要求；
- 新增技能的同步流程（见 §6 流程第 5 步，指南里必须写同样的步骤）；
- 提交信息格式。

### .claude-plugin/（Claude Code 插件市场）

- `marketplace.json`：`name`（kebab-case）、`owner`、`plugins[]` 数组；每个插件条目含 `name` / `description` / `source` / `category` / `version`；
- `source` 是相对仓库根的路径；整仓作为单插件时取 `"./"`，同时在 `.claude-plugin/` 下放 `plugin.json`（`name` 须与插件条目一致）；
- 也可按技能拆成多个插件条目，`source` 指向各技能目录——取舍标准：用户是否需要按技能单独安装；
- **易变事实**：marketplace schema 随 Claude Code 版本演进，字段格式以官方文档为准，禁止凭记忆写完不核对；曾有版本要求 `source` 为对象格式（`{"source": "local", "path": "./..."}`），报「Invalid schema」时先查版本差异。

### install.sh

设计不变量：

1. **自身定位**：以 `BASH_SOURCE` 推导仓库根，不依赖当前工作目录，clone 到任意位置可直接运行；
2. **幂等替换**：目标目录存在且为同名技能旧版 → 安全替换；存在但非本仓库内容 → 跳过并提示，仅 `--force` 才覆盖（不得静默删除用户自建目录）；
3. **必备参数**：`--link`（软链安装，仓库更新即同步）、`--dest DIR`（自定义目标）、`--list`（仅列出，不安装）；
4. **元数据来源**：技能名从 SKILL.md frontmatter 读取，不从文件名猜测。

## 5. 流程（盘点 → 补壳 → 验证 → 发布）

1. **盘点**：列出 `skills/` 下全部技能，跑 §3 入仓校验；
2. **补壳**：按 §4 逐个补齐缺失文件；`marketplace.json` 的技能数、README 清单表与实际目录数核对一致；
3. **验证**：`./install.sh --list` 确认全部技能可被识别，`--dest` 到临时目录实测安装与重复安装（幂等）；
4. **填真值**：发布前把所有占位符替换为真实值——README 安装命令里的仓库地址、marketplace/plugin 里的 owner 与 author；
5. **新增技能时**（已包装仓库的增量流程）：建目录写 SKILL.md → README 清单表加一行 → marketplace 描述中的技能清单同步 → `--list` 验证。

## 6. 禁区

- 发布带占位符（`<仓库地址>`、`maintainers` 之类）的 README 或清单；
- 无 LICENSE 或 LICENSE 为空文件；
- frontmatter `name` 与目录名不一致即入仓；
- install.sh 使用绝对路径定位仓库，或无确认地 `rm -rf` 非本仓库内容；
- marketplace.json 写完不验证 JSON 合法性与 schema 现行格式；
- 壳文件里复述技能正文内容，造成两处维护同一知识。

## 7. 自检清单（发布前逐项核对）

- [ ] 每个 SKILL.md 的 name 与目录一致、description 含「做什么 + 何时用」？
- [ ] README 清单表与 `skills/` 目录一一对应、无缺漏无多余？
- [ ] 安装命令可直接复制执行，无占位符？
- [ ] LICENSE 存在、拼写正确、为全文？
- [ ] contributing.md 写了与 §5 第 5 步一致的新增技能流程？
- [ ] marketplace.json 通过 JSON 解析、字段格式对照过当前版官方文档？
- [ ] install.sh 在干净目录实测通过，重复安装幂等？
- [ ] 壳文件中无技能正文的复述内容？
