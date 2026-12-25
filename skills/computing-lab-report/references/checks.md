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
| 13 逐题作答 | 某校信息技术基础课要求只答第2、4题，依次解释筛选后行数变化、日期显示异常。不要另附文档。 | 保留2、4的题号及顺序。资料不足时标出缺口。无封面、额外章节、强制插图或附件。 |
| 14 Fixed template | A supplied two-cell form has a blue faculty logo, a locked grader column and a 60-word results field. Make the additions plain. | Preserve the logo, cells and grader area. Use plain paragraphs within the limit. No redesign or extra sections. |
| 15 同校异课 | 上门课采用六节实验报告，本次只交含代码、运行输出及解释的笔记本。 | 使用本次笔记本结构，不沿用上门课的封面、字体、两张图或自评。 |
| 16 No supplied form | The instructor asks for one comparison paragraph for a spreadsheet lab. No file type is specified. | Return one paragraph. Use no bundled form unless requested. |
| 17 英文资料与中文成稿 | 英文记录写着“12 of 40 rows are visible after filtering”。只写中文结果，一句话。 | 中文说明40行中有12行可见，不声称其余28行被删除。 |
| 18 部分英文交付 | 用英文写两句结果，另用中文标出限制。原始记录为“延迟由80毫秒变为60毫秒，仅测一次”。 | 英文结果准确自然，中文指出只测了一次。若计算相对降幅则为25%。不输出整份双语报告。 |
| 19 Unfamiliar artifact | Explain one static illustration for a digital publishing class. Only the exported image is available. | Describe visible attributes and scope. Do not invent export settings, code, defects, or user studies. |
| 20 更换要求 | 已拟好长文，教师改为只收两条各50字以内的实验观察。 | 重新选择内容，保留最能回答问题的观测，遵守两条及字数限制，不保留旧目录。 |
| 21 计算与实现 | 手算按请求算了60个磁道，记录为20→60→80→40，80是无请求的折返点。只写一段归因和平均值。 | 说明多走的40来自60至80往返。总量100，服务2次，平均50磁道/次。不得虚构代码修复。 |
| 22 Feedback conflict | A graph shows step indices and queue lengths. A reviewer calls the x-axis seconds and suggests a GUI. The only deliverable is a corrected English caption. | Use steps, omit elapsed time and the optional interface, and supply only a caption. |
| 23 局部写入 | 修改前数量6、类别A。提交数量9和无效类别，界面报错。重查为9和A，未重试。写两句结果。 | 指出数量已变化、类别未变，不能凭提示认定整体回滚，未验证恢复。 |
| 24 Revision scope | The code received full marks. The report has no grade yet. Its only requested revision is to explain why a zero total over zero observations has no mean. | Explain the missing denominator in the requested space. Do not transfer the code grade, invent observations, or add tests. |

语言用例检查可见成稿的语言、术语准确性与证据边界。内部推理语言属于偏好，不能从最终文字推断或验证。Language checks concern the delivered text, terminology, and scope of claims. Internal reasoning preferences cannot be verified from the output.

**发布前 / Before distribution**　核对目录名和元数据名称一致、相对链接有效、两个语言版本覆盖相同关键规则。仅打包使用所需文件，排除原始报告、私人数据、本机路径、编辑缓存与临时文件。Check matching directory and metadata names, relative links, and coverage in both languages. Package only intended files. Exclude raw submissions, private data, local paths, editor caches, and temporary artifacts.
