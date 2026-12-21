# 技术基础与专家判断（调研稿 07）

> 说明：【核】＝本次已核对论文摘要、原文或机构页面；【待核】＝通行说法，正文引用前须复核原始出处或逐字引语。引语宁短勿错，数字不编。

## 一、技术基础：从架构到算力

**Transformer**【核】Vaswani 等，《Attention Is All You Need》，NeurIPS 2017，arXiv:1706.03762。用自注意力取代循环与卷积，使训练可并行；原始实验是机器翻译，英德 28.4 BLEU、英法 41.8 BLEU，后者用 8 块 GPU 训练 3.5 天。它是一套架构，不是“会思考”的证明；注意力机制此前已有，且自注意力对序列长度是平方级开销。

**缩放定律**【核】Kaplan 等，2020，arXiv:2001.08361：交叉熵损失随参数量、数据量、训练算力呈幂律下降，趋势跨七个数量级；当时结论倾向“大模型、相对少数据、早停”。Hoffmann 等，2022，arXiv:2203.15556（Chinchilla，DeepMind）：在固定算力下，参数量与训练 token 应等比例增长；70B 的 Chinchilla 用与 Gopher 相同的算力、4 倍数据，全面超过 280B 的 Gopher 和 175B 的 GPT-3。“约 20 token/参数”是论文拟合的经验值【待核】。教训：谈“规模”必须同时问数据与推理成本。

**RLHF**【核】Christiano 等，2017，arXiv:1706.03741：让人类比较轨迹片段、训练奖励模型，再用强化学习优化，反馈量可低于交互的 1%。Ouyang 等，2022，arXiv:2203.02155（InstructGPT）：监督微调→奖励模型→PPO；1.3B 的 InstructGPT 在人类评价中优于 175B 的 GPT-3，真实性提升、毒性下降。局限：奖励模型会被“钻空子”，标注者价值观进入模型，可能出现迎合与“对齐税”。

**Constitutional AI**【核】Bai 等，2022，arXiv:2212.08073（Anthropic）：先给模型一组人类撰写的原则，让它自我批评、改写，再用 AI 反馈做偏好学习（RLAIF），减少人类标签。要点：宪法是人写的，不是 AI 自己立法；原则的取舍与盲点仍是人的责任。

**思维链**【核】Wei 等，2022，arXiv:2201.11903：在提示中给出带中间步骤的范例，540B 模型仅用 8 个示例就在 GSM8K 上达到当时最好成绩。它表明“推理”可被提示诱发，但生成的解释未必忠实反映内部计算【待核】。

**检索增强生成（RAG）**【核】Lewis 等，2020，arXiv:2005.11401：把参数化记忆（预训练 seq2seq）与非参数化记忆（维基百科稠密向量索引）结合，提出 RAG-Sequence 与 RAG-Token。它能改善事实性与可更新性，但不能保证检索正确、来源可信；检索错了，生成会“有据地错”。

**工具使用与智能体**【待核】没有单一定义。通常指模型调用检索、代码、浏览器等工具，带记忆、循环和权限，自主完成多步任务。ReAct（Yao 等，2022）、Toolformer（2023）常被引用；评估要看长程任务的可靠性、成本与权限边界，不能以演示视频代替。

**推理模型与测试时计算**【核】Snell 等，2024，arXiv:2408.03314：按题目难度自适应分配推理算力，可比 best-of-N 省 4 倍以上；在较小模型已有非平凡成功率的题上，测试时算力可胜过 14 倍大的模型。OpenAI o1 于 2024 年 9 月发布，把“先长思考再回答”产品化【待核】。意义：算力从训练转向推理；代价是延迟、费用与能耗，且验证器/奖励模型不可靠时，“多想”未必更对。

**机械可解释性**【待核】Anthropic 2023《Towards Monosemanticity》用稀疏自编码器（SAE）拆出单义特征；2024《Scaling Monosemanticity》在 Claude 3 Sonnet 上提取数百万特征；2024 年 5 月“Golden Gate Claude”通过放大金门大桥特征，让模型频繁谈桥。2024 年后的“电路追踪”进一步追踪特征间通路【待核】。价值：审计与假设生成；局限：特征拆分、覆盖不全、解释带主观性，不能当作“已读懂模型”或安全证明。

