# 贡献指南

## 目录约定

- 技能放在 `skills/<skill-name>/` 下，一个技能一个目录，目录名即技能标识，使用 kebab-case；
- 每个技能目录下有且仅有一个 `SKILL.md`，技能内容只在该文件中演进，包装文件（README、marketplace.json 等）不复述技能正文。

## SKILL.md 骨架要求

frontmatter 必填字段：

```yaml
---
name: skill-name
description: 做什么（内容范围）+ 何时用（触发条件），不超过 500 字符
---
```

- `name` 必须与目录名完全一致；
- `description` 必须同时包含「做什么」与「何时用」——这是 Agent 决定是否加载该技能的唯一线索；
- 超过 500 字符说明技能边界过宽，先拆分；
- 正文建议按「适用场景（含中止条件）→ 方法/步骤 → 验证清单 → 已知坑」组织，事实尽量区分稳定与易变，易变事实在正文中只写发现方法、不写死常量。

## 新增技能流程

1. 建目录 `skills/<skill-name>/` 并写入 `SKILL.md`；
2. 在 `README.md` 技能清单表加一行（链接 + 一句话简介）；
3. 若技能集合变化影响插件条目描述，同步更新 `.claude-plugin/marketplace.json` 中 `plugins[0].description` 的技能清单；
4. 运行 `./install.sh --list` 确认新技能可被识别（name 与目录一致才会列出）；
5. 提交。

## 提交信息格式

```
<type>(<scope>): <摘要>
```

- `type`：`feat`（新技能/新功能）、`fix`（修复）、`docs`（文档）、`refactor`（重构）、`chore`（包装与杂项）；
- `scope`：技能名，或 `packaging`（指壳文件）；
- 示例：`feat(milu-editor-defender-fix): 新增复发时处理指引`

## 发布新版

1. 核对 README 清单表与 `skills/` 目录一一对应、无占位符残留；
2. 递增 `.claude-plugin/marketplace.json` 与 `.claude-plugin/plugin.json` 中的 `version`；
3. `claude plugin validate .` 通过后推送。
