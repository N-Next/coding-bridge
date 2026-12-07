# coding-bridge-skills

双角色编码协作 skill 组:总监(方案/派发/验收/归因) + 工人(黑板协议施工),通过项目内 `.bridge/` 文件信箱异步协作。内置 5 个子 skill,主文件只做路由,按需加载省上下文。

## 结构

```
coding-bridge/            ← 唯一需要安装的目录
  SKILL.md                主路由:选角色 → 选模式,选中才读对应文件
  roles/
    director.md           总监协议(需求/方案/出卡/派发[Pi CLI 或宿主子 Agent]/验收/归因;开工先建/更新图谱)
    worker.md             工人执行协议(一次会话一张卡,读完交付即退出)
  archive/v1-gui-blackboard/  GUI 常驻工人旧架构(停用,仅备查)
  skills/
    i-have-adhd/          总监对用户的默认沟通风格(先结论、少技术腔、报进度;MIT)
    ponytail/             懒 senior 纪律(vendor: DietrichGebert/ponytail, MIT)
    design-taste-frontend/ 反 AI 通货前端(vendor: changemaner/design-taste-frontend, MIT,含 30 套品牌素材库)
    egm/                  需求确认/设计评审(vendor: google/elephant-goldfish-model, Apache-2.0,运行子集)
    graphify/             项目图谱使用纪律 + bootstrap.sh(开工一键自检/安装 graphify CLI)
```

## 架构

当前架构:**黑板协议不变,执行通道二选一**——总监按卡后台调起工人,工人无头即抛,无监听/心跳/计划任务。两条通道共用同一套黑板、任务卡、验收与归因协议:

- **Pi CLI(默认)**:`pi -p --skill roles/worker.md` 拉起,一 stream 一会话(stream = 模块/特性 slug),同名 session-id 自动续接,stream 级上下文复用。需环境有 pi CLI 与模型。
- **宿主子 Agent**:harness 的子代理工具(如 Agent)后台拉起,prompt 给 worker.md 路径照读执行,每张卡冷启动,无跨卡会话,状态全靠黑板交接。适合 pi 不可用或用户/平台要用多 agent 协同架构(如 DeepSeek 协同)的场景。

通道由用户指定,或总监按可用性选择,结论记录在 `.bridge/plan.md` 头部 `executor: pi|subagent` 一行。GUI 常驻工人旧版(v1,远端 tag `v1-gui-blackboard`)已归档 `coding-bridge/archive/`,不再使用。

## 模式与渐进加载

主 `SKILL.md` 只放路由表:总监沟通(i-have-adhd,默认) / 头脑风暴(EGM 需求确认) / 设计起草与评审 / 前端模式 / 项目图谱 / ponytail 懒纪律。选中哪个模式才读哪个文件,没选中的一行不进上下文。

流水线:EGM 钉需求 → 总监写方案(ponytail 阶梯) → 工人施工(ponytail + 前端模式) → graphify 贯穿全程(开工建图、接班查图、验收通过才收编进图谱)。

## 安装

把 `coding-bridge/` 整个目录拷到各 agent 的 skill 目录(如 `~/.agents/skills/coding-bridge/` 或 `~/.dsh/skills/coding-bridge/`),总监端与工人端装同一份,各自按角色读 `roles/` 下的文件。走 Pi CLI 通道时需 pi CLI 可用;走宿主子 Agent 通道时只需 harness 支持子代理,无需 pi。graphify CLI 不用预装:总监开工第 0 步会跑 `skills/graphify/bootstrap.sh` 自检自装(幂等);也可手动 `uv tool install graphifyy`。

## 协作黑板(项目根目录)

```
.bridge/
  plan.md / tasks/ / done/ / progress/ / questions/ / log.md / STOP / resume.md
```

## 依赖(可选)

- 前端模式额外引用 `~/.agents/_vendor/emil-skills/skills/`(未内置,缺失时跳过对应加成)。

## 许可证

本仓库整体采用 [MIT License](LICENSE)。

`coding-bridge/skills/` 下有四个 vendored 子 skill，各自保留上游许可证，条款以子目录内 `LICENSE` 为准：

| 子目录 | 上游 | 许可证 |
|---|---|---|
| `design-taste-frontend/` | [changemaner/design-taste-frontend](https://github.com/changemaner/design-taste-frontend) | MIT |
| `egm/` | [google/elephant-goldfish-model](https://github.com/google/elephant-goldfish-model) | Apache-2.0 |
| `i-have-adhd/` | [ayghri/i-have-adhd](https://github.com/ayghri/i-have-adhd) | MIT |
| `ponytail/` | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | MIT |

其中 `i-have-adhd` 仅调整了 frontmatter 描述，以便作为 coding-bridge 的总监默认沟通模式。
`graphify/` 只有使用纪律文档，不分发上游代码。