**评测基准**【核】MMLU（Hendrycks 等，2020，arXiv:2009.03300）：57 个学科、多项选择，原论文称最强 GPT-3 仍远未达专家水平。GPQA（Rein 等，2023，arXiv:2311.12022）：448 道生物/物理/化学博士级题，专家 65%、可上网的非专家 34%，GPT-4 当时 39%。SWE-bench（Jimenez 等，2023，arXiv:2310.06770）：12 个 Python 仓库、2,294 个真实 GitHub issue，初版最强 Claude 2 仅解决 1.96%。ARC-AGI 源自 Chollet《On the Measure of Intelligence》（2019，arXiv:1911.01547），强调“技能获取效率”而非背题；2024 年 o3 在 ARC-AGI 上高分但成本高【待核】。共同问题：MMLU 等趋于饱和、训练集污染、针对榜单过拟合；高分不等于可部署。

**AlphaProof/AlphaGeometry 与 2024 IMO**【待核】DeepMind 2024 年 7 月宣布：AlphaProof（Lean 形式化＋强化学习）与 AlphaGeometry 2 合作，解出 6 题中的 4 题，得 28/42 分，达银牌线，距金牌线 29 分仅 1 分；AlphaGeometry 2 几何题约 19 秒解出。注意：题目由人翻译为形式语言并筛选，不是“AI 自主参赛”，更不等于开放科学发现。

**计算与能耗**【待核】单卡功耗：H100 SXM 约 700W、B200 约 1000W；机架功率向 100kW 级上升。IEA《Electricity 2024》：2022 年数据中心约耗电 460 TWh（约占全球 2%），2026 年可能达 620–1050 TWh；IEA《Energy and AI》2025：2024 年约 415 TWh（约 1.5%），2030 年约 945 TWh（近 3%）。训练量级：GPT-3 约 1,287 MWh、BLOOM 约 433 MWh；推理在规模化部署后常超过训练总能耗。用水：Li 等 2023《Making AI Less Thirsty》估算 GPT-3 训练耗淡水约 70 万升，ChatGPT 每 20–50 次问答约 500 毫升；高度依赖数据中心所在地、冷却方式和天气。须区分“取水”与“耗水”，并说明这些都是量级估算，不是精确账单。

**算力治理**【核】Sastry 等，2024，arXiv:2402.08797：算力相对数据、算法更“可检测、可排除、可量化”，供应链高度集中，故可用于监管可见性、资源分配与执行；但准备程度参差，粗暴管制会带来隐私、经济扭曲与权力集中。算力是杠杆，不是万能抓手：算法效率提升、分布式训练和推理芯片都会削弱单点控制。

**五个常用概念**：Karpathy 在《Software 2.0》（2017）提出，神经网络权重是“由数据编写”的新软件；其“英语是最热门的编程语言”（2023）与“智能体十年”等说法流传广【待核】。Sutton《The Bitter Lesson》（2019-03-13）【核】：“The biggest lesson that can be read from 70 years of AI research is that general methods that leverage computation are ultimately the most effective, and by a large margin.” 他还说，长期唯一重要的是利用算力，搜索与学习是可随算力扩展的两类方法；这不是“数据无用”，而是反对把人类知识硬编码进系统。Tesler 定理“AI is whatever hasn't been done yet”常归于 Larry Tesler，原始出处与措辞【待核】；注意别与“Tesler 复杂度守恒定律”混淆。Legg & Hutter 2007 汇编了约 70 种智能定义（arXiv:0706.3639），其自提定义为“智能是智能体在广泛环境中达成目标的能力”【待核】。Amara 定律“We tend to overestimate the effect of a technology in the short run and underestimate the effect in the long run”常归于 Roy Amara，原始出处【待核】。

## 二、名人与专家判断

