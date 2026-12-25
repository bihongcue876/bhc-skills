# 从薄弱表述到有依据的分析 · Worked revisions

以下均为自拟教学例子。示例中的故障、数值和经历不能代入其他人的报告。每例只展示一种可选写法。All cases are illustrative. Do not transfer their measurements, failures, or personal experiences to another report. Adapt the reasoning to the available evidence.

## A. 调试问题 · Debugging

**原句 / Weak**　程序有时运行错误，调试多次后已经解决。 / The program sometimes failed, but several rounds of debugging fixed it.

**改写**　请求队列为`18 18 31`时，输出只包含两次访问。检查发现，按值删除会同时移除两个18。改为按迭代器删除一项后，同一输入的访问顺序为`18 → 18 → 31`，第二次访问的移动量为0。遗漏重复请求不会改变这组数据的移动总量，因此复测还应核对请求数。

**Revision**　The queue `18 18 31` produced only two visits. Erasing by value removed both occurrences of 18. After the code erased a single entry by iterator, the same input produced `18 → 18 → 31`. The second visit required no movement. Because the missing visit left total travel unchanged, the retest should also check the request count.

**为何成立 / Why it works**　相同输入、前后结果和已证实的机制共同支持修正。只有最终输出时，保留重复请求的验证，删去未经证实的调试史。 / The matched runs and the verified mechanism support the diagnosis. With only the final output, describe the duplicate check and omit the unobserved debugging history.

## B. 程序反馈与状态 · Recovery after invalid input

**原句 / Weak**　系统能够处理各种异常，健壮性良好。 / The system handles all errors robustly.

**改写**　导入前已有18条记录。缺少日期的第19行被拒绝，程序显示“日期不能为空”。重新查询仍为18条。补齐日期并重试后，记录数增至19条。本次验证覆盖缺失日期和更正后重试。

**Revision**　The table contained 18 records before the import. The application rejected row 19 with the message “日期不能为空” (date required). A fresh query still returned 18 records. After the date was supplied, a retry brought the count to 19. This check covered a missing date and recovery after correction.

**取舍 / Editorial choice**　只见报错截图时，可写“界面提示缺少日期，保存状态尚未核对”。 / With only a screenshot, write “The interface reported a missing date. Persistence was not verified.”

## C. 数值与因果边界 · Measurement and attribution

**原句 / Weak**　增加线程显著提升了效率。 / Extra threads significantly improved performance.

**改写**　对同一批文件执行相同处理，单线程三次用时为11、12、14秒，四线程为7、8、10秒。中位数由12秒降至8秒，按中位数计算的加速比为1.50。三次计时不足以判断其他负载下的加速比。

**Revision**　On the same batch of files, three single-thread runs took 11, 12, and 14 s. Four threads took 7, 8, and 10 s. Median runtime fell from 12 to 8 s, a 1.50× speedup based on the medians. The measurements cover only this workload.

**压缩版 / Short form**　同一负载下，单线程和四线程各运行三次，中位用时分别为12秒和8秒。 / Across three runs per configuration on this workload, median runtime was 12 s with one thread and 8 s with four.

## D. 模型评价 · Model evaluation

**原句 / Weak**　准确率达到96%，说明模型能识别罕见类别。 / At 96% accuracy the model detects the rare class well.

**改写**　测试集含100条记录，其中4条属于少数类。模型将全部记录预测为多数类，准确率为96%，但少数类召回率为0/4。若任务目标是发现少数类，单看准确率会掩盖全部漏判。

**Revision**　Four of the 100 test records belonged to the minority class. Predicting the majority class for every record yielded 96% accuracy and detected none of the four minority cases. Accuracy alone obscured all four misses.

**取舍 / Editorial choice**　只知道准确率时，不反推类别分布。优先询问真实类别计数或混淆矩阵。 / Accuracy alone does not identify class counts. Ask for the evaluation counts or confusion matrix when that distinction matters.

## E. 聚合对账 · Data reconciliation

**原句 / Weak**　清洗后数据质量更高。 / Cleaning improved the quality of the data.

**改写**　原始表有1,000行。先隔离12行缺少编号的记录，再从剩余988行中去掉8行重复记录，最终保留980行。计数能够对账，但尚未核实保留记录中的日期是否准确。

**Revision**　Of 1,000 input rows, 12 lacked an identifier and were set aside. Removing eight duplicates from the remaining 988 left 980 rows. The counts reconcile. Date accuracy in the retained records remains unverified.

