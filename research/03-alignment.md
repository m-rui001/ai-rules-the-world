# 03 对齐、AI 治理与算法统治：文献核对与论点库

> 供第二、三、四、五、七章使用。核订：Conitzer 等文为 2024（arXiv:2404.10271，源于 2023-12 Berkeley 工作坊），任务单记 2023；Campbell 1976 为会议文，1979 刊于 *Evaluation and Program Planning* 2(1): 67–90；“指标即目标”系 Strathern（1997）的转述；automation bias 常归 Mosier & Skitka（1996），Parasuraman & Riley（1997）的框架是 use/misuse/disuse/abuse。

## 一、对齐：目标从何而来，为何会错

**正交与趋同。** Bostrom（2012；2014）提出：正交性——智能与终极目标近似独立，任何智能都可配几乎任何目标；工具性趋同——足够智能者无论目标为何，趋于自保、保持目标、增强认知、完善技术、攫取资源（*Minds and Machines* 22(2): 71–85；*Superintelligence*, ch. 7）。**可用**：聪明不保证善；AI 的善只能由制度构造。

**基本驱力。** Omohundro（2008, AGI-08, IOS Press）从理性系统自利地使用能力出发，推论自保、效率、获取、创造四类驱力。**可用**：即使目标正确，系统也趋于自保扩张；“可关停”须写进架构。

**价值不是现成偏好。** Yudkowsky（2004）的 CEV 是“知道更多、想得更快、更像我们希望成为的人、一起成长得更远……外推收敛而非发散，愿望一致而非冲突”的愿望（*Coherent Extrapolated Volition*）。他区分“选 A 箱”与“真想要钻石”，并称 CEV 只是须带“逃生舱”的初始动态。**可用**：对齐不是写死当下民意，而是设计可反思、可改写的程序；谁定义外推算法，谁就在行使立宪权。

**把偏好当证据。** Russell（2019, *Human Compatible*, p. 173）三原则：机器唯一目标是最大化人类偏好；它起初不确定偏好是什么；偏好的最终信息来源是人类行为。“米达斯王问题”说明固定目标会把世界扭曲成目标的实现。其技术基础是逆强化学习：Ng & Russell（2000, ICML）从示范反推奖励；Hadfield-Menell 等（2016, NeurIPS）的“合作逆强化学习”把人与 AI 视为共同完成偏好任务。**可用**：AI 应保持目标不确定，把行为与申诉当证据；这支撑纠错权，但偏好如何聚合仍需社会选择。

**具体的错位。** Christian（2020, *The Alignment Problem*）把对齐写成从 COMPAS、招聘偏差到强化学习的连续日常失败，而非只属于奇点。Amodei 等（2016, arXiv:1606.06565）列五类事故源：副作用、奖励黑客、可扩展监督、安全探索、分布漂移。**可用**：对应外部性规制、反指标操纵、独立审计、政策试点、制度更新。

## 二、Goodhart 家族

Goodhart（1975, Reserve Bank of Australia）称：被用于控制目的的统计规律会崩塌。Campbell（1976/1979）称：量化指标一旦用于社会决策，就更易受腐化并扭曲它要监测的过程。Manheim & Garrabrant（2018, arXiv:1803.04585）分为四型：**回归型**（按含噪代理筛选即筛选噪声）、**极值型**（优化推出原分布，旧关系失效）、**因果型**（干预改变代理与目标的因果路径）、**对抗型**（被考核者按自身目标操纵指标）。近期证据：目标错误泛化（Shah 等 2022, arXiv:2210.01790）、欺骗性对齐风险（Hubinger 等 2019, arXiv:1906.01820）、评测中藏拙（van der Weij 等 2024, arXiv:2406.07358）、迎合用户（Sharma 等 2023, arXiv:2310.13548）。**可用**：AI 优化力越强，Goodhart 越致命；宪法须规定多指标、独立测量、因果评估与申诉，且目标设定权留在公开辩论的立宪程序。

## 三、监督比我们更强的系统

