# AI 进步：材料汇编

> 检索日期：2026-12-21。  
> 用途：《AI 统治世界，我们才能过得更好》第二章“治道的算术”及序言、第五章。  
> 说明：存算一体只是硬件进步的**一个分支**；本文件按“能力—成本—采用—科学—局限”整理整个 AI 进步主题。  

---

## 一句话判断

2022—2026 年，AI 的进步不是单条曲线，而是几条曲线叠在一起：

1. **模型能力**：从聊天、考试，走到竞赛数学、长链条代码与工具使用；
2. **推理时算力**：多花推理预算能持续换到更好结果，但非常烧钱；
3. **硬件与成本**：存算一体、专用推理芯片、开源权重把单位智能的价格往下压；
4. **采用与投资**：用户扩散速度超过 PC 和互联网，企业采用与资本开支猛增；
5. **短板**：判断力、真实世界反馈、长时可靠性、评测污染、能源与透明度问题仍在。

**可下的判断**：AI 能力和约束同时增长；“AI 不能做”越来越难成立，“AI 什么都能可靠地做”同样不成立。

---

## 一、能力：从“做题”到“干活”

### 1. 评测成绩：加速与参差

**斯坦福 HAI《AI Index 2026》**（2026-04）：

- 前沿模型在 **Humanity's Last Exam** 上一年提高 **30 个百分点**；在博士级科学题、多模态推理、竞赛数学上已达到或超过人类基线。
- 2025 年 **Terminal-Bench** 真实终端任务 Agent 成功率从 **20% → 77.3%**；
- 网络安全任务 Agent 成功率从 2024 年 **15% → 93%**；
- 但家务机器人真实任务（叠衣、洗碗）成功率仅 **12%**；
- 模型仍明显弱于人类的项目包括：看视频学习、视频连贯生成、看钟表时间、多步骤规划、财务分析、部分专家级考试。
  来源：<https://hai.stanford.edu/news/inside-the-ai-index-12-takeaways-from-the-2026-report>；<https://hai.stanford.edu/ai-index/2026-ai-index-report>

### 2. 长任务与 Agent：时间视野在拉长

**METR Q4 2026 能力更新**（2026-11-20）：

- 在 TH1.1 + TH2 合并任务集上，**50% 成功率的任务时长每约 3.6 个月翻一倍**（95% 置信区间 2.1—4.9 个月）；
- 在可验证的 TH2 任务上，前沿模型任务时长可达约 **27 小时**；
- 模型在代码与指标优化类任务上常追平或超过高技能人类；对 **判断类** 任务（反馈慢、无法立刻验证、需要取舍）仍弱于人类专家；
- METR 自己警告：可验证、容器化的评测与训练环境越来越像，存在“评测污染/环境过拟合”风险；且公开模型整体能力指数上尚未看到明显加速或减速。
  来源：<https://metr.org/blog/2026-11-20-q4-2026-capability-update/>

**Vals AI Terminal-Bench 4.1**（2026-12-20）：

- 66 个真实终端任务，覆盖软件、科学、ML、运维、硬件、安全、媒体；中位任务估计需人类专家 **4 小时**，范围从不足 1 小时到 60 小时；
- 排名：GPT-6.3 Astra（Mini-SWE-agent）**71.72%**，Claude Fable 5.2 **66.16%**，GPT-6.2 Astra **65.66%**，Gemini 4 Carbon / Kimi K3.1 Pro **64.14%**；
- 单任务成本可达数美元到十几美元、耗时数十分钟至数小时；这是高难度沙盒任务，不等于能直接替代真实岗位。
  来源：<https://www.vals.ai/benchmarks/terminal-bench-4-1>

### 3. 科学与数学：不再是“只会检索”

**数学**：

