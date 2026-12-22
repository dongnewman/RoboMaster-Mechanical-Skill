# RM机械失业指南大全

> SOLIDWORKS：未检测到干涉。<br>
> 内六角扳手：那我从哪儿进？

这是给 RoboMaster 机械组用的 **Codex Skill**。起因是每开一个新对话，我都得把这几句话再说一遍。

“用杯头。普通垫片别加。两块侧板的轴距别动。还有，**别给我把每个点的 XY 坐标都标上去**。”

后来干脆写进了 [SKILL.md](rm-mechanical-design/SKILL.md)。以后新队员接手，至少知道哪几句是师兄说过八百遍的。

[下载 ZIP](https://github.com/dongnewman/RoboMaster-Mechanical-Skill/archive/refs/heads/main.zip) · [快速使用](快速使用.md) · [改成你们队的习惯](rm-mechanical-design/references/team.md) · [裁判系统模型索引](rm-mechanical-design/references/models.md)

## 开了四个减重窗，怎么还重了 19.36 克？

快换机构上面原来有两根方铝。有人提议，合成一整件吧，外面一圈框，中间打个 X。

![快换上框方案示意，从左到右为两根方铝 24.31 g、未开窗整板 64.81 g、X 筋框 43.67 g](docs/x-frame.svg)

跟中间那块整板比，四个窗铣掉了 **21.14 g**。跟车上原来那两根方铝比，**多了 19.36 g**。

所以你要是只想减重，左边那两根先别扔。

我更喜欢这版的另一个细节。想把 X 筋加宽，打开草图，双击「交叉筋水平宽」，把 6 改成 7，四个窗跟着变。试完改回 6，体积也回去了。全程没找过一个点的坐标。

<details>
<summary>展开看试改记录，以及这根筋到底有多宽</summary>

| SOLIDWORKS 试改 | 水平宽 | 垂直于 45° 斜筋的宽度 | 实体体积 |
| --- | ---: | ---: | ---: |
| 初始 | 6 mm | 4.24 mm | 16,174.19 mm³ |
| 加宽 | 7 mm | 4.95 mm | 16,744.19 mm³ |
| 恢复 | 6 mm | 4.24 mm | 16,174.19 mm³ |

这里量的是两条平行斜边之间的水平距离，实际筋宽要除以 √2。这也是为什么尺寸名里要多写「水平」两个字。

图是重画的示意图。质量按 CAD 体积和铝材密度 2.70 g/cm³ 估算，只比较上框这几件。没上秤，也没拿这组数证明刚度提高了。[建模细节](rm-mechanical-design/references/cad-cost.md)

</details>

## 拿什么活试试？

**“这两颗螺丝，我先拧哪颗？”**

电机端面的杯头沿轴向装，轮毂顶丝从侧面进。图里两颗都能放下。真装的时候，得让整颗顶丝从外面进得去，还得给扳手留地方。装完皮带以后能不能复紧，又是下一道题。[装配](rm-mechanical-design/references/assembly.md) · [电机与传动](rm-mechanical-design/references/drive.md)

**“这个小凸台，值一次翻面吗？”**

能用现成方铝就先看库存。要机加，先想想能不能从一面铣完，内角能不能过刀。做承力板想开窗，先说清楚力从哪儿来、往哪儿去，再挑几处下刀。[加工](rm-mechanical-design/references/cad-cost.md) · [开窗](rm-mechanical-design/references/form.md) · [受力](rm-mechanical-design/references/loads.md)

**“图传塞进去了。线呢？”**

[裁判模块安装速查](rm-mechanical-design/references/referee-layout.md) 把接口、插拔空间、遮挡要求和手册页码放在一起。仓库收的是 [2027 赛季资料索引](rm-mechanical-design/references/competition.md)，原件从官方链接取，换赛季手动更新。

## 装上试试

1. [下载压缩包](https://github.com/dongnewman/RoboMaster-Mechanical-Skill/archive/refs/heads/main.zip) 并解压。只把里面的 `rm-mechanical-design` 文件夹复制到 `~/.codex/skills/`。配置过 `CODEX_HOME` 的放到它下面的 `skills/`。已有同名技能先留好自己的修改。
2. 确认能看到 `skills/rm-mechanical-design/SKILL.md`。新开 Codex 对话，附上要改的装配体路径，试试这句。

```text
$rm-mechanical-design 把这对侧板的安装孔距做成一个尺寸，两边跟着改。
轴距别动，电机这边的出线口也留着。改完在 SOLIDWORKS 里打开给我看，
顺便告诉我，下次我自己改哪个尺寸。
```

要实际改图，运行 Codex 的机器得能操作 SOLIDWORKS。这套技能负责告诉它怎么干活，仓库里只带了一个可选的[只读预检脚本](rm-mechanical-design/scripts/Test-SwWorkspace.ps1)。你正在改的图先留在原窗口，助手在[独立副本](rm-mechanical-design/references/solidworks.md)里动手。

默认只处理你点名的活。全行程扫查、整机仿真和逐件验收，想做哪项再单独说。[人工检查清单](rm-mechanical-design/references/manual-checks.md)也留了一份。

---

你们队要是有那种「每年都得重新讲一遍」的规矩，欢迎[来写一条](https://github.com/dongnewman/RoboMaster-Mechanical-Skill/issues)。最好顺手讲讲，当年是哪颗螺丝让你记住了它。