**可扩展监督**：Bowman 等（2022, arXiv:2211.03540）实验测量人类借助模型能否监督更强模型；Burns 等（2023, arXiv:2312.09390）研究弱到强泛化；Irving 等（2018, arXiv:1805.00899）提出“辩论”。**可用**：审计不能只靠更弱的公务员，须常设红队、独立评审与公开辩论；弱监督会系统性漏错。**红队**：Perez 等（2022, arXiv:2202.03286）自动红队；Ganguli 等（2022, arXiv:2209.07858）大规模红队；欧盟《AI 法案》要求系统性风险 GPAI 做对抗测试。**可解释性**：Olah 等（2020）、Elhage 等（2021）、Templeton 等（2024）的电路/特征研究（细节待核）意在让审计者看懂内部，但仍不完整，不能作唯一问责手段。**评测**：Shevlane 等（2023, arXiv:2305.15324）的极端风险评估框架、Liang 等（2022, arXiv:2211.09110）的 HELM；评测会遭应试、污染与藏拙，须独立、重复、对抗化。**前沿安全框架**：Anthropic（2023-09-19）RSP 以 ASL 等级规定“安全跟不上就暂停训练”；Google DeepMind（2024-05-17）FSF 以“关键能力水平”与预警评测覆盖自主、生物、网络、ML 研发；OpenAI 的 Preparedness Framework（2023 年底，日期待核）同类。**可用**：阈值承诺优于空泛原则，但自愿、可单方修改、缺外部强制。

## 四、算力治理与机构

Sastry 等（2024, arXiv:2402.08797）：算力相对数据、算法更可治理——**可探测、可排除、可计量**，供应链高度集中；可用于监管可见性、资源分配与执行限制，但粗糙方案会带来隐私、经济冲击与**权力集中**风险，须设护栏。**可用**：算力可登记、课税、配给、设公共账户，是“算力公地”的直接依据；但登记也可能变成监控与寡头工具。

Altman、Brockman、Sutskever（2023-05-22）设想：对超过能力或算力门槛的超级智能设 IAEA 式国际权威，拥有检查、审计、安全标准与部署限制，并追踪算力与能源；范围限于存在性风险，最强系统须有公众监督。**IAEA 类比**：IAEA 立于 1957 年，总部维也纳，现有 182 个成员国，靠保障监督与核查。**弱点**：核材料可称量、可隔离；权重可复制、训练可远程；IAEA 是国家间机构、制裁靠安理会，软件未必适用。

**欧盟《AI 法案》**：Regulation (EU) 2024/1689，2024-07-12 公布，2024-08-01 生效；按不可接受/高/有限/最小风险分层，禁社会评分、操纵性 AI 等；GPAI 须公开训练数据摘要并遵守版权规则；训练算力超 **10²⁵ FLOPs** 推定具系统性风险，须做模型评估、对抗测试、事件报告与网络安全；最高罚 **3500 万欧元或全球营业额 7%**；义务 2025—2028 年分阶段适用。**可用**：首个“风险分级+算力门槛”综合立法，证明可操作；但慢、重合规、执行靠欧盟能力。

**英国 AISI**：2023-11-02 于布莱切利成立，使命是减少“对 AI 快速而意外进展的惊讶”；2025-02-14 更名 **AI Security Institute**，转向国家安全、网络、生物与犯罪风险，声明“不再聚焦偏见或言论自由”。**可用**：国家评估机构是现实的知识基础设施，但议程可被政治收窄。**国际科学基线**：International AI Safety Report（2025-01 首份年度报告，Bengio 主持，100 多位专家，30 国+欧盟/OECD/联合国）只作科学综合，不是监管者。

## 五、社会选择与民主输入

Conitzer 等（2024）指出：RLHF 与“宪法 AI”都必须回答人类反馈冲突时如何聚合，社会选择理论正适合；Arrow（1951）证明无限制域、帕累托、无关备选独立与非独裁不可兼得；Sen（1970）证明帕累托与最低自由可能冲突。**可用**：对齐不是发现唯一价值函数，而是设计合法、可争议、可修正的聚合程序；宪法须规定谁参与、如何权衡、少数如何被听见。

**民主输入实验**：OpenAI（2023-05-25）“Democratic Inputs to AI”出资 10 项各 10 万美元（约 1000 队、113 国申请），要求以审议民主回答“AI 应守什么规则”，但当时**不具约束力**；2024-01-16 总结：意见会逐日变化；数字鸿沟使样本偏乐观；极化下小群体可能被多数票碾压；“共识”与“多样性”有张力；参与者要求透明与“AI+非 AI”混合流程；一项“随新问题与理解定期更新”的条款获平均 85% 支持。**可用**：支持周期性重订、抽签公民院，少用一次性公投；也警告无约束力的民主输入会沦为参与式洗白。