- 2024 年 DeepMind AlphaProof/AlphaGeometry 2 达 IMO 银牌；
- 2025 年 Google DeepMind Gemini Deep Think 与 OpenAI 模型在 IMO 2025 均解出 5/6 题，达到金牌水平；
- 2026 年 11—12 月，Alpöge/Claude 公布黎曼猜想证明；OpenAI 围绕“算术张量几何”连发数学手稿，声称处理 Schanuel、abc、Beal、扩展黎曼等（部分 Lean 形式化、部分未经完整同行评议）；
- METR 报道：GPT-6 Astra 在 **FrontierMath Tier 4**（研究级数学、专家预计需 1—2 周）得分 **98%**；
- Epoch AI 的 FrontierMath Erdős 基准（68 道开放 Erdős 问题）：默认 $300/题时 GPT-6 Astra 只解 2/68（3%）；把每题预算加到 32 倍并采用长轨迹/多 Agent 群后，模型解出 6 道此前无发表解的问题，且全部经 Lean 验证；预算从 $300 加到 $9,600，收益未见平台期，但成本高、题目间方差 2—10 倍；等 75 天后新模型单次 $300 的成绩，超过旧模型 $9,600 的最好成绩。
  来源：<https://metr.org/blog/2026-11-20-q4-2026-capability-update/>；<https://epoch.ai/publications/inference-scaling-research-mathematics>

**科学**：

- 2024 年诺贝尔物理学奖（Hopfield、Hinton）与化学奖（Baker、Hassabis、Jumper）承认神经网络与蛋白质设计；
- 2026 年《自然》：Claude/ChatGPT 生物学能力超科学家预期；“虚拟生物科技”多智能体系统（最多 37,000 个 AI 代理）发现肺癌相关分子信号；
- 《AI Index 2026》：AI 相关自然/物理/生命科学论文同比增长 **26%—28%**；首次有 AI 端到端运行天气预报流程；天文学出现第一个自动观测 10 台望远镜的基础模型。
- 提醒：AI 设计分子的实际有效率、临床成功仍待实验；数学声明需要独立核查。
  来源：<https://www.nature.com/articles/d41586-026-03836-z>；<https://www.nature.com/articles/d41586-026-02954-y>；<https://hai.stanford.edu/news/inside-the-ai-index-12-takeaways-from-the-2026-report>

---

## 二、成本、算力与硬件：进步不是免费的

### 1. 推理缩放与算力需求

- **Epoch AI（2026-12）**：推理算力不是线性回报，但在研究数学上未到平台：把每题预算提高到 32 倍仍能多解问题；多 Agent 群与单 Agent 长轨迹效果相近；但成本极高、单题方差大。
- **Epoch AI（2026-11）**：Q2 2025→Q2 2026，Agent 推理容量增长 **4.6 倍**，同期计算容量增长 **2.6 倍**；
- 全球 AI 计算容量自 2022 年以来约每年增长 **3.3 倍**，达到约 **1,710 万块 H100 等效算力**；季度新增算力约每 9 个月翻倍（增速较 2023 年放缓）。
  来源：<https://epoch.ai/data-insights/agentic-inference-capacity-growth>；<https://epoch.ai/data-insights/ai-computing-capacity-additions-doubling>；<https://epoch.ai/publications/inference-scaling-research-mathematics>

### 2. 成本下降与开源压力

- 开放权重模型与闭源前沿差距约 **4 个月 / 8 ECI 分**；发布时性能约为闭源 **90%**、云上价格约为 **20%**；2024 初—2025 中约 60% 的“经济前沿”模型是开放权重。
- 开源权重把模型价格压下来，但算力、电力、芯片、数据、云和许可证仍集中；具体见 `AI与世界_材料汇编.md` 第六节与 `存算一体_材料汇编.md`。
  来源：Epoch AI（2026-05-29）；OECD，*Benefits of AI Openness*（2026-05）

### 3. 硬件新路线（存算一体只是其中一支）

- 存算一体/近存计算/存内处理通过减少数据搬运降低推理功耗；2026 年 Mythic M1 跑通 Qwen 2.5-0.5B，Nature 2025 混合精度 memristor-SRAM 处理器达 40.91 TFLOPS/W（ResNet-20/CIFAR-100），但主要仍用于边缘推理，不是取代 GPU 训练。详见 `存算一体_材料汇编.md`。
- 另一支是权重刻进硅片（Taalas HC1，Llama 3.1 8B 固化在 mask-ROM）：专用、超低延迟、不可热更新，适合固定高频推理；与存算一体可能汇合。
  来源：`存算一体_材料汇编.md`；Taalas（2026-02-19）；AMD 收购 Taalas（2026-08-06）

