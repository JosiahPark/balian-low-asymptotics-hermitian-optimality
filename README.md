# Sharp finite Balian–Low asymptotics for finite Hermite Gabor windows

This repository holds the note
[*Relative asymptotic optimality of finite Hermite Gabor windows*](relative_asymptotic_optimality.pdf)
(J. Park, 25 September 2026) and a Lean 4 + Mathlib (v4.36.0) project, `BLTAudit`, that proves the note's
Theorem 1.1 and its Theorem 4.1 (the lower bound), with no named hypothesis.

The [axiom audit for commit `d0ba27d`](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/48111926795) verified **1549 of 1549 theorems**.

[![Roadmap: the status of every work item, and which results of the note are proved in Lean](docs/roadmap.svg)](ROADMAP.md)

**[Interactive map](https://josiahpark.github.io/balian-low-asymptotics-hermitian-optimality/docs/roadmap.html)**:
the same roadmap, where selecting an item shows its full statement, its Lean file, its verified theorems
and what it needs, with the state of CI. The picture is redrawn by the hourly task whenever the roadmap
changes; click it for the statements of the items ([`ROADMAP.md`](ROADMAP.md)).

The note's Theorem 1.1: for the critical orthonormal Gabor problem on `ℂ^{d²}`, the minimal rescaled
difference energy satisfies `2π log d − 7π log log d − C ≤ a_d ≤ 2π log d + C`. So the optimal discrete
limit constant is `lim a_d / log d = 2π`, and the finite-Hermite window attains it to relative order
`O(log log d / log d)` along odd `d`. **In Lean, Theorem 1.1 is proved** with no named hypothesis
(`main_uncond`, item O4): the two-sided bound for every large `d`, odd or even, the limit over all `d`, and the
statements about the finite-Hermite window along odd `d`.

## What is and is not verified

- **Checked by CI:** every theorem under `BLTAudit/` compiles with only Lean's three standard axioms.
  [`verification/STATUS.md`](verification/STATUS.md) lists them and is rewritten after every build.
- **Verified: Theorem 4.1**, the vortex lower bound (L19) of §4, for every large `d` and every admissible window,
  with no named hypothesis: `lowerBound_uncond : LowerBoundHyp` ([HL]) and `zakLowerBound : ZakLowerBoundHyp`
  ([HLζ], the same bound for twisted unit arrays), proved in section M of the roadmap (2026-12-07) by ball growth
  and duality against an explicit test function.
- **Verified: Proposition 3.1**, the Gaussian trial energy (U4) of §3.2: for every large odd `d`, the Gaussian phase
  array `U` has `|E_h(U) − 2π log d| ≤ C` (`vortex2_uncond`, item K4; the steps (U5)–(U10) are sections H–J, the
  zero (U2) sections C and K). With the transfer of §3.3, (U11) the uniform Zak approximation (L6), (U12)–(U13)
  the phase bound and its dyadic count (L1, H17) and (U14) the energy comparison (H12–H14), the finite-Hermite
  window has `|d² E(f_d) − 2π log d| ≤ C` (item N1). The note states (U4) for odd `d` only; with the Gaussian zero
  replaced by `1`, the same two-sided bound holds for every large `d`, odd or even (item O5).
- **Verified: Theorem 1.1.** For every large `d`, odd or even, `2π log d − 7π log log d − C ≤ a_d ≤ 2π log d + C`,
  and `a_d / log d → 2π` over all `d` (`main_uncond`, item O4, 2026-12-08). The lower bound is Theorem 4.1. For
  odd `d` the upper bound comes from the Gaussian trial window; for even `d` the grid meets the zero of the Gaussian
  Zak transform, and replacing the array's zero entry (there is at most one) by `1` gives an admissible window whose
  energy is at most `2π log d + C` (section O). Along odd `d`, as in the note, the finite-Hermite window `f_d` is admissible with
  `|d² E(f_d) − 2π log d| ≤ C` and `d² E(f_d) / a_d → 1` (`main_odd_uncond`, item N1).
- A numerical check of the paper's conventions (the Zak energy identity `d² E(f) = A_d(ζ)` with both
  seams, total plaquette charge one, the Gaussian Zak zero) passed for `d ≤ 7` on 2026-11-19. It is a
  sanity check of the definitions in `BLTAudit/Basic.lean`, not a proof.