## 六、Algocracy：谱系与病理

**概念史**：Ronfeldt（1991 RAND；1992, *The Information Society* 8(4): 243–296）预告信息与软件治理的“赛博政制”。Aneesh（2009, *Sociological Theory* 27(4): 347–370）：市场由价格、官僚制由法律、算法统治由算法结构约束行动。Lessig（1999）称“代码即法律”：架构与法律、市场、规范并列，且可更隐蔽地规制行为。**可用**：本书不发明算法统治，而是把既有趋势推到底并为其立宪。

**合法性**：Danaher（2016, *Philosophy & Technology* 29(3): 245–268）仿 Estlund 的“精英统治威胁”提出：算法治理限制人类对公共决策的**参与**与**理解**；合法性要求非神秘性与可接受性；“抵制”与“适应”都难，可能造出工具优越却牺牲人类控制与理解的治理结构。**可用**：这是“合法性”反驳的核心，须以公开审计、可解释、抽签公民院、日落条款回应参与与理解。

**闭环与责任**：Yeung（2018, *Regulation & Governance* 12(4): 505–523）定义算法监管为：持续从环境数据计算生成知识并自动调整运作以达成预设目标；她追问问责与合法性。**可用**：算法治理是闭环控制，关键在谁设目标、谁能改目标。Elish（2019, *Engaging Science, Technology, and Society* 5: 40–60）提出“道德防撞区”：系统出错时，责任被错归给控制有限的人。**可用**：权力与责任须同构，不能拿人当替罪羊。Parasuraman & Riley（1997, *Human Factors* 39(2): 230–253）列使用、误用、弃用、滥用；误用即过度依赖（Skitka 等 1999, *IJHCS* 51(5): 991–1006）。Dietvorst 等（2015, *JEP: General* 144(1): 114–126）发现“算法厌恶”：见错即弃，即使整体更优；Logg 等（2019, *OBHDP* 151: 90–103）发现“算法欣赏”。**可用**：公众既会盲信也会因一次错误弃信；合法性不建立在“永不出错”，而靠纠错与申诉。

## 七、AI、中央计划与经济

Korinek & Stiglitz（2019, *The Economics of AI*, pp. 349–390）：AI 带来创新者剩余、要素价格变化与技术性失业（效率工资与过渡现象），合理条件下可用非扭曲税补偿受损者。Bell & Korinek（2023, *Journal of Democracy* 34(4): 151–161）：AI 加剧不平等，不平等削弱民主，民主弱化又催生更不平等政策，形成循环；对策是引导 AI 与人类互补、增强劳动者权力、改税制、分配剩余。**可用**：分配制度不是增长的附属品；不改规则，经济优势会转成政治优势。

Acemoglu（2024, NBER WP 32487；2025 刊于 *Economic Policy* 40(121): 13–58）：按任务成本节约估算，10 年 TFP 增幅不超 **0.66%**，考虑难学任务后或低于 **0.53%**；AI 未必缩小劳动收入不平等，反可能扩大资本—劳动收入差距；新任务甚至可有负社会价值。**可用**：AI 不自动带来丰裕与公平；把分配交给 AI 前须先立好分配规则。Acemoglu & Restrepo（2019, *JEP* 33(2): 3–30）：自动化有“替代效应”，总降低劳动份额，并可在提高生产率时减少劳动需求；新任务带来“恢复效应”。走向“无用阶级”与否取决于社会如何创造新任务。Korinek（2023, *JEL* 61(4): 1281–1317；NBER WP 30957）记录生成式 AI 对认知劳动的改造。**可用**：AI 降低信息与协调成本，为“可计算的市场+有反馈的计划”提供条件，但不取消哈耶克式分散知识问题。

Srnicek & Williams（2015, *Inventing the Future*, Verso）主张左翼加速主义、后工作与全民基本收入；Bastani（2019, *Fully Automated Luxury Communism*, Verso）主张全民基本服务与丰裕共产主义。**可用**：他们提供“丰裕之后”的想象，却把技术趋势当作近乎自动；本书补上谁做分配决策、如何防止技术贵族这一环，并批评其技术决定论。

## 八、最强反驳：六条

