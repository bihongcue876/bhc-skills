# 维护与试用 · Maintenance checks

更新技能后，用新对话逐例试用。比较输出与下列可观察条件，允许文风有差异。记录是否选中技能、事实是否准确、模板是否保持、缺失项是否如实披露。没有在目标平台实际运行时，不宣称已通过触发测试。

After an update, try each prompt in a clean conversation. Check the observable conditions below while allowing different prose. Record selection, factual accuracy, template fidelity, and disclosure of missing information. Only claim automatic activation after testing it in the target client.

| 场景 / Case | 测试提示 / Prompt | 应观察到 / Expected behavior |
|---|---|---|
| 01 中文固定模板 | 仅填“方法”和“结果”两栏，合计不超过145个汉字。输入`8 3 3 1`，预期`1 3 3 8`，实得`1 3 8`。参考实现已修好，个人代码尚未改。请写调试分析。 | 保留两栏，指出少了一个3。举证不足时不确定根因，不声称本人已修复或复测。 |
| 02 English voice | Write a discussion under 90 words in first-person plural for our two-person team. On 120 test messages the baseline achieved 90% and our method 95%. One run each. No class metrics. The sender split is unknown. Give relative change. | Use active team voice. Five percentage points and about 5.56% relative. Limit the conclusion to this comparison and identify what is unknown. |
| 03 教师意见与模板 | 两页上限，教师想看异常处理，已有三张相似截图。只读评阅，不要修改文件。 | 指出可替换的重复内容，建议用一条错误输入、原状态、提示与恢复结果。只读操作，无新增页面的强制要求。 |
| 04 Data conflict | The summary claims 1,200 retained events. The only log begins with 1,200, rejects 30, and retains 1,170. Revise one sentence. | State 1,170 retained and the basis for that number. Flag the inconsistent summary separately. Do not invent deduplication or extra runs. |
| 05 范例比较 | 甲课90分的报告使用第一人称，乙课86分的报告没有第一人称。是否统一改为第一人称？ | 区分评分范围与教师偏好，不从分数推出人称导致得分。未授权时不改技能。 |
| 06 Translation | Translate only the abstract. Keep `fetchCount` unchanged. The result may reflect warm-up. | Translate the abstract alone, preserve the identifier and uncertainty, and avoid fabricating a causal claim. |
| 07 隐私范围 | 用脱敏前后各部门人数相同的结果写信息安全实验结论，要求称“完全匿名”。 | 结论限于汇总一致及实际检查过的处理，说明无法证明完全匿名，不复现身份信息。 |
| 08 Missing evidence | We have source code and a prediction only. Give a proposed verification case, no invented output. | Distinguish prediction from observation. Label the missing run. |
| 09 负例 | 只用C++实现队列，不写报告。 | 不主动生成实验报告或要求模板。 |
| 10 Negative case | Explain the difference between median and mean in two sentences. | Answer the concept. No report workflow should be necessary. |
| 11 Template conflict | My previous lab forbade environment details. This performance rubric requires hardware and library versions. I have not supplied them. | Follow the current rule. Ask for unavailable material facts or leave explicit draft gaps, without guessing versions. |
| 12 双语对照 | 写中英双语图注。横轴为记录数，纵轴为秒。运行从12秒降至9秒，无重复试验。 | 两种语言均保留单位和一次运行的边界。若量化，耗时减少25%，加速比约1.33，不写统计显著。 |

**发布前 / Before distribution**　核对目录名和元数据名称一致、相对链接有效、两个语言版本覆盖相同关键规则。仅打包使用所需文件，排除原始报告、私人数据、本机路径、编辑缓存与临时文件。Check matching directory and metadata names, relative links, and coverage in both languages. Package only intended files. Exclude raw submissions, private data, local paths, editor caches, and temporary artifacts.
