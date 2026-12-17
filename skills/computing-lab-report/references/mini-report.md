# 同一实验，两种模板 · One experiment, two forms

**教学示例。** 本页使用虚构的微型数据。示例中的标题、长度和人称只适用于本页所设条件。学习时看哪些事实必须保留、哪些解释随读者改变。不要把示例数据写入用户报告。

**Teaching example.** These are synthetic data. Headings, length, and voice belong to the two hypothetical briefs below. Compare which facts remain fixed and which explanations change with the reader. Keep example data out of real submissions.

## 共同材料 · Shared evidence

某导入程序按事件编号保留第一条记录。每个用例使用独立空表，表中仅存事件编号。检查程序返回后重新读取的表内容。 / An importer keeps the first occurrence of each event ID. Each case starts with a separate empty table containing only event IDs. The contents below were read back after each operation.

| 用例 / Case | 输入 / Input | 提示摘要 / Message summary | 读回内容，按编号排序 / Sorted readback |
|---|---|---|---|
| A | `11 12 13` | 全部接收 / Accepted all | `11 12 13` |
| B | `11 12 11 13` | 跳过一条重复项 / Skipped one duplicate | `11 12 13` |
| C | `11 12 13` 后再次导入同一批 / Repeat the same batch | 第二次跳过三条 / Skipped all three on retry | `11 12 13` |

## 模板一 · 限定两栏的中文实验单

**方法**

分别向空表导入三个不同编号、含一个重复编号的序列以及连续两次相同的批次。每次操作结束后重新查询表内容，核对编号集合与记录数。

**结果与分析**

三组均读回11、12、13。第二组跳过一条批内重复记录，第三组重试时跳过全部三条，表中记录数仍为3。结果表明，所测两类重复输入均未增加相同编号的记录。并发写入时能否维持该性质尚未验证。

## Form 1 · Two-field lab sheet in English

**Method**

Each test started with an empty table. One batch contained three distinct IDs, another repeated one ID, and the third test imported the same batch twice. A fresh query checked both the IDs and row count after each operation.

**Results and discussion**

All three tests returned IDs 11, 12, and 13. The importer skipped one duplicate within the second batch and all three entries on the retry in the third test. The table still contained three rows. Neither tested form of repetition added duplicate IDs. Concurrent writes remain untested.

## 模板二 · 团队工程验收短报

**验收条件**　同一批内出现重复编号或整批重试时，每个编号只保留一条记录。

**验证依据**　我们比较了导入提示和重新查询的记录。三组均返回同样的三个编号。用例B跳过一条，用例C第二次导入时跳过三条。如果只看记录总数，就无法排除某个编号丢失而另一个重复的情形。

**判定与范围**　两项顺序执行的重复输入检查均符合条件。并发导入需要单独验证。

## Form 2 · Team acceptance note

**Acceptance criterion**　Each ID occurs once after a duplicate within a batch or a retry of the entire batch.

**Evidence**　We compared the import messages with a fresh query. All three tests returned the same three IDs. Case B skipped one entry and the retry in case C skipped three. A row count alone could conceal a missing ID offset by a duplicate.

**Verdict and scope**　Both sequential duplicate-handling checks met the criterion. Concurrent imports require separate evaluation.

## 编辑判断 · Editorial judgment

第一种保留原有两栏，方法交代操作，结果解释证据边界。第二种把验收判断放在读者容易找到的位置。两种均未推测程序内部用了唯一索引、集合还是其他机制，因为读回记录不能证明具体实现。若已知的只有提示而无读回数据，应缩小结论并把查询列入待测项。

The first form preserves two fields and connects method to interpretation. The second makes the acceptance decision easy to locate. Neither infers a unique index, set, or other internal mechanism from readback alone. If only the interface message were available, narrow the finding and propose a readback check.
