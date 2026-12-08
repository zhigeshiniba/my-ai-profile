#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
MODES_DIR="${REPO_DIR}/modes"
CORE_FILE="${REPO_DIR}/core.md"
AGY_ADAPTER="${REPO_DIR}/adapters/agy.md"

render_core() {
  # 将占位符替换为当前本机的实际 modes 目录
  sed "s|{{MODES_DIR}}|${MODES_DIR}|g" "${CORE_FILE}"
}

backup_if_needed() {
  local target="$1"
  if [ -f "${target}" ] && [ ! -L "${target}" ]; then
    cp "${target}" "${target}.bak"
  fi
}

sync_target() {
  local target="$1"
  local extra_file="${2:-}"
  mkdir -p "$(dirname "${target}")"
  backup_if_needed "${target}"

  {
    echo "<!-- 由 ${REPO_DIR}/sync.sh 自动生成，请勿直接手改，修改请编辑 core.md -->"
    echo ""
    render_core
    if [ -n "${extra_file}" ] && [ -f "${extra_file}" ]; then
      echo ""
      cat "${extra_file}"
    fi
  } > "${target}"

  echo "已同步: ${target}"
}

sync_target "${HOME}/.gemini/GEMINI.md" "${AGY_ADAPTER}"
sync_target "${HOME}/.codex/AGENTS.md"