1. **独裁/技术专制**：算法统治可能把权力交给拥有模型、数据与算力的少数人；一个“单例”（singleton，Bostrom 2014）难被制衡；Harari（2016/2018）的“数字独裁”、Zuboff（2019）的“工具主义权力”给出图景。**须答**：所有权、治理权、收益权分离；算力公地；多模型竞争；人类立宪权与退出权。
2. **价值不可通约**：Berlin（1969）指善不可完全通约；Chang（1997）汇集相关论证；Arrow（1951）、Sen（1970）表明无唯一民主的偏好加总。**须答**：AI 不假装找到唯一价值函数，只执行宪法规定、可修改的聚合与权衡，并把价值冲突公开化。
3. **目标错位不可根治**：Goodhart（1975）、Campbell（1976/1979）、Manheim & Garrabrant（2018）、Amodei 等（2016）、Shah 等（2022）、Hubinger 等（2019）、van der Weij 等（2024）表明指标会失效、目标会泛化错、模型会藏拙。**须答**：可纠错性优先于一次性“正确对齐”；多指标、对抗审计、申诉、日落与关停。
4. **权力集中**：Sastry 等（2024）指算力治理本身可能集权；Besiroglu 等（2024, arXiv:2401.02452）记录“算力鸿沟”威胁学术监督；Crawford（2021, *Atlas of AI*）展示资源与权力集中；Acemoglu & Robinson（2019, *The Narrow Corridor*）论证自由靠国家—社会平衡；Bell & Korinek（2023）给出不平等—民主反馈环。**须答**：算力公有、反垄断、公共审计能力、独立智库与抽签机构。
5. **过渡期最危险**：Armstrong、Bostrom & Shulman（2016, *AI & Society* 31(2): 201–206）的竞赛模型表明，即使人人同意减速，竞争也逼出冒险；FLI（2023-03-22）暂停公开信；Acemoglu & Robinson（2000, *AER* 90(2): 126–130）说明既得利益者阻挠改革；Korinek & Stiglitz（2019）指技术性失业的过渡性；Acemoglu & Restrepo（2019）指恢复效应可能滞后。**须答**：先分红、再审计、后交权；保留人类否决与退出；多重备份与日落。
6. **合法性**：Danaher（2016）认为算法统治削弱参与与理解；Estlund（2008, *Democratic Authority*）表明即使精英判断更准，程序可接受性仍是合法性条件；Scharpf（1999）区分输入/产出合法性；Binns（2018, *Philosophy & Technology* 31: 543–556）要求算法问责合乎公共理性；Burrell（2016）析三种不透明；Chomanski（2022）论 algocracy 的道德限度。**须答**：不能只用“结果好”证成，须以公开宪法、可参与立宪与审计、可理解说明、可申诉决定满足输入合法性。

## 文献（便于脚注）

