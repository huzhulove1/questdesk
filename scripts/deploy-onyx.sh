#!/usr/bin/env bash
set -euo pipefail
KEY="${1:-questdeskdev}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PKGDIR="$ROOT/questdesk"
REMOTE="${REMOTE:-https://rpc.onyx.testnets.gno.land:443}"
CHAIN="${CHAIN:-onyx-1}"
export PATH="${HOME}/.gno/bin:${PATH}"

ADDR=$(gnokey list | awk -v k="$KEY" '$0 ~ k {for(i=1;i<=NF;i++) if($i ~ /^g1/){print $i; exit}}')
if [[ -z "${ADDR:-}" ]]; then
  echo "Could not find address for key $KEY" >&2
  exit 1
fi
echo "Deployer: $ADDR"
cat > "$PKGDIR/gnomod.toml" <<TOML
module = "gno.land/r/${ADDR}/questdesk"
gno = "0.9"
TOML

echo "Checking balance..."
gnokey query "bank/balances/${ADDR}" -remote "$REMOTE" || true

echo "Deploying gno.land/r/${ADDR}/questdesk ..."
printf '\n' | gnokey maketx addpkg \
  -pkgpath "gno.land/r/${ADDR}/questdesk" \
  -pkgdir "$PKGDIR" \
  -gas-fee 1000000ugnot -gas-wanted 80000000 \
  -chainid "$CHAIN" -remote "$REMOTE" \
  -broadcast -insecure-password-stdin \
  "$KEY"

echo "Wait ~20s for package enable..."
sleep 20
gnokey query vm/qrender -data "gno.land/r/${ADDR}/questdesk:" -remote "$REMOTE" || true
echo "Live: https://onyx.testnets.gno.land/r/${ADDR}/questdesk"
