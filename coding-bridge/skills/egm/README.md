# EGM(Elephant-Goldfish Model)在本包中的用法

来源:[google/elephant-goldfish-model](https://github.com/google/elephant-goldfish-model)(Apache-2.0,LICENSE 在本目录)。
只搬运了运行时需要的文件:`agents/`(Goldfish 评审人格)+ `skills/`(7 个流程 skill),并对路径引用做了适配(删掉 Codex/Claude 专属指引行、`agents/` 引用改为 `../../agents/`)。

## 它是什么

- **Elephant** = 持有项目上下文、负责起草方案的角色(在 coding-bridge 里就是**总监**)。
- **Goldfish** = 没有对话历史的"新鲜眼睛"评审者:只读文档和它引用的源码,专门挑未言明的假设、盲区与风险。
- 用户的猜测基本正确:它的核心价值就是**动工前把需求/设计钉死**——先开放式追问澄清,再派多个新鲜子 agent 并行挑刺,迭代到方案经得起审查为止。除此之外还有漂移报告、既有代码文档化等能力。

## 在本体系里怎么跑 Goldfish 评审

EGM 的评审依赖"全新上下文的子 agent"。带子 agent 工具的宿主(如 Kimi Code 的 **Agent 工具**)这样跑:

- 每个 Goldfish = 一次 `Agent` 调用(评审源码用 `explore`,要动手查改用 `coder`,纯读文档用 `plan`)。
- prompt 里写清:**先读人格文件** `skills/egm/agents/<name>.md`(相对本 README 所在目录),**再按它评审目标文档**;把 EGM skill 里给出的 prompt 原样附上。
- 子 agent 天然无本会话历史,符合 Goldfish 定义。**没有子 agent 能力时不得在同一个上下文里假装评审**——那是自欺欺人,直接告诉用户做不了。

## 7 个 skill 怎么选

| 文件 | 用途 |
|---|---|
| `skills/egm-brainstorm/SKILL.md` | 需求还模糊时:多轮开放式追问 → 钉死假设 → Goldfish 并行挑刺 → 产出 `concepts_brief.md` |
| `skills/egm-draft/SKILL.md` | brief 成形后落成正式设计文档(逐节与用户确认) |
| `skills/egm-review/SKILL.md` | 五阶段新鲜眼睛评审设计文档/PR 计划 |
| `skills/egm-resolve/SKILL.md` | 逐条处理评审发现,与用户敲定改法 |
| `skills/egm-review-loop/SKILL.md` | 自定义评审组合跑非软件类文档 |
| `skills/egm-drift-report/SKILL.md` | 对比已入库文档与当前代码,报告漂移 |
| `skills/egm-bootstrap/SKILL.md` | 为既有代码库创建/更新文档 |

## 与 coding-bridge 的衔接

- 头脑风暴/起草/评审的产物(`concepts_brief.md`、`design_draft.md`)是**总监写 `.bridge/plan.md` 的输入**,不直接进黑板;总监消化后用自己的格式落 plan 与任务卡。
- 评审发现由总监按归因纪律分流:方案缺陷改 plan,目标歧义改卡,不许原文转发给工人。