## Roadmap

[`ROADMAP.md`](ROADMAP.md) is the ordered work list: finite Gabor and Zak analysis (A), discrete phase
topology (B), the Zak transform of the Gaussian (C), the finite oscillator (D), tools for the vortex
lower bound (E), the assembly of Theorem 1.1 from named hypotheses (F), and the work that removes those
hypotheses (G–N), ending with Theorem 1.1 along odd `d` with no named hypothesis (N1), and the upper bound
for even `d` (O), which gives Theorem 1.1 for every large `d` (O4). The compactness
statements L4g3b–L4g3c, which the gap (A4) no longer uses, are proved (2026-12-08) with the form liminf in
dual form; identifying that dual supremum with the continuum form `q₀ (u)` would need `H¹ (ℝ)`, which this
Mathlib does not have.

Seventeen ticked items (18 files) are not needed by the final proof: `MainAllD.lean` and `GaussVortexAllD.lean` do not
import their files. [`ROADMAP.md`](ROADMAP.md) marks each of them and lists them under "Items the final proof does not use".

[`docs/roadmap.svg`](docs/roadmap.svg), shown above, is the static picture of the roadmap.
[`docs/roadmap.html`](docs/roadmap.html) draws it as an interactive map, in the style of the
[steklov-lean](https://github.com/JosiahPark/steklov-lean) dependency map: sections as bands, one box per
item, the paper's results as a spine on the right. Select a box for its statement, file, verified theorems,
and what it needs and unlocks. CI refreshes the page's snapshot after every verification run; opened in a
browser, the page also reads `ROADMAP.md` and the status live from `main`.

## How the loop works

An hourly scheduled task takes the first unticked roadmap item, writes one Lean file for it, and commits.
GitHub Actions builds the project, audits the axioms, and updates the status and the roadmap page. The
task ticks the item only after that build passes; if it fails, it fixes the file or withdraws it. After a
tick it brings the map entries (`docs/roadmap_config.json`) and the picture up to date.

## Layout

- `relative_asymptotic_optimality.pdf`: the note.
- `BLTAudit.lean`, `BLTAudit/Basic.lean`: root file and shared definitions (shifts, modulation, unitary
  DFT, energy, finite Zak transform, twisted phase arrays, Zak energy, Gaussian Zak transform).
- `BLTAudit/<Name>.lean`: one file per roadmap item. Every file under `BLTAudit/` is built automatically.
- `axiom_audit.py`: after `lake build`, runs `#print axioms` on every theorem and fails on `sorry`,
  non-standard axioms, escape hatches, or a proof that is just one of its own hypotheses. It writes
  `verification/STATUS.md` and `verification/STATUS.json`.
- `docs/roadmap_config.json`: what the map shows beyond `ROADMAP.md` (short labels, dependencies, the
  paper results and their notes). `tools/build_roadmap.py` writes it and the snapshot into
  `docs/roadmap.html` and draws `docs/roadmap.svg`; `tools/artifact_page.py` writes a static copy of the
  page (the snapshot only, no live data).
- `.github/workflows/lean.yml`: builds, audits, then commits status and roadmap page when they change.

The setup follows [steklov-lean](https://github.com/JosiahPark/steklov-lean) (CI, axiom audit, status
files) and [entropy-quotients-lean](https://github.com/JosiahPark/entropy-quotients-lean) (roadmap page).
The note was prepared with OpenAI Astra, as its acknowledgment says; the Lean scaffold and roadmap were
written with Claude Fable 5.2 (`claude-fable-5-2`), 2026-11-19.
