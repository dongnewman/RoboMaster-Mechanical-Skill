# 第三方资料说明

本仓库的 MIT 许可仅涵盖作者原创的技能指令、设计笔记和脚本。安装或转交技能时，请一并保留仓库根目录的 LICENSE 和本说明。

`2027/` 中的模型、规则、手册和协议来自 RoboMaster 官方资料中心，版权和其他权利归各自权利人所有。原件不适用仓库的 MIT 许可。资料用于 RoboMaster 赛事设计与备赛，请遵守原文件中的使用条件。收录资料不代表官方认可本项目。

[来源清单](sources.json) 记录原文件名、下载页、链接、字节数和 SHA-256。清单中的文件名以 `assets/2027/` 为起点。各文件保留原始内容，文件名为方便检索做了简化。

- [RMUC 超级对抗赛](https://bbs.robomaster.com/wiki/20204847/1969149)
- [RMUL 高校联盟赛](https://bbs.robomaster.com/wiki/20204847/1969150)
- [通信协议](https://bbs.robomaster.com/wiki/20204847/1969151)
- [裁判系统](https://bbs.robomaster.com/wiki/20204847/804050)

本项目提供固定版本，规则解释与检录以对应赛事组委会发布为准。

## 手动补齐说明书

14 个三维文件、6 份赛事文件和 VT03 / VT13 说明书都在仓库中。裁判系统用户手册 V1.5 和另外 7 份模块说明书有单独的转载要求。可按原厂使用条件，从[模型索引](../references/models.md)和[赛季索引](../references/competition.md)单独打开，或在装有 Python 3.8+ 的 Windows 电脑上解压后双击 [补齐说明书.cmd](../../补齐说明书.cmd)。也可以在仓库根目录执行以下命令。

    python rm-mechanical-design/scripts/fetch_manuals.py

脚本直接读取官方地址，使用标准库，无需安装依赖。文件保存在技能目录内的 assets/2027/ 和 assets/2027/manuals/，名称见[来源清单](sources.json)。遇到不同版本会保留本地文件。平时使用技能不会自动运行脚本或联网更新。
