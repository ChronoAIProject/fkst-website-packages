# fkst-website-packages

Website-domain fkst packages, kept in their own repository and composed into `fkst-website`
through the engine contract alone.

## What this demonstrates

A package source needs only three things to be composable: it is a git repository, it holds
`packages/<name>` with each package's own `fkst.toml`, and its packages declare their contract
in `M.spec`. Nothing here imports from a sibling package, and nothing here reaches into
`fkst-packages`. `site-radar` is a flat package: self-contained, zero external package
namespace references, so it passes single-root conformance on its own.

A host composes it by naming this repository as an entry in its `fkst.workspace.toml`
`[[external_sources]]` table array — which is a table array precisely so a host may compose
more than one source — and pinning a revision in its `fkst.lock`.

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
