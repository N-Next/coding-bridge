# archive/v1-gui-blackboard(已停用,仅备查)

GUI 常驻工人旧架构:工人在自己会话常驻轮询黑板,靠心跳/认领/自保持计划任务/LISTEN.md 防断链。
现架构(roles/)是 Pi CLI 无头派发:总监 `pi -p --skill roles/worker.md` 按卡调起,能力等价且无需用户盯着 GUI 会话,故 v1 停用归档。此目录内容不再维护,文件内的路径引用可能已过时。远端仓库 tag:`v1-gui-blackboard`。
