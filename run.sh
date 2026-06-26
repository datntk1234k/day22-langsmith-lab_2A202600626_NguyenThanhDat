#!/usr/bin/env bash
# Helper chạy lab Day22 — tự set venv + fix libexpat của Homebrew.
# Dùng:  ./run.sh 1        (chạy bước 1)
#        ./run.sh 4        (chạy bước 4)
#        ./run.sh config   (kiểm tra .env)
#        ./run.sh all      (chạy cả 4 bước)
set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
export DYLD_LIBRARY_PATH=/opt/homebrew/opt/expat/lib
PY="$HERE/venv/bin/python"
cd "$HERE/src"

case "$1" in
  config) exec "$PY" config.py ;;
  1) exec "$PY" 01_langsmith_rag_pipeline.py ;;
  2) exec "$PY" 02_prompt_hub_ab_routing.py ;;
  3) exec "$PY" 03_ragas_evaluation.py ;;
  4) exec "$PY" 04_guardrails_validator.py ;;
  all) exec "$PY" run_all.py ;;
  *) echo "Usage: ./run.sh [config|1|2|3|4|all]"; exit 1 ;;
esac
