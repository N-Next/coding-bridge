---
name: graphify
description: 项目知识图谱模式。用 graphify 把代码库解析成可查询的知识图谱(tree-sitter AST 本地解析、零 LLM、零外传);新总监/工人接班时先查图谱而不是整库重读,图谱只收总监验收通过的代码,减少重复摸清项目的 token 消耗。接手新项目、新会话了解项目、跨文件追调用关系时使用。
---

# Graphify —— 项目图谱模式

来源:[Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify)(外部 CLI,本文件只是使用纪律,不分发其代码)。
它把代码库(含 docs/SQL/配置/PDF)解析成**可查询的知识图谱** `graphify-out/`(`graph.json` 全量 + `GRAPH_REPORT.md` 摘要 + `graph.html` 可视化)。代码部分用 tree-sitter 本地解析,无 embeddings、无向量库,什么都不出本机。

## 一次性安装(缺则装,装了跳过)

**首选:跑本目录的 `bootstrap.sh`**——幂等自检:已装直接秒过;没有就自动装 uv(`uv` 自管 Python 3.10+,不用单独装 Python)再 `uv tool install graphifyy`(官方 PyPI 包是 graphifyy,双 y;命令仍叫 `graphify`)。出口码 0 = 可用,1 = 装不上(记一笔继续,别卡死)。

手动等价命令:`uv tool install graphifyy`,然后 `graphify --version` 验证。

向 agent 注册官方 skill(任选,本 wrapper 已覆盖核心纪律,不注册也能用):

```bash
graphify install --platform kimi     # Kimi Code(按你的宿主选)
graphify install --platform pi       # Pi CLI
graphify install --platform agents   # 通用 ~/.agents/skills/(其他 agent)
```

## 两个核心纪律

### 1. 接班先查图谱,不整库重读

新总监/新工人上手一个已有 `graphify-out/` 的项目时:

1. 读 `graphify-out/GRAPH_REPORT.md`(god nodes、社区划分、关键路径,一份文件看懂骨架)。
2. 有问题用 scoped 查询,**代替 grep/通读**:
   ```bash
   graphify query "认证和数据库是怎么连起来的?"   # 自然语言→相关子图
   graphify explain "APIRouter"                   # 一个概念的来源与全部连接
   graphify path "FastAPI" "ModelField"           # 两个概念之间的最短路径
   ```
3. 图谱都没有/过期(见下)再退回传统读码,并把"补建/更新图谱"登记到黑板。

### 2. 图谱只收验收通过的代码(更新是总监的验收动作)

代码一变图谱就旧,但**没验收的代码不许进图谱**——工人交付的只是候选,打回重写是常态,图谱必须反映"过审"的项目状态。纪律:

- **工人:只读不写**。可以用 `graphify query/explain` 查,绝不跑 update。
- **总监:验收通过后**跑 `graphify update .`(增量,只重解析变更文件,秒级),与 log.md 验收登记同轮完成;打回的卡不动图谱,工人改完重交、验收通过时一并收编。
- **总监开工第 0 步**(每个项目第一次、新会话接班):`bootstrap.sh` 自检自装 → 无 `graphify-out/` 首建、有则 `graphify update .` → 读 `GRAPH_REPORT.md` 再谈方案。
- git 仓库可选 `graphify hook install`(commit 后自动重建)——但钩子收的是"已 commit"而非"已验收",节奏不同;要严格"过审才进图"就别装钩子,由总监手动跑。
- 首次建图(项目还没有 `graphify-out/`):`graphify .` → 产出三件套;只要代码图谱可加 `--code-only`(完全离线,不需要任何 API key)。

## 注意

- 文档/PDF/图片的语义抽取才需要 LLM(可用本会话的模型或配 API key);纯代码图谱零 LLM、零外传。
- `graphify-out/` 建议提交进 git(或至少 `graph.json` + `GRAPH_REPORT.md`),让换机器/换会话的协作方拿到同一份上下文;团队大了再看 Graphify Cloud,本纪律不依赖它。
- 图谱是理解辅助,不是事实终审:与代码冲突时以代码为准,并在黑板登记"图谱过时"。
