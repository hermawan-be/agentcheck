# AgentCheck

Daily check-in dApp for SPACE ID Agent ID holders on BNB Chain.

Only wallets holding an Agent ID (`.ai` domain) can check in, once per UTC day. Check-in records are stored permanently on-chain, building a public, verifiable streak of daily activity for a decentralized identity.

## Contract

- Network: BNB Smart Chain (chain ID 56)
- Contract: `0xce8792022783271855Cf62337e4FDeB40da5Ff8c`
- [View on BscScan](https://bscscan.com/address/0xce8792022783271855Cf62337e4FDeB40da5Ff8c)

The contract holds no funds, moves no assets, and has no owner privileges. Check-in costs only a tiny BNB gas fee.

## Product

- Live demo: https://muse.ai/s/agentcheck-xts6xbx0nru2xwh/_TuC8QFbnQ-edFNXI_tPtBvyZj44guoAnAd4MNjY1fc
- Connect a wallet (MetaMask / Rabby), check your Agent ID status, and press "Check In Today".

## Build

Built for the Binance Agent ID Hackathon (December 2026). Solidity 0.8.28, optimizer 200 runs, EVM Paris. See `AgentCheck.sol` — the full source is verified on BscScan.

## License

MIT
