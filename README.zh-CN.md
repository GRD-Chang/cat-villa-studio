# Cat Villa Studio

[English version](./README.md)

> 从零开始设计猫别墅，把模糊想法变成具体布局和 OpenSCAD 模型。

如果你想做一个猫别墅，但总是停在模糊想法、泛泛的柜体草图，或者模型一渲染出来就发现不对，那这个仓库就是给你用的。

它帮你把一个说不清楚的想法，推进成一个真的可以拿来讨论和检查的方案：先梳理真实使用需求，再生成初版布局，最后落成带多视角预览图的 OpenSCAD 模型，再决定要不要继续制作。

Cat Villa Studio 把这条流程整理成可复用的 agent skills、OpenSCAD 工具链和示例资产。

仓库里包含：

- 用于需求挖掘和初版布局设计的 skills
- 用于 OpenSCAD 建模、校验、渲染和导出的 skill
- 示例 `.scad` 模型、渲染图和一份示例下料清单

这不是一个 Web 项目，也不是 npm 包，而是一个面向 agent 工作流的技能和示例仓库。

## 这个仓库能做什么

1. 把“想做个猫别墅”这种模糊想法收敛成具体设计条件。
2. 把确认过的布局方案转成参数化 OpenSCAD 模型。
3. 输出多视角预览图，做视觉复核。
4. 按需要导出 STL，或者继续整理材料清单。

## 包含的 Skills

### `cat-villa-designer`

中文版需求澄清与初版布局设计工作流，适合通过苏格拉底式提问挖掘真实约束，并输出带 ASCII 示意图的首版方案。

路径：[`./.agents/skills/cat-villa-designer`](./.agents/skills/cat-villa-designer)

### `cat-villa-designer-en`

上面流程的英文版本。

路径：[`./.agents/skills/cat-villa-designer-en`](./.agents/skills/cat-villa-designer-en)

### `openscad`

用于 OpenSCAD 建模、语法检查、多视角渲染、参数提取和 STL 导出的工作流。

路径：[`./.agents/skills/openscad`](./.agents/skills/openscad)

## 仓库结构

```text
.
|-- .agents/skills/
|   |-- cat-villa-designer/
|   |-- cat-villa-designer-en/
|   `-- openscad/
|-- examples/
|   |-- cat_villa.scad
|   |-- cat_villa_1000x600x1200.scad
|   `-- renders/
|-- materials/
|   `-- cat_villa_cut_list.csv
`-- skills-lock.json
```

## 示例图

### 紧凑版 1000 x 600 x 1200 mm 猫柜

正视图：

![紧凑版猫别墅正视图](./examples/renders/cat_villa_1000x600x1200/cat_villa_1000x600x1200_front.png)

轴测图：

![紧凑版猫别墅轴测图](./examples/renders/cat_villa_1000x600x1200/cat_villa_1000x600x1200_iso.png)

源模型：[`./examples/cat_villa_1000x600x1200.scad`](./examples/cat_villa_1000x600x1200.scad)

### 更大的多层概念方案

轴测图：

![多层概念方案轴测图](./examples/renders/cat_villa_no_hidden_beams/iso.png)

正视图：

![多层概念方案正视图](./examples/renders/cat_villa_no_hidden_beams/front.png)

源模型：[`./examples/cat_villa.scad`](./examples/cat_villa.scad)

示例下料清单：[`./materials/cat_villa_cut_list.csv`](./materials/cat_villa_cut_list.csv)

## 推荐工作流

### 1. 先问清需求，不要直接建模

先用 `cat-villa-designer` 或 `cat-villa-designer-en`。

这一步的目标是锁定：

- 外部尺寸
- 猫的数量、体型、行动能力和性格
- 必备功能区，比如门厅、猫砂、食水、睡眠、观景
- 哪些区域不能直接连通
- 主动线和猫砂动线

推荐提示词：

```text
使用 $cat-villa-designer 帮我从零设计一个猫别墅。假设我没有设计经验，你需要通过提问帮我梳理真实需求，最后给出一版具体方案和 ASCII 示意图。
```

### 2. 方案确认后，再转成 OpenSCAD

当布局逻辑稳定后，再交给 `openscad`。

推荐提示词：

```text
使用 $openscad 把这份已经确认的猫别墅方案转成参数化 OpenSCAD 模型。保留关键尺寸可调，生成多视角预览图，并完成视觉验证。
```

### 3. 让 Agent 做视觉复核

不要停在“脚本跑通了”。能编译不等于模型就合理，开口位置、攀爬路径、层高比例这些问题，很多都要看图才会暴露。

推荐提示词：

```text
使用 $openscad 帮我对这个猫别墅模型做视觉复核。请生成 front、back、left、right、top 和 iso 多视角预览图，逐个检查模型比例、开口、通道和平台关系，在导出任何文件前先告诉我哪里看起来不对或有风险。
```

## 示例资产

- [`./examples/cat_villa.scad`](./examples/cat_villa.scad)：更大的多层概念方案
- [`./examples/cat_villa_1000x600x1200.scad`](./examples/cat_villa_1000x600x1200.scad)：更接近客厅柜体尺寸的紧凑版方案
- [`./examples/renders/`](./examples/renders)：示例渲染图
- [`./materials/cat_villa_cut_list.csv`](./materials/cat_villa_cut_list.csv)：示例下料清单

## 前置依赖

如果要实际渲染或导出 STL，需要本地安装 OpenSCAD。

```bash
brew install openscad
```

## 适合什么场景

这个仓库适合你在这些场景下使用：

- 想把一个模糊的猫别墅想法变成具体、可讨论的方案
- 想让 agent 给你的不是随手画的柜子，而是更贴近真实使用的设计
- 想把示例模型、渲染图和制作参考放在一个仓库里
- 想在真正开做之前，先通过可视化预览反复迭代方案
