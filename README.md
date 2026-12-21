# Ledgerfall Labs -- ReentrantVault

![banner](banner.jpeg)

**Difficulty: Intermediate tier.** Third box of **Ledgerfall**, a new
8-tier blockchain/smart-contract security game -- a separate ladder
from [The Halcyon Protocol](https://github.com/A3lxq?tab=repositories&q=synnefo-)
series.

This box: a local Anvil (Foundry) devnet running `ReentrantVault.sol`.
`withdraw()` sends ETH out via a raw `call` before zeroing the
caller's balance -- deploy an attacker contract whose `receive()`
calls back into `withdraw()` and drain the vault for far more than
you ever deposited. 10 real flags, no decoys.

> "A withdrawal is a message. If the account on the other end calls
> straight back in before the books are updated, the vault will agree
> to send the same balance out again." — see [`STORY.md`](STORY.md)
> for the full case file.

## Running it

This box is built and provisioned per-team by
[ctf-orchestrator](https://github.com/A3lxq/CTF-orchestrator) (Docker
backend) -- this repo holds the box's own source, which the
orchestrator pulls in as a git submodule under its own
`boxes-src/ledgerfall-intermediate-reentrancy/`.

To build and run it standalone for testing (from this repo's root):
```bash
docker build -t ctf-boxes/ledgerfall-intermediate-reentrancy:latest -f docker/Dockerfile .
docker run -d -e CTF_SECRET=<any-string> \
    -p 8545:8545 -p 8547:8547 -p 2222:22 \
    ctf-boxes/ledgerfall-intermediate-reentrancy:latest
```

Then point any `web3.py`/Foundry client at `http://<host>:8545`, and
`curl http://<host>:8547/` for the banner (contract address, ABI,
source, and a set of pre-funded dev accounts to use as your own
wallet) and `curl http://<host>:8547/flags` for live flag status.

## More

- [`STORY.md`](STORY.md) — the in-universe case file
