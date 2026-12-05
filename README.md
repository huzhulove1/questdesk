# QuestDesk

Micro-bounty escrow on **Gno.land**. Post a task with a locked `ugnot` tip, a worker claims it, submits proof, and the poster releases payment — or refunds / cancels.

Built for the [Gnome Tavern Hackathon](https://dorahacks.io/hackathon/gnome-tavern/detail) (Gno.land / DoraHacks).

> Project name intentionally avoids the `Gno` prefix (hackathon rule).

## Why it exists

Freelance and micro-task markets need a tiny, auditable tip lock without a custom token. QuestDesk keeps the tip in the realm until `ApproveAndPay`, `RejectAndRefund`, `CancelOpen`, or `RefundExpired`.

## Features

- **PostQuest** — lock tip (`-send Nugnot`) with title, description, deadline hours
- **ClaimQuest** — worker takes an open quest
- **SubmitWork** — attach proof URL / notes
- **ApproveAndPay** — release tip to worker
- **RejectAndRefund** / **CancelOpen** / **RefundExpired** — poster recovery paths
- **Render** — gnoweb board + per-quest detail pages

## Lifecycle

`open` → `claimed` → `submitted` → `paid`  
(or `cancelled` / `refunded`)

## Local run

```bash
export PATH="$HOME/.gno/bin:$PATH"
export GNOROOT=/path/to/gno   # clone of github.com/gnolang/gno
cd questdesk
gno test .
gnodev .
# open http://127.0.0.1:8888
```

## Deploy (Onyx testnet)

1. Install toolchain: `curl -fsSL https://raw.githubusercontent.com/gnolang/gno/master/misc/install.sh | sh`
2. Create / use a key: `gnokey add mykey`
3. Fund at https://faucet.gno.land (Onyx, hCaptcha)
4. Set `module = "gno.land/r/<YOUR_g1_ADDRESS>/questdesk"` in `questdesk/gnomod.toml`
5. Run `scripts/deploy-onyx.sh <keyname>`

After deploy, live page:

`https://onyx.testnets.gno.land/r/<YOUR_g1_ADDRESS>/questdesk`

## Call examples

```bash
PKG=gno.land/r/<addr>/questdesk
REMOTE=https://rpc.onyx.testnets.gno.land:443
CHAIN=onyx-1

gnokey maketx call -pkgpath "$PKG" -func PostQuest \
  -args "Title" -args "Description" -args "72" -send 1000000ugnot \
  -gas-fee 1000000ugnot -gas-wanted 10000000 \
  -chainid "$CHAIN" -remote "$REMOTE" -broadcast <key>

gnokey maketx call -pkgpath "$PKG" -func ClaimQuest -args "1" \
  -gas-fee 1000000ugnot -gas-wanted 10000000 \
  -chainid "$CHAIN" -remote "$REMOTE" -broadcast <worker-key>
```

## Tests

```bash
cd questdesk && gno test .
```

Covered: post→claim→submit→pay, cancel open, reject claimed.

## License

MIT
