#!/usr/bin/env sh
# Pi Test Tools 官网首页 一键启动脚本（Linux）
#
# 用法：
#   ./start.sh              # 安装依赖（如缺失）→ 构建 → 启动静态服务（默认 0.0.0.0:4321）
#   ./start.sh --dev        # 开发模式（热更新）
#   PORT=8080 ./start.sh    # 自定义端口
#   HOST=127.0.0.1 ./start.sh  # 仅本机访问
#   SKIP_BUILD=1 ./start.sh    # 跳过构建，直接用现有 dist/
set -e

PORT="${PORT:-4321}"
HOST="${HOST:-0.0.0.0}"

usage() {
  grep '^#   .*start\.sh' "$0" | sed 's/^#   //'
}

case "${1:-}" in
  -h|--help) usage; exit 0 ;;
  --dev|-d) MODE=dev ;;
  "") MODE=serve ;;
  *) echo "未知参数：$1（--help 查看用法）" >&2; exit 1 ;;
esac

# 1) Node.js 检查
if ! command -v node >/dev/null 2>&1; then
  echo "✗ 未找到 Node.js，请先安装（建议 ≥ 22）：https://nodejs.org" >&2
  exit 1
fi
NODE_MAJOR=$(node -p 'process.versions.node.split(".")[0]')
if [ "$NODE_MAJOR" -lt 20 ]; then
  echo "⚠ Node.js 版本过低（$(node -v)），Astro 5 需要 ≥ 20，建议升级到 22+" >&2
fi

# 2) 依赖安装
if [ ! -d node_modules ]; then
  echo "==> 安装依赖..."
  npm ci 2>/dev/null || npm install
fi

if [ "$MODE" = "dev" ]; then
  echo "==> 开发模式：http://$HOST:$PORT"
  exec npm run dev -- --host "$HOST" --port "$PORT"
fi

# 3) 构建
if [ "$SKIP_BUILD" = "1" ]; then
  echo "==> 跳过构建（SKIP_BUILD=1），使用现有 dist/"
elif [ ! -f dist/index.html ]; then
  echo "==> 构建产物缺失，开始构建..."
  npm run build
else
  echo "==> 重新构建（SKIP_BUILD=1 可跳过）..."
  npm run build
fi

# 4) 启动静态服务
echo "==> 启动服务：http://$HOST:$PORT"
exec npm run preview -- --host "$HOST" --port "$PORT"
