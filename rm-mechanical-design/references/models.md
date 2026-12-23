# 裁判系统 · 取件与安装

这里收录官方资料中心给出的 14 个三维文件。图传说明书随包提供，其他模块说明书链接到官网，可[一次下载到本地](../assets/NOTICE.md)。下载后优先读 assets/2027/manuals/ 下的对应 PDF。文件原始发布年份跨年，按包内赛季手册安排空间。对比赛机器人，采用当季发放的实际模块。不要把目录中所有零件都装上去。

**日常放置** 先找目标行。把需要的原文件复制到当前项目的外购件目录，用它建安装基准。按该行的图保留插拔、换件、散热和禁遮挡空间。需要避让体时，用单独的辅助草图或包络标识禁入区，排除出采购与质量。官方几何和自制支架分开，避免装配引用指向技能安装目录。无需预先导入整套模型。

| 模块与模型 | 对应资料 | 先处理的机械接口 |
| --- | --- | --- |
| [主控 MC02](../assets/2027/cad/MC02.step) | [说明书](https://bbs-web-static.robomaster.com/8f8bf97cda80448db4840e5be47921de1761018759610/RoboMaster%20%E4%B8%BB%E6%8E%A7%E6%A8%A1%E5%9D%97%20MC02%202019%20%E4%BD%BF%E7%94%A8%E8%AF%B4%E6%98%8E%E4%B9%A6%EF%BC%88%E4%B8%AD%E8%8B%B1%EF%BC%89.pdf) · [§3.3](../assets/2027/Build-2027.pdf#page=49) | 水平安装、屏幕操作、天线净空和航空线 |
| [电源管理 PM02](../assets/2027/cad/PM02.step) | [说明书](https://bbs-web-static.robomaster.com/0863a12fd524467f90628467649f96411761018985887/RoboMaster%20%E7%94%B5%E6%BA%90%E6%A8%A1%E5%9D%97%20PM02%202020%E4%BD%BF%E7%94%A8%E8%AF%B4%E6%98%8E%E4%B9%A6.pdf) · [§3.4](../assets/2027/Build-2027.pdf#page=54) | 安装孔、接头插拔、线束与散热。模型为曲面参考，见下文 |
| [灯条 LI01](../assets/2027/cad/LI01.step) | [说明书](https://bbs-web-static.robomaster.com/88b379724f324db78d9bf731998839a81758944511141/RoboMaster%20%E8%A3%81%E5%88%A4%E7%B3%BB%E7%BB%9F%E7%81%AF%E6%9D%A1%E6%A8%A1%E5%9D%97%E8%AF%B4%E6%98%8E%E4%B9%A6%EF%BC%88CN%26EN%EF%BC%89.pdf) · [§3.5](../assets/2027/Build-2027.pdf#page=59) | 主辅灯可视，辅助灯连线方向 |
| [小装甲 AM02](../assets/2027/cad/AM02.step) · [大装甲 AM12](../assets/2027/cad/AM12.step) | [说明书](https://bbs-web-static.robomaster.com/70ff834a1366481086af577476921cf41761019131997/RoboMaster%20%E8%A3%85%E7%94%B2%E6%A8%A1%E5%9D%97%20AM02%26AM12%202020%20%E4%BD%BF%E7%94%A8%E8%AF%B4%E6%98%8E%E4%B9%A6.pdf) · [§3.6](../assets/2027/Build-2027.pdf#page=61) | 按兵种选，不能用大装甲替换要求的小装甲。重装与步兵、哨兵的遮挡图不同 |
| [装甲支架 A / AH02](../assets/2027/cad/AH02-A.step) · [B / AH01](../assets/2027/cad/AH01-B.step) | [图 3-15](../assets/2027/Build-2027.pdf#page=61) · [装配图](../assets/2027/Build-2027.pdf#page=64) | 按指定支架选型，留底扣装入和顶部工具空间。收录两款不代表可任意互换 |
| [17 mm 测速 SM01](../assets/2027/cad/SM01.step) · [42 mm 测速 SM11](../assets/2027/cad/SM11.step) | [说明书](https://bbs-web-static.robomaster.com/308e27e8bae04ce19cccdcfdc73d82971757053383446/RoboMaster%20%E6%B5%8B%E9%80%9F%E6%A8%A1%E5%9D%97%20SM01%26SM11%202020%20%E4%BD%BF%E7%94%A8%E8%AF%B4%E6%98%8E%E4%B9%A6.pdf) · [§3.7](../assets/2027/Build-2027.pdf#page=69) | 区分两种接口，给原配件、线束和更换路径留空间，17 mm 转接图在 [PDF 88](../assets/2027/Build-2027.pdf#page=88) |
| [场地交互 FI02](../assets/2027/cad/FI02.step) | [说明书](https://bbs-web-static.robomaster.com/d415f43785264149bcdbba451859b4d41758944248657/RoboMaster%20%E5%9C%BA%E5%9C%B0%E4%BA%A4%E4%BA%92%E6%A8%A1%E5%9D%97%20FI02%202020%20%E8%AF%B4%E6%98%8E%E4%B9%A6.pdf) · [§3.8](../assets/2027/Build-2027.pdf#page=78) | 正反面、离地间隙与导体避让，碳板也纳入 |
| [相机图传发送端 VT03](../assets/2027/cad/VT03.stp) | [收发说明书](../assets/2027/manuals/VT03-VT13.pdf) · [§3.9](../assets/2027/Build-2027.pdf#page=80) | 镜头前方、天线、风道和定位模块间距 |
| 图传接收端 VT13 | [收发说明书](../assets/2027/manuals/VT03-VT13.pdf) · [§3.10](../assets/2027/Build-2027.pdf#page=82) | 操作间设备。仅有说明书与示意尺寸，没有独立 VT13 三维件，不用 VT12 代替 |
| [定位 UW01](../assets/2027/cad/UW01.step) · [UWB 支架](../assets/2027/cad/UWB-bracket.prt) | [§3.11](../assets/2027/Build-2027.pdf#page=83) | 顶部净空、刚性连接、与图传外缘距离。支架为原始 PRT，非 SLDPRT |
| [超级电容管理 CM01](../assets/2027/cad/CM01.stp) | [说明书](https://bbs-web-static.robomaster.com/ed6ca026879443fe85e9696797a513911758944400885/RoboMaster%20%E8%B6%85%E7%BA%A7%E7%94%B5%E5%AE%B9%E7%AE%A1%E7%90%86%E6%A8%A1%E5%9D%97%20CM01%20%E4%BD%BF%E7%94%A8%E8%AF%B4%E6%98%8E.pdf) · [§3.12](../assets/2027/Build-2027.pdf#page=85) | 区分管理模块和电容本体。考虑热缩管、检录接口和取出空间 |

## 已知差异

- 本包 13 份 STEP/STP 均可由独立几何内核读取。PM02 在该次读取中仅为曲面，未识别到封闭实体，且与资料中心历史 PM01 的附件内容相同。不可据此判断实体干涉、质量或两代接口互换。需要布置时优先依照安装图预留。其余模型读出实体不代表所有附属面都闭合。
- UWB 支架保留原格式，未在 SW 里实装过。图传接收端未取得对应三维件。禁遮挡范围在[安装图与速查](referee-layout.md)中，普通外形模型未附带整套规则避让体。模型中的线缆形态、颜色、质量和出厂姿态不能代替实际布置。
- 模型来自[官方裁判资料中心](https://bbs.robomaster.com/wiki/20204847/804050)。原文件名和出处见[资料来源表](../assets/sources.json)。只在需要某件时看对应行，版本比对与资料更新由队员自行处理。
