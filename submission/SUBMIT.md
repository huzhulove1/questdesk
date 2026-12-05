# DoraHacks / Gnome Tavern — submission copy

## Project title
QuestDesk

## One-line description
Micro-bounty escrow on Gno.land: lock ugnot tips for tasks, claim, submit proof, release or refund.

## Longer description (paste into DoraHacks)
QuestDesk is a working Gno realm that runs a tiny freelance / micro-task board with native ugnot escrow.

A poster calls `PostQuest` and attaches a tip with `-send`. The tip sits in the realm. A worker `ClaimQuest`s, `SubmitWork`s with a proof link, and the poster `ApproveAndPay`s to release the tip — or refunds / cancels via `RejectAndRefund`, `CancelOpen`, or `RefundExpired`.

gnoweb `Render` shows a live board and per-quest detail pages. No custom token, no mockups-only: the realm is the product.

Judging fit:
- Technical quality: escrow via `chain/banker` + `OriginSend`, user-call checks, clear status machine, tests
- User appeal: anyone who can use gnokey / Adena can post and pay micro-tasks
- Creativity: bounty board as a first-class realm with markdown UI
- Docs & demo: README + demo MP4 + submission checklist

## Links to fill at submit time
- Public repo: (user GitHub URL)
- Testnet deployment: `https://onyx.testnets.gno.land/r/<DEPLOYER>/questdesk`
- Demo video: upload `questdesk-demo.mp4` to Loom/YouTube (or attach if allowed)

## Cover / gallery
Use `assets/cover.png`, `assets/board.png`, `assets/quest1.png`.