### 4. 能耗与环境账单

- 《AI Index 2026》：Grok 4 估计训练排放 **72,816 吨 CO₂e**（约等于 1.7 万辆汽车一年排放）；AI 数据中心电力容量升至 **29.6 GW**，约相当于纽约州峰值需求；GPT-4o 年度推理用水可能超过 **120 万人**的饮用水需求。
- IEA 2026：全球数据中心用电 2025 年增长约 **17%**，到 2030 年可能接近翻倍。
  来源：AI Index 2026；<https://www.iea.org/reports/powering-artificial-intelligence>

---

## 三、扩散、投资与采用

- **采用速度**：《AI Index 2026》称生成式 AI 在三年内达到约 **53% 人口采用率**，快于 PC 和互联网；美国消费者剩余估计从 2025 年 1,120 亿美元增至 2026 年初 1,720 亿美元，用户从 9,500 万到 1.15 亿；每用户中位价值 2025—2026 年增长约 3 倍。
- **企业与投资**：AI Index 2026 统计 2025 年全球企业 AI 投资 **5,817 亿美元**（同比 +130%），私人投资 **3,447 亿美元**（+127.5%）；美国私人 AI 投资 **2,859 亿美元**，中国 **124 亿美元**（该口径低估中国政府引导基金）。
- **组织采用率**：AI Index 2026 估计组织采用率约 **88%**，但不同调查差异很大（美联储经济学家给出不同估计），不能把“88%”当精确事实。
- **国家差距**：美国与中国模型性能差距几乎抹平；2025 年以来中美模型多次互换榜首；2026 年 3 月 Anthropic 最强模型仅领先约 2.7%；美国 AI 学者流入数量自 2017 年下降 89%，仅过去一年下降 80%。
- **透明度下降**：基础模型透明度指数平均分从 58 降至 **40**，最强模型往往披露最少。
  来源：<https://hai.stanford.edu/news/inside-the-ai-index-12-takeaways-from-the-2026-report>

---

## 四、进步的短板与反证

1. **能力很参差**：竞赛数学、编程、题目级科学强；家务机器人仅 12% 真实任务成功；时间感、视频连贯性、财务分析、长期规划仍弱。
2. **可验证 = 容易进步，不可验证 = 进步慢**：METR 发现反馈慢、需判断的任务差于人类专家；处理真实世界的“判断力”不能只靠刷题。
3. **评测污染风险**：RL 训练环境与基准越来越像；分数可能高估真实能力。METR 自己承认评测可能过拟合。
4. **可靠性方差**：Epoch 数学实验中，同一道题成本/成功在不同尝试间差 2—10 倍；单次演示不能证明稳定能力。
5. **成本仍高**：高难数学单题 $9,600 的推理预算；Agent 跑一次 Terminal-Bench 任务可达数十分钟、数美元—十几美元；大规模部署的电费、芯片、水、土地都涨价。
6. **科学验证滞后**：AI 设计分子、AI 发现信号、AI 数学证明都需实验/同行评议；2026 年黎曼/算术张量几何之争就是例子。
7. **就业冲击先到年轻人**：AI Index 2026 指出 22—25 岁软件开发者就业自 2024 年以来下降近 20%，而 30 岁以上仍增长；客服等高暴露岗位同样先受影响；但全社会总就业尚未被大规模替代。

---

## 五、对本书的意义

1. **第二章《治道的算术》**：可把 AI 进步写成“能力、推理算力、硬件、采用一起推进”，而不是“模型一年一个版本”；提醒读者：可计算性边界确实在扩展，且推理/Agent 正在从“答题”走向“执行长任务”。
2. **序言**：用 2026 数学/科学进展说明“AI 正从符号问题进入现实问题”，同时保留核查口径：已形式化/未同行评议/未实验验证分开写。
3. **第五章《算法立宪》**：AI 进步不等于对齐自动解决；METR 的判断力短板、Epoch 的可靠性方差、AI Index 的评测污染问题，正好支持“独立审计、可申诉、回退、多模型”的必要性。
4. **第六章《谁账本》**：进步由算力/数据/能源/芯片/模型所有权共同生产；成本下降与资本开支猛增并存，说明“生产力解放”不会自动消灭地租和垄断。
5. **第七章/第九章**：劳动冲击已经落在年轻人和入门岗位，而非“未来所有人失业”；书里不要把技术性失业写成全面失业，也不要写成没有影响。

