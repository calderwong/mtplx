# MTPLX Agent Guide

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
