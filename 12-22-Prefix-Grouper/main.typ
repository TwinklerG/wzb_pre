#import "../touying-nju/lib.typ": *

#show: nju-theme.with(
  config-info(
    title: "Prefix Grouper: Efficient GRPO Training through Shared-Prefix Forward",
    author: "Zikang Liu, Tongtian Yue, Yepeng Tang, Longteng Guo, Junxian Cai, Qingbin Liu, Xi Chen, Jing Liu",
    institution: [Institute of Automation, Chinese Academy of Sciences\
      School of Artificial Intelligence, University of Chinese Academy of Sciences\
      School of Computer Science and Technology, Beijing Jiaotong University\
      Basic Algorithm Center, Tencent\ ],
    subtitle: "论文阅读分享——龚亮",
    date: datetime(year: 2025, month: 12, day: 12),
  ),
)

#set text(size: 18pt)

#title-slide()

#outline-slide()

= 背景与问题

== GRPO简介
- Group Relative Policy Optimization (GRPO) 在强化学习中用于优化大模型策略
- 通过比较同一输入下的多个候选输出，基于相对排名更新策略
- 优势：降低梯度方差，提高训练稳定性

#image("assets/image.png", height: 240pt)

== 存在的问题
- 每个候选输出共享长前缀（如指令、上下文）
- 标准GRPO：前缀在每个候选中重复编码 → 计算冗余，内存消耗大
- 长上下文场景下成为瓶颈

#align(right)[#image("assets/image-1.png", height: 240pt)]

= 方法：Prefix Grouper

== 核心思想
- *Shared-Prefix Forward*：前缀只编码一次
- 重构注意力机制为两步：
  1. 前缀自注意力更新
  2. 后缀查询，前缀+后缀作为键值
- 保持梯度可回传，训练等价于标准GRPO

#image("assets/image-2.png", height: 180pt)

== 算法实现
#grid(
  columns: (1fr, 1fr),
  [
    - 输入拼接：\[P; R1; R2; ...; RG\]
    - Grouped Attention：
      - `O_prefix = Attn(Q_prefix, K_prefix, V_prefix)`
      - `O_suffix = Attn(Q_suffix, K_prefix+suffix, V_prefix+suffix)`
    - 理论保证：前向输出与梯度完全等价
  ],
  [
    #image("assets/image-3.png", height: 320pt)
  ],
)


= 理论分析与优势

== 梯度等价性
#grid(
  columns: (3fr, 2fr),
  [
    - 证明：Prefix Grouper 与标准GRPO在所有参数上的梯度一致
    - 优化动态与最终性能保持不变
    #image("assets/image-5.png")
  ],
  [
    #image("assets/image-4.png", height: 320pt)
  ],
)


== 计算复杂度
#grid(
  columns: (1fr, 1fr),
  [
    - 当前缀长度 ≫ 后缀长度时，FLOPs 降至 *1/G*
    - 支持更大组大小，提升可扩展性
  ],
  [
    #image("assets/image-6.png", height: 320pt)
  ],
)

= 实验结果

== 计算与内存消耗

#grid(
  columns: (1fr, 1fr),
  rows: (0.5fr, 1fr),
  [
    - FLOPs显著降低（图2）
    - GPU内存占用减少（图3）
    - 长前缀场景下优势更明显
  ],
  [
    #figure(numbering: none, caption: "计算开销FLOPs降低")[#image("assets/image-8.png", height: 200pt)]
  ],

  [
    #figure(numbering: none, caption: "内存使用降低")[#image("assets/image-7.png", height: 200pt)]
  ],
  [

  ],
)


== 性能保持
#grid(
  columns: (1fr, 1fr),
  [
    - 与标准GRPO性能一致，无精度损失
  ],
  [
    #image("assets/image-9.png", height: 320pt)
  ],
)


= 总结与展望
- Prefix Grouper：高效、可插拔、兼容现有GRPO架构
- 提升长上下文任务的训练效率
- 可扩展至多QA评测等共享前缀场景

#slide[
  #align(center + horizon)[
    #text(size: 48pt)[感谢垂听，恳请批评指正]
  ]
]