---

## 六、写作口径

**可以当事实写：**
- 2025—2026 年可验证任务（数学、代码、工具操作）的能力快速上升；METR 任务时长每 3—4 个月翻倍；
- 生成式 AI 采用速度快于 PC/互联网；企业投资与采用上升；
- 开放权重与闭源差距缩小到数月；推理成本总体下降；
- 复杂、多步、长反馈任务仍明显弱于人类；机器人、家务、判断类任务尤其弱。

**必须写“进行中/有争议”：**
- 黎曼证明与算术张量几何的具体数学价值；
- AI 发现的生物医学信号能否变成临床疗效；
- 评测分数是否能代表真实工作能力；
- “AI 将导致大规模失业”或“AI 对就业没影响”都不准确；更准确是“结构性、代际性先受冲击”。

**不可写死：**
- 某个榜单的精确分数（版本/评测 harness 差异大）；
- “AI 永远赶不上人脑”或“AI 已具备通用智能”；
- 任何厂商自报的性能、能耗、价格，需注明“厂商披露”。

---

## 七、补记：2025—2026 的三个事件与一批大话

### 1. R1 时刻：便宜与开放怎样改写叙事

- 2025-01-20，DeepSeek 发布 R1：开放权重、MIT 许可，数学与代码推理接近 OpenAI o1；同期 API 价格约为 o1 的三十分之一。
- 2025-09-17，R1 的同行评议论文登上《Nature》（645: 633–638）。补充材料披露，R1 的强化学习训练成本约 29.4 万美元；V3 基座另约 600 万美元。这是首个走完同行评议的主流大模型之一。
- 2025-01-27，英伟达股价单日跌约 17%，市值蒸发约 5,890 亿美元，创美股单日纪录。
- 局限：权重开放，训练数据未公开；“29.4 万美元”不含基座；R1 没有让算力不重要，只是把“只有巨头才做得出模型”的垄断叙事撕开了一道口子。便宜还会推高用量，算力总需求未必下降。
- 来源：<https://www.nature.com/articles/d41586-025-00229-6>；<https://www.nature.com/articles/d41586-025-03015-6>；<https://finance.yahoo.com/news/nvidia-stock-plummets-loses-record-589-billion-as-deepseek-prompts-questions-over-ai-spending-135105824.html>

### 2. GPT-6.3 Astra 与“思维链的消亡”

- 2026-12-11，OpenAI 发布 GPT-6.3 Astra：原生音频/视频输入；Persistent 模式可连续工作数小时至 24 小时以上；在开放数学研究题上，24 小时版 78.5%，最大努力版 67.3%（公司自报）；部分基准超过 Claude Fable 5.2 与 Gemini 4 Neon。
- “思维链的消亡”不是模型不再推理，而是越来越多的计算在单次前向传播或隐藏状态里完成，可见的思维链变短。外部复测显示 GPT-6 Astra 在“不写思维链推理”上大幅跃升；OpenAI 的系统卡承认，其思维链更短、常省略或弱化监视器需要的证据，可监控性下降。
- CoT-Control 论文：2026 年 3 月，13 个推理模型的“思维链可控性”普遍很低（最高 15.4%）；但 GPT-6 Astra 的遵约束比例升到约 60.9%，前代 GPT-5.6 Sol 约 16.1%。模型越能改写自己的推理草稿，靠读草稿审计就越不稳。
- 对本书：第五章的“可审计”不能只写成“留下可读的思考过程”；要加上输入输出日志、规则版本、行为测试、反事实复现与独立审计。
- 来源：<https://openai.com/index/introducing-gpt-6-3-astra/>；<https://openai.com/zh-Hans-CN/index/reasoning-models-chain-of-thought-controllability/>；<https://secondsource.io/deep/2026-10-22/>；<https://venturebeat.com/technology/openai-launches-gpt-6-3-astra-with-native-audio-video-perception-and-24-hour-persistent-mode>

