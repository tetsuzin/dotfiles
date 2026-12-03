#!/usr/bin/env bash
# リポジトリ直下の入口。OS を判定して <os>/run.sh に渡す。引数なしは update。
# Ubuntu の構成 (--env) は初回の bootstrap が記録するので、ここでは OS だけを見ればよい。
set -euo pipefail

case "$(uname -s)" in
  Darwin) os=mac ;;
  Linux) os=ubuntu ;;
  *)
    printf '[ERROR] 未対応の OS です: %s\n' "$(uname -s)" >&2
    exit 1
    ;;
esac

[[ $# -gt 0 ]] || set -- update
exec "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/${os}/run.sh" "$@"
