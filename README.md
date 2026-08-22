# fkst-website-packages

Website-domain fkst packages, kept in their own repository and composed into `fkst-website`
through the engine contract alone.

## What this demonstrates

A package source needs only three things to be composable: it is a git repository, it holds
`packages/<name>` with each package's own `fkst.toml`, and its packages declare their contract
in `M.spec`. Nothing here imports from a sibling package's source, and nothing here requires a
library from another repository.

- `site-radar` is a flat package: self-contained, zero external package namespace references,
  so it passes single-root conformance on its own.
- `site-board` is composed: it subscribes to `idle-detector.system_idle`, a queue published by
  a package in the platform source. That is the whole of its coupling — a queue name, resolved
  by the engine at load, with no source-level reference in either direction.

Composition is addressed from outside this repository, in two interchangeable ways. A host may
name it in its own `fkst.workspace.toml` `[[external_sources]]`, or — for a host that is to
know nothing about fkst — a deployment declaration in `fkst-deployments` may name it as a
package source. Neither requires a change here.

## What it does not inherit

Repository-level ratchets are per-repository. The dozens of `check_repo*` gates that
`fkst-packages` runs — cross-package require bans, adapter and dedup ratchets, saga and
liveness conformance — live there and do not travel with a composed package. What does
travel is engine-level enforcement: the static graph contract, `raise ⊆ produces ⊆
published_seam`, and single-root conformance. Stating that boundary honestly is part of the
demonstration; a composed source is bound by the engine's contract, not by another
repository's house rules.

## Running the tests

    BIN=/path/to/fkst-framework scripts/run.sh test

There is no shared orchestration layer to reuse, and this repository does not need one. The
only output protocol that matters across repositories is `FKST_LOCAL_ITERATION_RESULT`, and it
matters only once a repository is driven by the implement/fix loop.

⟦AI:FKST⟧
