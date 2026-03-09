#import "@preview/showybox:2.0.4": showybox
#set page(paper: "presentation-16-9")
#import "@preview/polylux:0.4.0": *

#set text(size: 21pt, font: "月星楷")
#show link: underline

#slide[
  #align(center + horizon)[
    = 学期总结
    #v(15pt)
    龚亮
    #v(5pt)
    #datetime(year: 2026, month: 3, day: 2).display()
  ]
]

#slide[
  == 上学期规划

  在#link("https://www.nju-link.com/zh/")[NJU-LINK]实验室继续进行一些科研探索（多模态方向）

  把本科阶段选修课学分#strike[修]水完

  参与一些比赛/竞赛活动（大创/挑战杯/CSP/美赛）
]


#slide[
  == 上学期总结

  拉完了，课内学分绩败北，#strike[牢匡我恨你]

  在NJU-LINK某位学长的论文中署名，不过论文现在ICLR、CVPR都收到2分Review，岌岌可危

  大创/挑战杯依旧PPT大战

  CSP300分，比较拉垮

  美赛成绩还没出，但锻炼了Vibe Coding的能力

  临近期末，加入NASA，开始一些科研锻炼，主要是RL4LLM相关内容，阅读了相关的论文，大概了解其工程意义，也对LLM PostTrain有了初步的认知

]

#slide[
  == 后续规划

  #showybox(
    frame: (
      dash: "dashed",
      border-color: red.darken(40%),
    ),
    body-style: (
      align: left,
    ),
  )[
    // 打算以就业为主（如果能获得不错的Offer），不排除继续读研的可能

    目前已经退出NJU-LINK
  ]

  了解当前就业市场的需要，针对性进行一些学习补足

  完成最后三门必修课的学习

  在NASA中继续完成一些科研活动

  维持良好的身体素质，力争大四体测继续保持80以上
]

