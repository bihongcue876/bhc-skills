# 从多份样本提炼写法 · Learning from reports

## 中文

### 收集与比较

1. 先读已有材料。建议补一组同题不同稿，最好附有原模板、教师批注和评分细则。只有一个片段也能评。可用样本说明单，允许略去未知字段。不要把未知分数当低分。
2. 用A、B等代号代替身份。记录课程、受众、任务、语言、材料是否完整、可复核的页段，以及成绩属于报告、代码还是项目。分清课程要求、教师批注、系统评语和评阅者推断。
3. 固定同一组评价问题再看分数。优先比较同一题目和同一量表。不同课程可以比较表达方法，但不按原始分数排优劣。有总分而无分项时，不推算某段扣了几分。
4. 逐项寻找证据。判定可用“有依据、部分支持、证据不足、不适用”，也可使用课程原量表。有原稿时标明证据位置与作用，需修订处给出最小改法。没有权重就做定性判断。片段中看不到的内容不能据此断言全文缺失。

| 观察面 | 可复核的问题 |
|---|---|
| 任务与模板 | 是否回答题目，必填格、图表与限制是否满足？ |
| 证据与正确性 | 数值和结论能否回到代码、实测或手算？分母、单位和对照是否一致？ |
| 推理 | 是否解释关键差异？是否把假设、结果和未来工作分开？ |
| 书面表达 | 主语、动作与比较对象是否明确？同一术语是否始终指同一概念？ |
| 图文与篇幅 | 图表是否能独立读懂？哪段信息重复，哪项证据仍缺？ |
| 适用范围 | 哪些经验依赖专业、作业、受众、语言或某位教师？ |

### 从评语到可维护的规则

有对应材料时，先将教师或系统评语与原句、图或记录对照，再决定是否采用。评语把步骤称为时间、把手算误差称为程序故障时，按可核实的材料纠正。保留具体的肯定意见，例如“分支条件能解释两组结果”。单次得分不能证明某个写法带来了多少分。

区分评阅对象和轮次。若需交代修改经过，可简述原问题、实际改动、同条件复查和仍有的限制。代码复评与报告评分分别记录。扩展功能只有在题目要求或用户明确采纳时才纳入当前任务。评语已肯定且证据充分的部分无需重测或重写。

**只有肯定评语时**，按用户的用途提炼做法。原稿可查时，指出哪项证据让读者能复核结论。只见评语时，把赞语转成后续写作可用的核对问题，不推断原稿细节、满分或具体开发过程。无需凑出缺点或整改项。

| 评语关注点 | 可用于下一篇报告的核对问题 |
|---|---|
| 概念与统计 | 两个容易混淆的量分别在数什么？改变分母或权重会怎样影响结论？ |
| 程序健壮性 | 哪条需求决定预期？哪个边界能暴露错误？自动化断言实际检查了什么？ |
| 调试复盘 | 根据原理，这一步应处于什么状态？哪条记录解释了偏差？复测支持什么判断？ |
| 图表与版式 | 在交付尺寸下，读者能否从正文找到对应图表，辨清标记并核对关键数值？ |

以上问题按课题选用。确有问题且需要改写时，给出位置、影响和同一事实下的改写对照。证据不足时收窄表述，补测建议与实测结果分开。

判断图表是否充分，先看读者需要从中核对什么。例如，沿数轴移动的两条完整轨迹 `0 → 20 → 40` 和 `0 → 50 → 40`，位移都是＋40，累计路程分别为40和60。只标起终点可核对位移。要从图上复算路程，就保留影响累计量的中间状态，如第二条轨迹的折返点50。若只问总量，可直接给出有记录支持的总数或算式，无需另画图。

用户要求整编时，提炼匿名规则，不把原报告、校徽、姓名、学号、教师身份、私有链接或可识别截图放入发布包。把可通用的步骤写入入口，行文和图表规范写入写作指南，专业证据写入学科指南，个别课程要求留在项目说明。单一评语先限定适用条件，遇到反例则缩小或移除规则。同步更新中英文，并加一个正例和一个不应适用的反例。用户没有授权持久修改时只返回提议。安装目录只读时交付新副本或补丁，说明是否已真正写入。