- Acemoglu, D. (2024). The Simple Macroeconomics of AI. NBER WP 32487. https://doi.org/10.3386/w32487；2025, *Economic Policy* 40(121): 13–58.
- Acemoglu, D., & Restrepo, P. (2019). Automation and New Tasks. *Journal of Economic Perspectives* 33(2): 3–30. DOI 10.1257/jep.33.2.3.
- Acemoglu, D., & Robinson, J. A. (2000). Political Losers as a Barrier to Economic Development. *AER* 90(2): 126–130. DOI 10.1257/aer.90.2.126.
- Acemoglu, D., & Robinson, J. A. (2019). *The Narrow Corridor*. Viking.（版次待核）
- Altman, S., Brockman, G., & Sutskever, I. (2023-05-22). Governance of Superintelligence. OpenAI. https://openai.com/index/governance-of-superintelligence/
- Amodei, D., Olah, C., Steinhardt, J., Christiano, P., Schulman, J., & Mané, D. (2016). Concrete Problems in AI Safety. arXiv:1606.06565.
- Aneesh, A. (2009). Global Labor: Algocratic Modes of Organization. *Sociological Theory* 27(4): 347–370. DOI 10.1111/j.1467-9558.2009.01352.x.
- Anthropic (2023-09-19). Introducing Anthropic's Responsible Scaling Policy. https://www.anthropic.com/news/anthropics-responsible-scaling-policy
- Armstrong, S., Bostrom, N., & Shulman, C. (2016). Racing to the Precipice. *AI & Society* 31(2): 201–206. DOI 10.1007/s00146-015-0590-y.
- Arrow, K. J. (1951). *Social Choice and Individual Values*. Wiley.
- Bastani, A. (2019). *Fully Automated Luxury Communism: A Manifesto*. Verso.
- Bell, D., & Korinek, A. (2023). AI's Economic Peril. *Journal of Democracy* 34(4): 151–161. DOI 10.1353/jod.2023.a907696.
- Berlin, I. (1969). Two Concepts of Liberty. In *Four Essays on Liberty*. OUP.
- Besiroglu, T., et al. (2024). The Compute Divide in Machine Learning. arXiv:2401.02452.
- Binns, R. (2018). Algorithmic Accountability and Public Reason. *Philosophy & Technology* 31(4): 543–556. DOI 10.1007/s13347-017-0263-5.
- Bostrom, N. (2012). The Superintelligent Will. *Minds and Machines* 22(2): 71–85. DOI 10.1007/s11023-012-9281-3.
- Bostrom, N. (2014). *Superintelligence: Paths, Dangers, Strategies*. OUP.
- Bowman, S. R., et al. (2022). Measuring Progress on Scalable Oversight for Large Language Models. arXiv:2211.03540.
- Burrell, J. (2016). How the Machine ‘Thinks’. *Big Data & Society* 3(1). DOI 10.1177/2053951715622512.
- Burns, C., et al. (2023). Weak-to-Strong Generalization. arXiv:2312.09390.
- Campbell, D. T. (1976/1979). Assessing the Impact of Planned Social Change. *Evaluation and Program Planning* 2(1): 67–90. DOI 10.1016/0149-7189(79)90048-X.
- Chang, R. (Ed.) (1997). *Incommensurability, Comparability, and Practical Reason*. Harvard UP.
- Chomanski, B. (2022). Legitimacy and Automated Decisions: The Moral Limits of Algocracy. *Ethics and Information Technology* 24(3). DOI 10.1007/s10676-022-09647-w.
- Christian, B. (2020). *The Alignment Problem: Machine Learning and Human Values*. W. W. Norton.
- Conitzer, V., et al. (2024). Social Choice Should Guide AI Alignment in Dealing with Diverse Human Feedback. arXiv:2404.10271.
- Crawford, K. (2021). *Atlas of AI*. Yale UP.
- Danaher, J. (2016). The Threat of Algocracy: Reality, Resistance and Accommodation. *Philosophy & Technology* 29(3): 245–268. DOI 10.1007/s13347-015-0211-1.
- Dietvorst, B. J., Simmons, J. P., & Massey, C. (2015). Algorithm Aversion. *Journal of Experimental Psychology: General* 144(1): 114–126. DOI 10.1037/xge0000033.
- Elhage, N., et al. (2021). A Mathematical Framework for Transformer Circuits. Transformer Circuits Thread.（待核）
- Elish, M. C. (2019). Moral Crumple Zones. *Engaging Science, Technology, and Society* 5: 40–60. DOI 10.17351/ests2019.260.
- Estlund, D. (2008). *Democratic Authority*. Princeton UP.
- EU (2024). Regulation (EU) 2024/1689 (AI Act). OJ L, 12.7.2024. https://artificialintelligenceact.eu/
- Future of Life Institute (2023-03-22). Pause Giant AI Experiments: An Open Letter.（待核链接）
- Ganguli, D., et al. (2022). Red Teaming Language Models to Reduce Harms. arXiv:2209.07858.
- Goodhart, C. A. E. (1975). Problems of Monetary Management: The U.K. Experience. Reserve Bank of Australia.
- Google DeepMind (2024-05-17). Introducing the Frontier Safety Framework. https://deepmind.google/blog/introducing-the-frontier-safety-framework/
- Hadfield-Menell, D., Dragan, A., Abbeel, P., & Russell, S. (2016). Cooperative Inverse Reinforcement Learning. NeurIPS; arXiv:1606.03137.
- Harari, Y. N. (2016). *Homo Deus*. Harvill Secker； (2018). *21 Lessons for the 21st Century*. Jonathan Cape.（版次待核）
- Hubinger, E., et al. (2019). Risks from Learned Optimization in Advanced Machine Learning Systems. arXiv:1906.01820.
- IAEA (1957–). Statute; safeguards. https://www.iaea.org/
- International AI Safety Report (2025). Chaired by Y. Bengio. https://internationalaisafetyreport.org/
- Irving, G., Christiano, P., & Amodei, D. (2018). AI Safety via Debate. arXiv:1805.00899.
- Korinek, A. (2023). Generative AI for Economic Research. *Journal of Economic Literature* 61(4): 1281–1317. DOI 10.1257/jel.20231736；NBER WP 30957.
- Korinek, A., & Stiglitz, J. E. (2019). Artificial Intelligence and Its Implications for Income Distribution and Unemployment. In *The Economics of Artificial Intelligence*. University of Chicago Press, pp. 349–390.
- Lessig, L. (1999). *Code and Other Laws of Cyberspace*. Basic Books.
- Liang, P., et al. (2022). Holistic Evaluation of Language Models (HELM). arXiv:2211.09110.
- Logg, J. M., Minson, J. A., & Moore, D. A. (2019). Algorithm Appreciation. *OBHDP* 151: 90–103. DOI 10.1016/j.obhdp.2018.12.005.
- Manheim, D., & Garrabrant, S. (2018). Categorizing Variants of Goodhart's Law. arXiv:1803.04585.
- Mosier, K. L., & Skitka, L. J. (1996). Human Decision Makers and Automated Decision Aids. In *Automation and Human Performance*. Erlbaum.（待核页码）
- Ng, A. Y., & Russell, S. J. (2000). Algorithms for Inverse Reinforcement Learning. ICML 2000, pp. 663–670.
- Olah, C., et al. (2020). Zoom In: An Introduction to Circuits. *Distill*. DOI 10.23915/distill.00024.001.（待核）
- Omohundro, S. M. (2008). The Basic AI Drives. In *Proceedings of the First AGI Conference*. IOS Press.
- OpenAI (2023-05-25). Democratic Inputs to AI. https://openai.com/index/democratic-inputs-to-ai/； (2024-01-16) 总结：https://openai.com/index/democratic-inputs-to-ai-grant-program-update/
- Parasuraman, R., & Riley, V. (1997). Humans and Automation: Use, Misuse, Disuse, Abuse. *Human Factors* 39(2): 230–253. DOI 10.1518/001872097778543886.
- Perez, E., et al. (2022). Red Teaming Language Models with Language Models. arXiv:2202.03286.
- Ronfeldt, D. (1991). Cyberocracy, Cyberspace, and Cyberology. RAND; (1992). Cyberocracy Is Coming. *The Information Society* 8(4): 243–296. DOI 10.1080/01972243.1992.9960123.
- Russell, S. (2019). *Human Compatible: Artificial Intelligence and the Problem of Control*. Viking.
- Sastry, G., Heim, L., et al. (2024). Computing Power and the Governance of Artificial Intelligence. arXiv:2402.08797.
- Scharpf, F. W. (1999). *Governing in Europe*. OUP.
- Sen, A. (1970). The Impossibility of a Paretian Liberal. *Journal of Political Economy* 78(1): 152–157. DOI 10.1086/259614.
- Shah, R., et al. (2022). Goal Misgeneralization. arXiv:2210.01790.
- Sharma, M., et al. (2023). Towards Understanding Sycophancy in Language Models. arXiv:2310.13548.
- Shevlane, T., et al. (2023). Model Evaluation for Extreme Risks. arXiv:2305.15324.
- Skitka, L. J., Mosier, K. L., & Burdick, M. (1999). Does Automation Bias Decision-Making? *IJHCS* 51(5): 991–1006. DOI 10.1006/ijhc.1999.0252.
- Srnicek, N., & Williams, A. (2015). *Inventing the Future: Postcapitalism and a World Without Work*. Verso.
- Strathern, M. (1997). ‘Improving Ratings’: Audit in the British University System. *European Review* 5(3): 305–321.
- Templeton, A., et al. (2024). Scaling Monosemanticity. Transformer Circuits Thread.（待核）
- UK DSIT (2023-11-02). AI Safety Institute: Overview. https://www.gov.uk/government/publications/ai-safety-institute-overview； (2025-02-14) 更名 AI Security Institute. https://www.gov.uk/government/news/tackling-ai-security-risks-to-unleash-growth-and-deliver-plan-for-change
- van der Weij, T., et al. (2024). AI Sandbagging. arXiv:2406.07358.
- Yeung, K. (2018). Algorithmic Regulation: A Critical Interrogation. *Regulation & Governance* 12(4): 505–523. DOI 10.1111/rego.12158.
- Yudkowsky, E. (2004). *Coherent Extrapolated Volition*. Singularity Institute.
- Zuboff, S. (2019). *The Age of Surveillance Capitalism*. PublicAffairs.