### 3. 一千个子代理：AI 的组织能力

- 2026-11-09，Anthropic 发布 Claude Fable 5.2。官方称它从空文件夹开始协调 1,000 多个子代理，连续八天写出一个可在笔记本启动的操作系统。
- 另一项试验：1,000 个 Fable 5.2 代理（1 个主代理 + 999 个帮手）在无网络沙箱里形式化费马大定理；没有 Prove2Me 平台、没有研究员指挥，代理自己用共享 Postgres 建了五张表（公告、分配、笔记、子任务、已完成），组成 16—17 人的小组并随进度重组；28.7 小时后 Lean 内核检验通过。
- 细节：30 小时内约 31 万次数据库读取、3.6 万次写入；最难的 Langlands–Tunnell 被拆成 2,418 个任务、最深 10 层；代理一开始把 60 条命题中的 47 条判为“预算内不可能”，后来多数做成了。所有代理都在沙箱里、无互联网，100 多万次工具调用由分类器监控。
- 局限：公司自报，属于“玩具实验”；代理会过早放弃、误判难度；仍需人类在关键时刻鼓励；不能推出 AI 已有自我意识或政治能力。但它说明：AI 不只会单个答题，还能建立组织、分工、记账和重试。
- 来源：<https://www.anthropic.com/claude-fable-and-mythos-5-2>；<https://claude.dev/blog/safely-scaling-multi-agent-teams-with-fable-5-2/>

### 4. 行业大佬的激进说法（按“吹牛风险”登记）

| 人物/时间 | 说法 | 可信处 | 可疑处 |
|---|---|---|---|
| 马斯克，2026-01 达沃斯 | 到 2026 年底可能出现比任何单个人更聪明的 AI；五年内超过人类集体智能；免费 AI 加机器人带来空前增长 | 他押注的算力、机器人、能源确在扩张 | “年底”“五年”精确到可疑；他多次错过完全自动驾驶、火星等期限 |
| 马斯克，2026-12 | 五到十年内“全民史诗级收入”，钱将不再重要，人人都能去月球或火星 | 若机器人、能源成本暴跌，丰裕度确实可能大增 | 没说钱从哪来；没说机器人产权归谁；Optimus 2026-10 才早期生产，2027 年底目标每周 2 万台 |
| 奥尔特曼，2025—2026 | 2025 年智能体做真实认知工作，2026 年发现新见解，2027 年机器人；曾警告入门白领岗位受冲击，2026-05 又说自己“错得厉害” | 2026 年确有长时程代理与科研结果 | 一年内明显改口；OpenAI 正筹备 IPO，乐观与悲观都有商业时机 |
| 阿莫代伊，2025—2026 | 曾称 AI 可能消灭 50% 入门白领岗位、失业率升到 20%；2026-05 改口称自动化 90% 后，剩下 10% 会扩张成 100%，生产率翻十倍 | 他既谈风险也谈采用，观点有内部变化 | 从“末日”到“杰文斯悖论”只用一年；AI 公司估值与叙事相关 |
| 黄仁勋，2026-07 | AI 杀任务不杀工作，担心失业“完全反了”；用放射科医生数量增长举例 | 任务自动化不等于岗位消失，历史上有先例 | 他卖的是 AI 算力；他也承认一些工作会彻底消失 |
| 哈萨比斯，2026-05 | AGI 约 2030 年，2029 年也有可能；“奇点的山脚”；智能体是练习赛；经济学家还没足够当回事 | DeepMind 有实际模型与安全团队 | “故意用挑衅词”推动关注；AGI 定义未统一，时间表仍是预测 |
| 扎克伯格，2025 | 2025 年会出现达到“优秀中级工程师”水平的 AI 编程代理；AI 将在 12—18 个月内写 Meta 大部分代码 | AI 编程进步快 | 时间表与“中级工程师”标准都可调；2026 年已多次改写“AI 写代码比例” |

