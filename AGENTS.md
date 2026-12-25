# MTPLX Agent Guide

<!-- HAPA_ECOSYSTEM_AGENT_CONTEXT_START -->
## Ecosystem stage and claim discipline

- Treat this repository's Hapa-facing work as **First Pass / Prototype Stage** unless the owning docs explicitly declare a narrower, evidence-backed maturity for the capability in scope. Never imply a general stability, compatibility, availability, support, or production-readiness guarantee.
- `Core` means important to current ecosystem operation, not production-ready. Preserve explicit local states such as released, verified, MVP, scaffold, deprecated, or archive/reference, and keep each claim bounded to its evidence.
- Use Hapa as an artist kit: apps/nodes are work surfaces or specialized paints, Cards/Decks are reusable swatches and recipes, agents are paintbrushes, and protocols keep the canvas attributable and reversible. Begin from the nearest existing app, Card, agent pattern, or protocol as a jump-off point; inspect it, adapt it, verify it, and write useful evidence back.
- Preserve origin ownership, custody, authority, privacy, licenses, upstream attribution, and lineage. Hapa presence or integration never transfers upstream ownership.
- The open invite to for-profit and nonprofit teams is exploratory. Do not imply partnership, endorsement, acceptance, compatibility, decentralization, funding, nonprofit status, commerce capability, or commercial terms without separate evidence and explicit human approval.
- Canonical guidance: `$HAPA_FRONT_DOOR_ROOT/docs/ECOSYSTEM_STAGE_AND_PARTICIPATION.md` ([public copy](https://github.com/calderwong/hapa/blob/main/docs/ECOSYSTEM_STAGE_AND_PARTICIPATION.md)).
<!-- HAPA_ECOSYSTEM_AGENT_CONTEXT_END -->

## Node Role

`mtplx` is an Apple Silicon MLX speculative-decoding runtime nested inside the Cymatica workspace. In Hapa it is an adapted local-inference capability provider; it also has its own upstream/open-source identity and Apache-2.0 license boundary.

## Source Of Truth

- `README.md` defines upstream runtime claims, install paths, modes, compatibility, and benchmarks.
- `pyproject.toml` defines the Python package and CLI.
- `src/`, `tests/`, `scripts/`, and `docs/` hold runtime code, checks, helper scripts, and docs.
- `SECURITY.md` defines local publication secret checks for this checkout.

## Safe Edit Boundaries

- Preserve upstream benchmark wording, licensing, NOTICE/attribution, and public-package claims unless intentionally maintaining a fork.
- Do not commit downloaded model weights, Hugging Face caches, telemetry logs with private prompts, local venvs, launchers, `.env`, API keys, or generated benchmark artifacts.
- Avoid triggering large model downloads or fan-backed benchmark modes during doc-only work.
- Keep Hapa integration notes additive and separate from upstream runtime guarantees.
- Treat model/runtime assets as vault or local-cache content, not source.

## Hapa Connectivity

- Reads model paths, prompts, MLX runtime config, compatibility/tune settings, and local benchmark requests.
- Produces OpenAI/Anthropic-compatible responses, tune records, telemetry, benchmark evidence, and local inference capability.
- Related nodes: `hapa-llada-node`, `hapa-dev-proto`, `hapa-chat-app`, `hapa-telemetry-node`, Cymatica, and Hapa wiki.
- Git should carry source/docs/tests; model files, caches, telemetry, and benchmark outputs belong in vault/local runtime storage.

## Verification

```bash
python3 -m compileall src tests scripts
python3 -m pytest
```

Run model-serving or benchmark tests only when Apple Silicon MLX dependencies and model files are intentionally available.

## Code and documentation always sync — 2026-12-25

Push what you commit, at once. Code and documentation always sync to this repository's home on GitHub, public or private, and nobody asks Calder about it. Data that a running copy made follows `.hapa/sync.json`; without a rule it stays. Keys never go. Never force. The rule: [Code, documentation and data](https://github.com/calderwong/hapa/blob/main/docs/CODE_DOCS_AND_DATA.md).
