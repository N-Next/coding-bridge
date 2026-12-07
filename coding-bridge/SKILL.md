---
name: coding-bridge
description: 双角色编码协作(总监=方案/派发/验收/归因,工人=按卡施工,派发可选 Pi CLI 或宿主子 Agent) + 5 个内置模式:i-have-adhd 对人沟通(总监默认)、EGM 需求头脑风暴、design-taste 前端、graphify 项目图谱、ponytail 懒纪律(用户可选级别)。用户要求实现功能、修 bug、重构、前端页面开发、需求澄清/头脑风暴、了解陌生项目时启用。本体只是路由:先选角色和模式,再读对应文件,不选不读。
---

# Coding Bridge —— 主路由(渐进加载)

本文件只是路由器。**所有厚重内容都在子文件里:只读你选中的角色/模式对应的文件,其余一律不读**——这是省上下文的硬纪律,不是建议。

下文路径全部相对本文件所在目录(安装后通常是 `~/.agents/skills/coding-bridge/`)。

## 第一步:选角色(必读其一)

| 你是谁 | 读 | 干什么 |
|---|---|---|
| **总监**(思考型 agent,不亲手写大段代码) | `roles/director.md` | 需求、方案、出卡、派发(Pi CLI 或宿主子 Agent,可配)、验收、归因;黑板是唯一协作界面 |
| **工人**(被总监调起:Pi CLI 无头即抛,或宿主子 Agent) | `roles/worker.md` | 一次会话一张卡:读卡、实现、自测、写交付报告、退出 |

**总监额外加读一份**:`skills/i-have-adhd/SKILL.md`——这是总监对用户的默认沟通方式:先给下一步或结论,少技术腔,多步工作编号,每轮说明当前进展。用户说"stop adhd mode"或"正常沟通模式"时关闭。

**项目开工固定动作(总监)**:跑 `bash skills/graphify/bootstrap.sh` 装/验 graphify → 项目无 `graphify-out/` 首建、有则 `graphify update .` → 读 `GRAPH_REPORT.md` 再谈方案。GUI 常驻工人旧版(v1)已归档到 `archive/`,不再使用。

黑板速览:项目根目录 `.bridge/` 下放 `plan.md / tasks/ / done/ / progress/ / questions/ / log.md / STOP / resume.md`;一条消息一个文件,只追加不覆盖。细节全在角色文件里。

## 第二步:选模式(用到才读,不碰的一行都不读)

| 模式 | 什么时候进 | 读哪个文件 |
|---|---|---|
| **头脑风暴(需求确认)** | 需求还模糊,要先把"要什么"钉死再动工。总监主持 | `skills/egm/skills/egm-brainstorm/SKILL.md`,用法先看 `skills/egm/README.md` |
| **设计起草 / 评审** | brief 落成正式设计文档;新鲜眼睛评审方案/文档 | `skills/egm/skills/egm-draft/SKILL.md` / `skills/egm/skills/egm-review/SKILL.md`(其余 4 个 EGM 流程见 `skills/egm/README.md` 的表) |
| **前端模式** | 任务卡标了"模式: 前端",或做 landing/作品集/改版 | `skills/design-taste-frontend/SKILL.md`(反 AI 通货:30 套真实品牌素材库 + 选型管线 + 交付前 QA 门) |
| **项目图谱** | 接手新项目/新会话先建图读图;验收通过后收编进图谱 | `skills/graphify/SKILL.md`(+ `bootstrap.sh` 一键装 CLI;接班先查图谱,验收过才更新) |
| **ponytail 懒纪律** | **默认自带,写方案/写代码前必读**(52 行,最便宜的一份)。级别用户可选:`lite`/`full`(默认)/`ultra`/`off`,总监把结论记进 `plan.md` 头部,工人照级执行 | `skills/ponytail/SKILL.md` |

## 内置子 skill 清单(都在本包内,断网/换机不失联)

| 目录 | 来源 | 许可证 |
|---|---|---|
| `skills/i-have-adhd/` | [ayghri/i-have-adhd](https://github.com/ayghri/i-have-adhd)(总监默认沟通模式,frontmatter 描述有适配) | MIT |
| `skills/ponytail/` | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | MIT |
| `skills/design-taste-frontend/` | [changemaner/design-taste-frontend](https://github.com/changemaner/design-taste-frontend) | MIT |
| `skills/egm/` | [google/elephant-goldfish-model](https://github.com/google/elephant-goldfish-model)(运行文件子集,适配说明见其 README.md) | Apache-2.0 |
| `skills/graphify/` | 自建 wrapper + bootstrap.sh;[Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify) 是外部 CLI,不随包分发 | — |

模式间的关系:EGM 钉需求 → 总监写方案(ponytail 阶梯) → 工人施工(ponytail + 前端模式) → graphify 贯穿全程(开工建图、接班查图、验收过才收编)。一条流水线,各取所需。
