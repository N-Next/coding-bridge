#!/usr/bin/env bash
# graphify CLI 自检与安装(幂等)。总监开工第 0 步跑它;已装则秒过。
# 出口码:0 = graphify 可用;1 = 装不上(调用方记一笔继续干活,别卡死)。
set -u
say(){ echo "[graphify-bootstrap] $*"; }

if command -v graphify >/dev/null 2>&1; then
  say "已安装: $(graphify --version 2>/dev/null || echo ok)"
  exit 0
fi

# uv 能自管 Python(3.10+),是最省事的一条路;没有就先装 uv。
if ! command -v uv >/dev/null 2>&1 && ! command -v pipx >/dev/null 2>&1; then
  say "uv/pipx 都没有,先装 uv..."
  if command -v curl >/dev/null 2>&1; then
    curl -LsSf https://astral.sh/uv/install.sh | sh
    export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"
  elif command -v winget >/dev/null 2>&1; then
    winget install --id astral-sh.uv -e --accept-source-agreements --accept-package-agreements
  fi
  hash -r 2>/dev/null
fi

if command -v uv >/dev/null 2>&1; then
  say "uv tool install graphifyy ..."
  uv tool install graphifyy || { say "uv 安装失败(网络?)"; exit 1; }
elif command -v pipx >/dev/null 2>&1; then
  say "pipx install graphifyy ..."
  pipx install graphifyy || { say "pipx 安装失败(网络?)"; exit 1; }
else
  say "装不了 uv/pipx。手动: https://docs.astral.sh/uv/ 然后 uv tool install graphifyy"
  exit 1
fi

hash -r 2>/dev/null
if command -v graphify >/dev/null 2>&1; then
  say "安装完成: $(graphify --version 2>/dev/null || echo ok)"
  exit 0
fi
say "装完但 PATH 里还看不到 graphify:跑 'uv tool update-shell' 或重开 shell 后重试"
exit 1
