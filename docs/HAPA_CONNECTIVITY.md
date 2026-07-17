<!-- HAPA-CONNECTIVITY-DOC:BEGIN -->
# Hapa Connectivity

Generated: 2026-06-03T23:17:21.552Z

This file is a publication-safe cross-link for humans and AIs. It describes how this repo fits into the Hapa system without embedding private local paths, secrets, heavy assets, DB payloads, or generated media.

## Identity

- Node id: `mtplx`
- Repo name: `mtplx`
- Hapa system group: `external/upstream-forks` (External / Upstream Forks)
- Target assembly path: `hapa-system/external/upstream-forks/mtplx`
- Link mode: `submodule_candidate_after_review`

## Role

This repo is part of the Hapa ecosystem and should remain linked to the shared front door, wiki, memory, board, and vault contracts.

## Ownership boundary

- Original project: [MTPLX by Youssof Altoukhi](https://github.com/youssofal/mtplx).
- Hapa publication fork: [calderwong/mtplx](https://github.com/calderwong/mtplx).
- Relationship: **Adapted + Integrated**.
- Hapa-owned additions: this connectivity document, launcher, related-node links, and ecosystem support.
- Upstream-owned work: the speculative-decoding runtime, algorithms, releases, validation evidence, and reported approximately 2.24x Apple Silicon result.

Approved summary: “Hapa integrates with and contributes ecosystem support around MTPLX.” Do not describe the upstream runtime or benchmark as a Hapa invention.

## Reads From

- Hapa ecosystem docs and node manifests.
- Wiki pages or operations docs when this node needs canonical human context.
- Second Brain relation exports or memory summaries when this node needs durable recall.

## Writes To

- Source-safe docs, schemas, manifests, or small fixtures that can pass publication preflight.

## Related Hapa Nodes

| Node | Relationship |
| --- | --- |
| `hapa` | Front door and ecosystem map. |
| `Hapa_Worldbuilding_Wiki` | Canonical wiki and operations knowledge. |
| `hapa_second_brain` | Durable memory, SQLite relation exports, and recall surface. |
| `hapa-overwatch-kanban` | Append-only project board and event protocol. |
| `hapa-quest-keeper` | Consolidated Quest board overview and board coverage audit. |
| `Hermes` | Shares the External / Upstream Forks module group. |
| `open-notebook` | Shares the External / Upstream Forks module group. |

## Shared Control Surfaces

- `hapa`: front door, operator map, and ecosystem entry point.
- `Hapa_Worldbuilding_Wiki`: canonical human-readable lore, operations, and node documentation.
- `hapa_second_brain`: durable memory, relation exports, and local-first recall surface.
- `hapa-overwatch-kanban`: append-only board/event protocol for node work.
- `hapa-quest-keeper`: consolidated board overview and app coverage audit.
- `$HAPA_VAULT_ROOT`: private companion root for heavy assets, runtime DBs, generated media, and relation exports.

## Publication Boundary

- Publication strategy: `publish_after_cleanup`
- Publication wave: `wave_0_existing_remote`
- Current assembly gate: `git_submodule_after_remote_review`

Source code, docs, schemas, and tiny fixtures are Git candidates after preflight. Runtime DBs, WAL/SHM files, local tokens, generated media, model weights, logs, app bundles, and vault exports stay out of public Git and should be represented by pointer manifests or rebuild instructions.

## Open Gates

- Review 5 dirty working-tree entries before pinning.

## Safe Next Commands

- `git status --short`
- `Commit only intentional docs/source changes after reviewing the dirty worktree.`
- `Run gitleaks/history scan before public release.`
- `Do not move repos, create remotes, push, purge, copy heavy assets, or rewrite history without the matching approval gate.`

## Verification

Run the fastest local checks that exist for this repo before publication or assembly:

```bash
git status --short
python -m compileall .
```

<!-- HAPA-CONNECTIVITY-DOC:END -->