**取舍 / Editorial choice**　分批剔除时写清第二次统计的分母，两组重叠时不能直接相减。 / Give the denominator at each stage. Overlapping rejection sets require an overlap adjustment.

## F. 隐私与结论范围 · Privacy and scope

**原句 / Weak**　删除了个人信息，数据已经完全匿名。 / All personal information was removed and the data is anonymous.

**改写**　导出表已移除姓名和电话两列，按部门汇总的记录数与导出前一致。该核对仅覆盖指定列及部门计数，尚未评估其他属性组合带来的识别风险。

**Revision**　The export excluded the name and phone columns. Department totals matched the source. The check covered those columns and counts. It did not assess identification risk from combinations of other attributes.

## G. 一幅图该说明什么 · What a figure should explain

**条件 / Conditions**　总容量100个单位。申请20个连续单位，随后释放该段。 / A 100-unit space receives and then releases a contiguous 20-unit allocation.

```text
            0                 40        60                 100
before      |    A  40         |          free  60          |
allocate    |    A  40         |  B  20  |     free  40     |
release     |    A  40         |          free  60          |
```

**图注 / Caption**　分配与回收前后的连续空间。区间采用左闭右开记法。B占用`[40,60)`，释放后与相邻的`[60,100)`合并为`[40,100)`。 / Contiguous space before allocation and after release. Intervals are half-open. Releasing B joins `[40,60)` and `[60,100)` into `[40,100)`.

这是示意草图。成图时按统一比例绘制，配合真实运行记录，正文只解释为什么能合并。 / This is a sketch. Use one scale in the final figure, anchor it to actual observations, and reserve the prose for why the merge is valid.

## H. 手算与记录不符 · Reconciling a calculation with a trace

**题设 / Given**　磁头从40向大号移动，记录为`40 → 70 → 10`和`40 → 70 → 90 → 10`。只有70和10处有请求，手算两条路径均为90。 / The head starts at 40 and moves toward higher numbers. The traces are `40 → 70 → 10` and `40 → 70 → 90 → 10`. Only tracks 70 and 10 have requests. A hand calculation gave 90 for both paths.

**改写**　两种方法先服务70，再服务10。LOOK在70折返，移动30＋60＝90个磁道。SCAN还需服务反方向的请求，先从70移至端点90，再回到10，共移动30＋20＋80＝130个磁道。手算漏计了70到90之间的往返路程。端点没有请求，故SCAN的平均寻道长度为130÷2＝65磁道/次。

**Revision**　Both methods serve track 70 before track 10. LOOK reverses at 70 and travels 30 + 60 = 90 tracks. With a request pending in the opposite direction, SCAN continues to the endpoint at 90 before returning to 10. It travels 30 + 20 + 80 = 130 tracks. The hand calculation omitted the round trip between 70 and 90. No request was served at the endpoint, so SCAN averages 130 / 2 = 65 tracks per request.

**适用边界 / Scope**　若仅将端点改为70，按规则推算两者应均为90。没有复测记录时保留“应”。只见两个总量时，不能写成观察过折返点或修复过程序。 / Moving the endpoint to 70 predicts 90 tracks for both methods. Keep this as a prediction until a run confirms it. Two totals alone establish neither an observed turn nor a code fix.

## I. 评语与原始证据冲突 · Checking a reviewer’s interpretation

**材料 / Given**　数据库练习中，连接前有12张订单，关联明细后返回15行，订单号去重后为12个。评语称“新增3张订单”，另建议制作看板。题目只问行数为何改变。 / A database task starts with 12 orders. A join with line items returns 15 rows containing 12 distinct order IDs. Feedback claims that three orders were created and suggests a dashboard. The question asks only why the row count changed.

**改写**　关联明细后，同一订单号可对应多行。结果中的15行只含12个不同订单号，多出的3行反映了重复出现的订单号，不能据此认定新增了订单。

**Revision**　An order can match several line items. The 15 joined rows contain 12 distinct order IDs. The three additional rows reflect repeated IDs and provide no evidence that new orders were created.

**取舍 / Scope**　只回答行数变化。未按订单分组核对时，不指认具体哪几张订单有多条明细。看板属于可选建议。 / Keep the answer focused on row counts. Identifying the orders with multiple items requires per-order counts. The dashboard remains optional.