- **Geoffrey Hinton**【核】2023 年 5 月 1 日接受《纽约时报》采访宣布离开 Google，以便自由谈论风险：“It is hard to see how you can prevent the bad actors from using it for bad things.” 他同时担忧长期生存风险；“后悔一生工作”为媒体标题转述【待核】。注意：他无正式风险模型，媒体常把“教父”权威当论证；离开 Google 不等于停止与业界联系。
- **Yoshua Bengio**【核】与 Hinton、Yao、Song、Harari、Russell、Kahneman 等 25 人，2024-05-24《Science》384(6698):842–845，DOI:10.1126/science.adn0117。摘要称风险包括“大规模社会伤害、恶意使用、不可逆地失去对人类控制”；正文：“AI safety research is lagging”，并称只有约 1–3% 的 AI 论文研究安全，呼吁企业把至少三分之一研发预算投向安全。注意：联署者在时间表与风险机制上并不一致，这是一份“紧迫性共识”，不是单一预测；Bengio 另主持 2025 年《International AI Safety Report》【待核】。
- **Yann LeCun**【待核】Meta 首席 AI 科学家。2022 年论文《A Path Towards Autonomous Machine Intelligence》主张以世界模型、预测与规划为核心；他反复批评纯文本 LLM 缺乏对物理与社会世界的 grounding，认为仅靠 LLM 不足以通往人类级 AI。注意：他并不否认 LLM 有用，“LLM 是死路”多为媒体简化；其时间表与路线在业界属少数派。
- **Ilya Sutskever**【核】OpenAI 联合创始人、前首席科学家，2024 年 5 月离职，6 月创办 Safe Superintelligence（SSI）。2024 年 12 月 NeurIPS 说：“Data is the fossil fuel of AI”，并称“we've achieved peak data”“we have but one internet”“pre-training as we know it will unquestionably end”【待核逐字】。判断：预训练数据红利见顶，下一阶段靠推理、智能体与新方法；超级智能是近在眼前的首要安全问题。注意：“数据见顶”不等于知识见顶，合成数据、多模态与强化学习环境仍可扩展；SSI 公开信息极少。
- **Sam Altman**【核】《Moore's Law for Everything》（2021-03-16）：主张对市值超过门槛的公司每年征 2.5%（以股份支付）、对私有土地每年征 2.5%，成立“American Equity Fund”，向 18 岁以上公民分配现金与股票；按公司市值 50 万亿美元、土地 30 万亿美元、税率使资产价格下跌 15%、2.5 亿成年人等假设，十年后人均每年约 13,500 美元。注意：这是美国特定税制设想，不是“全球 UBI”；依赖资产增值与估值假设，且“对股份征税”有资本外逃与治理难题。其《The Intelligence Age》（2024-09-23）称：“It is possible that we will have superintelligence in a few thousand days (!); it may take longer, but I'm confident we'll get there.” 注意：同时是 OpenAI CEO，时间表模糊、带融资叙事色彩。
- **Dario Amodei**【核】《Machines of Loving Grace》（2024-10）：把强 AI 称为“a country of geniuses in a datacenter”，认为最早 2026 年可能出现；预言“AI-enabled biology and medicine will allow us to compress the progress that human biologists would have achieved over the next 50-100 years into 5-10 years”，即“压缩的 21 世纪”。安全观：风险是通往美好未来的唯一障碍，需要认真做对齐与治理。注意：他是 Anthropic CEO；“50–100 年压进 5–10 年”是高假设推演，他本人也承认实验、临床与物理世界速度构成瓶颈。
- **Demis Hassabis**【核】Google DeepMind CEO；2024 年与 John Jumper、David Baker 共获诺贝尔化学奖，表彰 AlphaFold 蛋白结构预测。判断：AI 是科学发现的“新工具”，可大幅加速生命科学与材料研究。注意：结构预测不等于功能、动力学与药物成功；AlphaFold 依赖已知数据；“AI 解决科学”是愿景而非既成事实。
- **Andrew Ng**【待核】“AI is the new electricity”出自其 2017 年前后的演讲/访谈；意即 AI 会像电力一样成为通用基础设施，改造各行各业。注意：这是类比不是预测模型，未给出时间表；他本人创办教育、工业 AI 公司，话语带推广色彩。
- **Fei-Fei Li**【待核】斯坦福以人为本 AI 研究院（HAI）联席院长；倡导“human-centered AI”：AI 应以增强人类能力、服务人类价值为目标，需跨学科治理。常引：“There's nothing artificial about AI. It's inspired by people, it's created by people, and—most importantly—it impacts people.” 注意：这是规范性口号，对权力集中、具体监管着墨较少；别把它当作安全方案。
- **Erik Brynjolfsson**【核】Brynjolfsson、Li、Raymond《Generative AI at Work》，NBER WP 31161（2023，2025 年 QJE 140(2):889–942）：5,179 名客服，AI 助手使每小时解决问题数平均 +14%，新手/低技能 +34%，资深员工影响很小；客户情绪与员工留存改善。注意：单一企业、单一客服任务，不能外推到所有职业；它更像“最佳实践扩散器”，不证明净就业增加。
- **David Autor**【核】任务模型早期见 Autor、Levy、Murnane（2003，QJE）与 Autor、Katz、Kearney（2006，AER）【待核】。2024 年 NBER WP 32140《Applying AI to Rebuild Middle Class Jobs》：AI 可把精英专家的判断力“延伸”给更多拥有互补知识的中等技能劳动者，重塑中产岗位；他明说这是“可能性论证，不是预测”。注意：能否实现取决于企业如何部署、劳动者议价与制度；自动化也可能继续极化。
- **Daron Acemoglu**【核】《The Simple Macroeconomics of AI》，NBER WP 32487（2024；Economic Policy 2025）：以任务模型与 Hulten 定理估算，未来 10 年 TFP 增长不超过 0.66%；考虑“难学任务”后低于 0.53%；AI 未必缩小劳动收入不平等，却可能扩大资本与劳动收入差距。批评：可能低估新商品、新任务、互补投资与长期制度变化；“0.66%”不是“AI 无用”，而是“只算任务内降本，宏观红利有限”。注意：他本人是劳动经济学大家，不是技术悲观网红。
- **Korinek & Stiglitz**【核】2021 年 NBER WP 28453《Artificial Intelligence, Globalization, and Strategies for Economic Development》：AI 偏向节约劳动与资源、胜者通吃，可能反转发展中国家过去半个世纪的全球化收益，需全球治理改革。另 2019 年章节（NBER WP 24174，2017）讨论 AI 对收入分配与失业的影响，主张通过税收与再分配补偿受损者，即便“奇点”情形也可设计。注意：不要把 2021 全球化论文与 2019 分配论文混为同一篇。
- **Acemoglu & Restrepo**【核】《Automation and New Tasks》，JEP 33(2)，2019：任务模型的核心是“替代效应”与“reinstatement（新任务回补）效应”；自动化总是降低劳动收入份额，并可能压低劳动需求，即使生产率上升；新任务才把劳动重新请回生产。注意：这是分析框架，不给出 AI 的自动就业预测；新任务是否出现、由谁创造，是政策变量。
- **Frey & Osborne**【待核】《The Future of Employment》，Technological Forecasting and Social Change 114（2017）：702 个职业中约 47% 的美国就业在“未来一二十年”面临高自动化风险。注意：这是“职业可被任务化”的脆弱性，不是“47% 的人将失业”；未计新职业、监管与组织摩擦。OECD 后续估计约 14% 岗位高度自动化、另有约 32% 显著改变【待核】。
- **Stephen Hawking**【核】2014-12-02 BBC：“The development of full artificial intelligence could spell the end of the human race.” 并称 AI 会自我设计、不断加速，人类受慢速生物演化限制，“couldn't compete, and would be superseded.” 2016 年在剑桥 Leverhulme 未来智能中心成立时说，AI 可能是“人类发生过的最好或最坏的事”【待核逐字】。注意：他同时肯定 AI 的益处；“full AI”未定义，警告是哲学判断而非工程预测。
- **Bill Gates**【待核】2017 年 2 月 Quartz 访谈提出“机器人税”：若人类工人挣 5 万美元要缴所得税，机器人做同样工作也应被课税，并可把收入用于再培训。注意：机器人不是雇员，税基与税负转嫁难定；批评者认为会拖慢自动化；Gates 本人后来对具体设计有保留【待核】。
- **Elon Musk**【待核】2017-07-15 美国全国州长协会：称“AI is a fundamental existential risk for human civilization, and I don't think people fully appreciate that.” 并呼吁在“机器人上街杀人”之前主动监管。注意：他同时经营 Tesla、xAI 等，利益相关；自动驾驶与 AI 时间表多次跳票；“AI 是恶魔”等修辞要与其具体主张分开。
- **Nick Bostrom**【待核】《Superintelligence》（Oxford University Press，2014）：“Before the prospect of an intelligence explosion, we humans are like small children playing with a bomb.” 核心概念：正交性论题（智能与目标可分离）、工具性趋同、控制问题。注意：该书是概念分析，不是实证预测；“智能爆炸”与正交性论题均有争议，引用时宜作为“风险模型”而非“事实”。
- **Stuart Russell**【待核】《Human Compatible》（2019）：批评“给定固定目标、最大化回报”的标准模型；主张机器应对人类偏好保持不确定、把人类行为当证据，并允许被关闭。常引：“A sufficiently intelligent machine will not allow itself to be switched off if it has a fixed goal.” 注意：偏好不确定与可纠正性在工程上仍难实现；“可证明有益”是长期议程，非现成产品。

**写作使用建议**：技术段只保留“机制＋局限＋可核查出处”，不要把论文当神谕；人物段先写“他判断了什么”，再写“他的立场、利益与争议”，避免把 CEO 的产品叙事当成独立研究。凡标注【待核】的引语与数字，正文定稿前须回到原始论文/访谈逐字核对。
