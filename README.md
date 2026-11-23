# Erdős Problem #643 and JSP-000523

**Mathematical proof, manuscript, and original Lean formalization by Yilin Liu.** OpenAI Codex assisted with proof development, reconstruction of preliminary lemmas, critical review, manuscript preparation, and Lean development. Liu reviewed the final arguments and takes responsibility for the submitted work. [Full disclosure](CONTRIBUTIONS.md)

Let $g_r(n)$ be the largest size of an $r$-uniform family on $n$ vertices in which distinct pairs of disjoint edges have distinct unions. The least edge count forcing a repeated disjoint union is $F_r(n)=g_r(n)+1$. This Palomar submission covers three results from Liu's manuscript.

| Declaration in `JSP523Palomar` | Result |
|---|---|
| `rank_three_upper` | $g_3(n)\leq\binom n2$ for every natural number $n$. |
| `coefficient_one` | $F_r(n)\sim\binom n{r-1}$ as $n\to\infty$ for each fixed $r\geq3$, answering Erdős #643(ii). |
| `exact_rank_at_least_four` | $g_r(n)=\binom{n-1}{r-1}+\lfloor(n-1)/r\rfloor$ for each fixed $r\geq4$ and all sufficiently large $n$, with a cutoff allowed to depend on $r$. |

[Challenge.lean](Challenge.lean) states these claims and their definitions using Mathlib. [Solution.lean](Solution.lean) relates the three definitions to Liu's original development and proves the three claims from [MainTheorem.lean](JSP523/MainTheorem.lean). Comparator checks the three theorem statements and the types of the three definitions. The interface check also compares the compiled definition bodies. For the rest of the mathematical development, see the [theorem index](FORMALIZATION_STATUS.md).

The substantive proof is ported from Liu's September 2026 commit `264a53c8375af72b34a14d808593b07a9830287e`. The public awards PR opened on 29 September 2026 at 04:08:50 UTC, 10 hours, 48 minutes, and 17 seconds before the recorded arXiv v1 submission by Huang, Ma, and Yang, and earlier than Zhang's arXiv v1 submission. The preprints are related work. The dates compare public records of submissions and give no evidence of when other authors obtained or privately circulated their results. [Provenance and references](docs/PROVENANCE.md)

## Build

With Elan and bubblewrap installed, run the following from the repository root.

```bash
bash scripts/fetch_mathlib_cache.sh
lake --wfail build JSP523 Solution
lake build Challenge
bash scripts/check_no_sorry.sh
lake env lean verification/Submission.lean
lake env lean --run verification/CompareInterfaces.lean \
  .lake/build/lib/lean/Challenge.olean .lake/build/lib/lean/Solution.olean
PATH="$(lean --print-prefix)/bin:$PATH" lake comparator
```

The port uses Lean `v4.35.0-rc2` and Mathlib `065356127b1dc0016f66b7283ce0ce2c4055aa55`. The manifest also records the transitive Git dependencies. Building the Challenge produces one expected warning for each of its three theorem statements. `JSP523.lean` builds the full development and the Solution build reports the axioms of the six compared declarations. The bundled Comparator also runs Lean's kernel and NanoDa.

The registry submission form is at [submit.palomar-registry.org](https://submit.palomar-registry.org/).

## License

Copyright 2026 Yilin Liu. This submission snapshot, including the original manuscript PDF, is released under the Apache License 2.0. [Full license](LICENSE)
