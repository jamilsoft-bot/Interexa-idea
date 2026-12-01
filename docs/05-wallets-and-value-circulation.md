# Interexa — Three-Wallet Model

## Established requirement

Interexa should support three distinct wallet types. All three wallet types are shareable/transferrable between eligible users and entities.

| Wallet | Established circulation rule | Deposit / withdrawal |
|---|---|---|
| Money | Transferable between eligible users/entities. | Deposits and withdrawals are supported. |
| Gifts | Transferable within Interexa; gifts circulate on the platform. | Not withdrawable as money. |
| Tokens | Transferable between eligible users/entities. | Tokens can be converted to cash. |

## Separation requirement

The three wallets must remain logically distinct. Each requires its own balance, transaction history, permissions, and accounting treatment. Do not treat the three balances as interchangeable by default.

## Unresolved wallet rules

The following have not yet been established and must remain open:
- How tokens are issued or acquired.
- Whether tokens can be deposited directly.
- Exact cash conversion mechanism, rate, fees, and timing.
- Whether any wallet-to-wallet exchange is permitted.
- Transfer limits, reversals, disputes, refunds, and failed transactions.
- Eligibility and account verification requirements.
- Gift issuance, redemption, and expiry rules.
- Merchant/provider settlement and payout processes.
- Accounting, tax, financial regulation, and jurisdictional compliance.
- Whether entities have different wallet permissions from individual users.

These are material financial design questions. They must be resolved before implementation of real-value flows. No exchange rate, fee, or regulatory conclusion is implied by this document.

## Security and audit expectations

Wallet implementation should eventually include:
- Authoritative server-side ledger.
- Immutable or tamper-evident transaction history.
- Idempotent transaction processing.
- Clear transaction states.
- Authorization and risk checks.
- Reconciliation and audit reporting.
- Dispute and reversal procedures.
- Strong separation between cash value, platform-only gift value, and token value.

These are foundational engineering recommendations, not yet user-confirmed detailed specifications.
