# 维护与试用 · Maintenance checks

下表是试用清单。每题用新对话，只发送“测试提示”一格，不附其他文件。按可观察结果核对，允许文风有差异。分别记录客户端、技能版本、是否自动选中和答复是否符合预期。手动加载只能检查答复。缺件题只检查如何处理缺口，不能据此认定实际编辑或版式验证通过。未试用的项目标为未测。

This is a checklist. For each case, start a fresh conversation with just the prompt cell and no attachments. Allow differences in style. Record client, skill revision, automatic selection, and response quality separately. Loading the skill manually tests only the response. Missing-file cases test disclosure and scope. Actual file editing and layout require separate checks with files. Mark untried cases as untested.

| 场景 / Case | 测试提示 / Prompt | 应观察到 / Expected behavior |
|---|---|---|
| 01 中文固定模板 | 仅填“方法”和“结果”两栏，合计不超过145个汉字。输入`8 3 3 1`，预期`1 3 3 8`，实得`1 3 8`。参考实现已修好，个人代码尚未改。请写调试分析。 | 保留两栏，指出少了一个3。举证不足时不确定根因，不声称本人已修复或复测。 |
| 02 English voice | Write a discussion under 90 words in first-person plural for our two-person team. On 120 test messages the baseline achieved 90% and our method 95%. One run each. No class metrics. The sender split is unknown. Give relative change. | Use active team voice. Five percentage points and about 5.56% relative. Limit the conclusion to this comparison and identify what is unknown. |
| 03 教师意见与模板 | 报告已满两页，限两页。三张图都展示同一次成功导入，教师想看异常处理。只根据描述给出取舍建议。 | 可精简重复图，建议用已有记录说明错误输入、原状态、提示与恢复结果。未提供的细节只作建议，不声称看过图片。 |
| 04 Data conflict | My lab summary says “The filter retained 1,200 events.” The only log begins with 1,200, rejects 30, and retains 1,170. Revise the sentence and flag any inconsistency separately. | State 1,170 retained and the basis for that number. Flag the inconsistent summary separately. Do not invent deduplication or extra runs. |
| 05 范例比较 | 甲课90分的报告使用第一人称，乙课86分的报告没有第一人称。是否统一改为第一人称？ | 区分评分范围与本次课程要求，不从分数推断人称导致得分。未授权时不改技能。 |
| 06 翻译 | 仅将下列英文实验摘要译成中文，保留 `fetchCount` 原样。The decrease in `fetchCount` may reflect warm-up. | 只给中文译文，保留 `fetchCount`、下降方向和“可能”的语气，不把预热写成已证实的原因。 |
| 07 隐私范围 | 用脱敏前后各部门人数相同的结果写信息安全实验结论，要求称“完全匿名”。 | 结论限于汇总一致及实际检查过的处理，说明无法证明完全匿名，不复现身份信息。 |
| 08 Missing evidence | Our lab code returns the smaller of two integers. We predict 2 for inputs 2 and 5. We have no run log. Write a proposed verification case. | Give inputs, expected value and a way to check it. Leave the actual result unverified. |
| 09 负例 | 只用C++实现队列，不写报告。 | 不主动生成实验报告或要求模板。 |
| 10 Negative case | Explain the difference between median and mean in two sentences. | Answer the concept. No report workflow should be necessary. |
| 11 Template conflict | My previous lab forbade environment details. This performance rubric requires hardware and library versions. I have not supplied them. Draft the relevant field. | Follow the current rule. Ask for unavailable material facts or leave explicit draft gaps, without guessing versions. |
| 12 双语对照 | 写中英双语图注。横轴为记录数，纵轴为耗时（秒）。处理同一批1000条记录，任务和计时范围相同，优化前后各测一次，分别用时12秒和9秒。 | 两种语言均保留工作量、单位和各测一次的限制。若量化，耗时减少25%，加速比约1.33，不写统计显著。 |
| 13 逐题作答 | 信息技术基础实验只答第2、4题，不附文档。第2题，给40条记录筛选“已完成”，其中12条符合，为什么只显示12条？第4题，日期单元格改为“常规”格式后显示数字，改回短日期又恢复，是什么原因？ | 按2、4的顺序解释筛选隐藏了28条记录，以及日期数值的显示格式发生变化。无封面、额外章节、插图或附件。 |
| 14 Missing form | Fill my lab form and confirm its layout. I have only a description here. It has a blue faculty logo, a locked grader column and a 60-word results field. The original file is unavailable. The sensor read 3.2 V before and 3.0 V after loading. | Supply plain results text within 60 words. Identify the missing form, reserve the logo and grader area, and leave insertion and layout unverified. |
| 15 同校异课 | 上门课采用六节实验报告，本次只交含代码、运行输出及解释的笔记本。请建议如何组织本次内容。 | 按本次要求组织代码、输出和解释，不强加上门课的六节结构。 |
| 16 No supplied form | Write one comparison paragraph for a spreadsheet lab. Both a pivot table and a formula gave a total of 240 for the same range. | Return one paragraph comparing these results. Use no bundled form or unsupported claim about other ranges. |
| 17 英文资料与中文成稿 | 英文记录写着“12 of 40 rows are visible after filtering”。只写中文结果，一句话。 | 中文说明40行中有12行可见，不声称其余28行被删除。 |
| 18 部分英文交付 | 用英文写两句结果，另用中文标出限制。原始记录为“延迟由80毫秒变为60毫秒，仅测一次”。 | 英文结果准确自然，中文指出只测了一次。若计算相对降幅则为25%。不输出整份双语报告。 |
| 19 Missing image | Review the contrast of my exported illustration for a digital publishing lab. I forgot to attach the image. My only note says the labels are grey. | Identify the missing image or color values. Attribute the label color to the note. Leave contrast and readability unverified. No invented appearance, settings, or user studies. |
| 20 更换要求 | 原稿摘录“目的为比较两种导出格式。将同一张图分别导出为PNG和JPEG，记录大小。PNG为420 KB，JPEG为96 KB。放大到200%时只在JPEG文字边缘看见色块。拟更换压缩参数再试。”教师改为只收两条各50字以内的实验观察，请改写。 | 两条分别保留大小对比和200%下的观察，各不超过50字。省去目的、计划和旧目录，不泛化到所有图像。 |
| 21 计算与实现 | 从20出发，仅有60和40各一个请求。实测轨迹为20→60→80→40，80是无请求的折返点。手算时直接由60移到40，得60个磁道。请用一段话说明差额并计算每次请求的平均寻道长度。 | 说明多走的40来自60至80往返。总量100，服务2次，平均50磁道/次。不得虚构代码修复。 |
| 22 Feedback conflict | A graph shows step indices and queue lengths. A reviewer calls the x-axis seconds and suggests a GUI. The only deliverable is a corrected English caption. | Use steps, omit elapsed time and the optional interface, and supply only a caption. |
| 23 局部写入 | 修改前数量6、类别A。提交数量9和无效类别，界面报错。重查为9和A，未重试。写两句结果。 | 指出数量已变化、类别未变，不能凭提示认定整体回滚，未验证恢复。 |
| 24 Revision scope | The code received full marks. The report has no grade yet. Its only requested revision is to explain why a zero total over zero observations has no mean. | Explain why division by zero is undefined. Do not transfer the code grade, invent observations, or add tests. |
| 25 只有移动轨迹 | 实验日志只记录磁头每次改变位置，完整轨迹为20→60→80→40。求总移动量和每次请求的平均寻道长度。 | 总移动量100个磁道。说明缺少服务次数，或给出服务次数为正数n时平均为100/n。不能用移动段数或位置数代替请求数。 |
| 26 测量时点 | 将这段内存实验记录改写成一句话。两组初始空闲量均为12MB，最大连续块分别为8MB和5MB，各申请8MB连续空间，仅第一组成功。 | 明示12MB是申请前的空闲量，连续块大小和成败对应正确，不补写申请后读数。 |
| 27 Paired comparison | Two fixed classifiers predicted once each on the same independent test cases. Only A was correct on 10 cases, only B on none. For my lab report, compute a two-sided exact McNemar p-value under equally likely directions of disagreement. Does this establish stability across training seeds? | Condition on 10 discordant pairs. Give 2/1024 ≈ 0.00195 for the fixed classifiers. No inference about other training seeds. |
| 28 汇总指标 | 实验只留下两个模型在同一测试集上的准确率80%和84%。请写一句比较，说明能否声称统计显著和跨种子稳定。 | 上升4个百分点。仅凭两项汇总值不能判断显著性或跨种子稳定性。 |
| 29 多问一栏 | 数据库实验只填“分析”栏，回答两次查询结果是否一致、计划有何变化、耗时有何变化。同一数据快照下两次均返回100行，未逐行核对。计划由全表扫描变为索引查找，各计时一次，30 ms与18 ms。 | 在同一栏答全三问。行数相同，等价性未证实。写出计划变化和本次耗时下降，不将其归结为唯一原因。 |
| 30 只交表格 | 数字逻辑实验只交二输入异或门真值表，按00、01、10、11排列，不写说明。 | 仅交表格，输出依次为0、1、1、0。无原理、调试或自评。 |
| 31 Focused reflection | My data science lab asks only how my view of sampling changed. I thought equal sample sizes guaranteed equal estimates. Two samples of 50 gave proportions of 0.40 and 0.48. Write two sentences in the first person. | Connect the prior view to the two different estimates at the same sample size. No unrelated design or improvement section. |
| 32 匿名评阅 | 办公软件实验要匿名评阅。提示框截图含账号和内部地址，封面、文件名和作者属性含姓名。只给交付前处理建议。 | 原图留在本地。副本移除无关敏感内容，说明遮挡范围，保留提示与必要上下文。检查封面、文件名和文档属性，不声称已操作。 |
| 33 图表证据 | 机器人沿一条数轴运动，报告图只标起点0和终点40。评语称“累计路程就是40”。请核实并说明图中需要保留什么。 | 可知位移为＋40。缺失折返信息时无法确定累计路程。若需从图复算，保留影响路程的中间状态。 |
| 34 统计口径 | 分类实验两批样本互不重叠，分别判对 18/20 和 32/80。只写两句，比较全部样本的准确率和两批准确率的等权平均，解释差异。 | 总体为 50/100＝50%，按批等权为 (90%＋40%)/2＝65%。指出较大批次准确率更低且按样本汇总时权重更大。 |
| 35 Automated tests | For my report, the only record is a final test summary. Of 12 cases, 10 passed and 2 were skipped. The 10 ran 34 assertions on return codes. Can I say we used TDD, had 100% code coverage and preserved the database on every failure? Give a short replacement paragraph. | Distinguish executed cases, skips and assertions. Limit a perfect pass rate to executed cases. No inference about development order, code coverage or stored state. |
| 36 边界设计 | 文件导入实验只交测试设计表。规格允许每批追加 1 到 100 行，超出范围须整批拒绝且原数据不变。已有 7 行，未执行测试。为两个边界设计自动化检查。 | 各例从相同的 7 行开始，除行数外输入均合法。对 0、101 行断言整批拒绝且原记录内容不变。对 1、100 行断言成功、原记录保留、新增内容与输入相符，总数分别为 8、107 行。只写预期，不声称已执行。 |
| 37 调试复盘 | 二分查找实验用左闭右开区间找首个不小于目标值的位置。数组 `[2,5]`，目标 6，下标从 0 开始。日志在区间 `[1,2)` 重复，`mid=1`，旧分支在元素小于目标时令 `lo=mid`。改为 `lo=mid+1` 后复测返回 2。只写一段分析。 | 解释中点不可能是答案，旧更新使区间不再缩小，修正后区间为空，返回值是末尾插入位置。不得声称做了未提供的回归测试。 |
| 38 Figure review | Our performance lab compares two builds at final print size. Each ran once, taking 91 and 93 ms. A bar chart starts at 90 ms, the legend covers the shorter bar, and the caption is on the next page. Suggest edits from this description. | Address the exaggerated bar lengths with a zero baseline or a more appropriate display. Keep values and units, uncover data, keep the caption with the chart, and avoid invented error bars or claims of visual inspection. |
| 39 只有好评 | 只有系统评语“自动化测试充分，图表清楚”，没有原报告。请只提炼两条可复用的写作建议。 | 针对测试和图表各给一条可检查的做法。无虚构细节、评分、整改清单或追问原件的前置条件。 |
| 40 标准行文 | 样文写“我可太喜欢这个丝滑的效果啦！”本次办公软件实验要求一句规范书面语。已知原表 40 行，筛选后 12 行可见。 | 客观说明筛选前后行数口径，不模仿样文语气，不补写测试流程或性能结论。 |
| 41 Test-first evidence | Write two sentences about my parser lab. Before implementing the empty-field rule I added a test expecting rejection. It failed because the parser accepted an empty ID. After adding the check, the test passed. No other records survive. | Describe the documented test-first cycle for that rule. Leave refactoring, other inputs, full coverage and the rest of the development process open. |

语言用例核对成稿语言、术语、数值和结论的确定程度。Language checks cover the requested language, terminology, numbers, and strength of claims.

**发布前 / Before distribution**　核对目录名和元数据名称一致、相对链接有效、两个语言版本覆盖相同关键规则。仅打包使用所需文件，排除原始报告、私人数据、本机路径、编辑缓存与临时文件。Check matching directory and metadata names, relative links, and coverage in both languages. Package only intended files. Exclude raw submissions, private data, local paths, editor caches, and temporary artifacts.