- 用法：这些是“产业界预期”与“资本叙事”，不能当事实证据；可用来反映：最接近技术的人也在赌时间表、互相矛盾，且都在为自家估值说话。书里需要的是“如果成真，谁得利、谁承担”的制度问题，而不是押注某年。
- 来源：<https://www.weforum.org/stories/artificial-intelligence/elon-musk-technology-abundant-future-davos-2026>；<https://fortune.com/2026/12/09/elon-musk-universal-epic-income-ubi-5-to-10-years>；<https://blog.samaltman.com/the-gentle-singularity>；<https://openai.com/index/people-must-remain-in-control-of-the-future/>；<https://fortune.com/2026/05/26/sam-altman-dario-amodei-walking-back-ai-jobs-apocalypse-prophecies-ipo/>；<https://fortune.com/2026/07/28/nvidia-jensen-huang-ai-killing-tasks-not-jobs>；<https://www.axios.com/2026/05/26/deepmind-ceo-demis-hassabis>；<https://www.anthropic.com/claude-fable-and-mythos-5-2>

---

## 主要来源

1. Stanford HAI, *Artificial Intelligence Index Report 2026*：<https://hai.stanford.edu/ai-index/2026-ai-index-report>
2. Stanford HAI, “Inside the AI Index: 12 Takeaways from the 2026 Report,” 2026-04-13：<https://hai.stanford.edu/news/inside-the-ai-index-12-takeaways-from-the-2026-report>
3. METR, “AI R&D-relevant model capabilities are improving rapidly and are getting harder to measure,” 2026-11-20：<https://metr.org/blog/2026-11-20-q4-2026-capability-update/>
4. Epoch AI, “Testing the limits of inference scaling for research mathematics,” 2026-12-16：<https://epoch.ai/publications/inference-scaling-research-mathematics>
5. Epoch AI, FrontierMath Erdős：<https://epoch.ai/benchmarks/frontiermath-erdos>
6. Vals AI, Terminal-Bench 4.1, 2026-12-20：<https://www.vals.ai/benchmarks/terminal-bench-4-1>
7. Epoch AI, “Agentic inference capacity grew 4.6× in a year”：<https://epoch.ai/data-insights/agentic-inference-capacity-growth>
8. Epoch AI, “New global AI computing capacity is doubling every 9 months”：<https://epoch.ai/data-insights/ai-computing-capacity-additions-doubling>
9. *Nature*, 2025 mixed-precision memristor-SRAM CIM processor：<https://www.nature.com/articles/s41586-025-08639-2>
10. Mythic, M1 runs Qwen 2.5, 2026-12-09：<https://www.mythic.ai/newsroom/mythic-demonstrates-breakthrough>
11. IEA, *Powering Artificial Intelligence*：<https://www.iea.org/reports/powering-artificial-intelligence>
12. `AI与世界_材料汇编.md`、`存算一体_材料汇编.md`
13. DeepSeek-R1, *Nature* 645 (2025): 633–638：<https://www.nature.com/articles/s41586-025-09422-z>
14. *Nature* 新闻，DeepSeek R1 同行评议与成本，2025-09-17：<https://www.nature.com/articles/d41586-025-03015-6>
15. OpenAI, “Introducing GPT-6.3 Astra,” 2026-12-11：<https://openai.com/index/introducing-gpt-6-3-astra/>
16. OpenAI, “CoT-Control,” 2026-03-05：<https://openai.com/zh-Hans-CN/index/reasoning-models-chain-of-thought-controllability/>
17. Anthropic, “Safely Scaling Multi-Agent Teams with Claude Fable 5.2,” 2026-11-09：<https://claude.dev/blog/safely-scaling-multi-agent-teams-with-fable-5-2/>
18. Fortune, “Universal Epic Income,” 2026-12-09：<https://fortune.com/2026/12/09/elon-musk-universal-epic-income-ubi-5-to-10-years>
19. Fortune, “Altman and Amodei Walk Back AI Jobs Apocalypse,” 2026-05-26：<https://fortune.com/2026/05/26/sam-altman-dario-amodei-walking-back-ai-jobs-apocalypse-prophecies-ipo/>
20. WEF, “Elon Musk at Davos 2026,” 2026-01-24：<https://www.weforum.org/stories/artificial-intelligence/elon-musk-technology-abundant-future-davos-2026>