## English

### Collect and compare

1. Read supplied material first. A useful next pair is two drafts of one assignment with the original form, rubric, and marker comments. An excerpt suffices. The intake sheet is optional. Unknown grades carry no negative implication.
2. Replace identities with aliases. Record subject, reader, assignment, language, completeness, locatable evidence, and whether marks cover code, report, or project. Distinguish course requirements, instructor comments, automated feedback, and reviewer inferences.
3. Set comparison criteria before considering marks. Prefer the same task and scale. Compare editorial choices across courses without ranking raw grades. Do not infer point deductions from a total alone.
4. Look for evidence criterion by criterion. Use the supplied scale or qualitative judgments such as supported, partial, insufficient evidence, and inapplicable. When the draft is available, identify the evidence and its role. Suggest the smallest useful revision where needed. Absence from an excerpt cannot establish absence from the report.

| Dimension | Evidence question |
|---|---|
| Task and template | Does the report answer the question and satisfy required fields, figures, and limits? |
| Evidence and correctness | Can each consequential value be traced to code, a run, or a calculation? Do denominators, units, and conditions match? |
| Reasoning | Does the analysis explain the decisive difference and distinguish hypotheses, findings, and future work? |
| Academic prose | Are the actor, action, and comparator clear? Does each term retain the same meaning? |
| Figures and length | Can the figure stand alone? What repeats existing evidence, and what is missing? |
| Scope | Which lessons depend on the subject, task, audience, language, or marker? |

### Turn feedback into maintainable guidance

When supporting material is available, match each instructor or automated comment to the passage, figure, or record it concerns. Resolve misreadings against the evidence, such as a step index described as time or a calculation error attributed to the code. Retain specific strengths, such as a branch condition that explains both outcomes. A single score cannot isolate the benefit of an editorial choice.

Identify what was assessed and when. If a change history is relevant, summarize the issue, actual change, matched check, and remaining limitation. Track a code reassessment separately from the report grade. Include an extension in the current scope only when the brief requires it or the user adopts it. Reuse well-supported sections without repeating tests or rewriting them solely because feedback arrived.

**For positive feedback alone**, extract practices suited to the user’s purpose. With the draft, point to evidence readers can check. With only a comment, turn praise into questions for future work. Leave the original details, grade, and development history open. Omit unsupported criticism and unnecessary corrective tasks.

| Focus of praise | Questions for a future report |
|---|---|
| Concepts and statistics | What does each measure count? How would a different denominator or weighting affect the conclusion? |
| Program robustness | Which requirement defines the expectation? Which boundary could expose a fault? What did the automated assertions check? |
| Debugging | What state does the principle predict at this step? Which record explains the discrepancy? What does the retest support? |
| Figures and layout | At the delivered size, can readers follow a reference, distinguish marks, and check key values? |

Choose questions relevant to the assignment. For a documented problem that needs revision, give its location, effect, and a rewrite using the same facts. Narrow unsupported claims and keep proposed checks separate from observations.

Ask what the reader needs to verify. Two complete paths on a number line, `0 → 20 → 40` and `0 → 50 → 40`, both give a displacement of +40. Their distances are 40 and 60. Endpoints suffice to check displacement. To let readers recompute distance from a figure, retain intermediate states that affect the total, such as the turn at 50. If only a total is requested, a documented value or calculation can suffice without a figure.

For an authorized update, distill anonymous lessons. Keep original reports, logos, names, IDs, marker identities, private URLs, and identifiable captures out of distributable material. Put universal steps in the entry point, prose and figure conventions in the writing guides, domain evidence in the discipline guides, and local requirements in project notes. Scope a single comment narrowly. Narrow or remove a rule if counterexamples warrant it. Update both languages with one positive case and one exception. Otherwise return proposed changes only. When the installed directory is read-only, provide a revised copy or patch and state what was actually saved.
