# `novikov_adian_burnside_odd`

Novikov–Adian solution of the bounded Burnside problem for odd exponents

- Problem ID: `novikov_adian_burnside_odd`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: For all m >= 2 and odd n >= 665, there exists an infinite m-generated group of exponent dividing n (equivalently, the free Burnside group B(m, n) is infinite). Adian (1975) sharpened the original 1968 threshold n >= 4381 to n >= 665. Stated with zero new definitions on top of Mathlib.

- Source: P. S. Novikov and S. I. Adian, Infinite periodic groups I, II, III, Izv. Akad. Nauk SSSR Ser. Mat. 32 (1968), 212–244, 251–524, 709–731; S. I. Adian, The Burnside Problem and Identities in Groups, Ergebnisse der Mathematik und ihrer Grenzgebiete 95, Springer (1979; Russian original 1975).
- Informal solution: Realize the free Burnside group B(m, n) = F_m / <w^n> via a simultaneous graded induction over the rank alpha >= 0, classifying reduced words into periodic, elementary, reduced, and cascade classes of rank alpha (Adian 1975/1979; see also Ol'shanskii's geometric diagram reformulation for larger odd n). For odd n >= 665, the coupled inductive invariants show that there exist arbitrarily long words containing no subword of the form A^k with large k that remain nontrivial and pairwise inequivalent in B(m, n), proving B(m, n) is infinite.


Do not modify `Challenge.lean` or `Solution.lean`. Those files are part of the
trusted benchmark and fixed by the repository.

Write your solution in `Submission.lean` and any additional local modules under
`Submission/`.

Participants may use declarations from the existing Mathlib imports. Broadening
the import header (especially to `import Mathlib`) can change elaboration of the
fixed statement; any added import must leave `lake build Solution` green. Helper
code not available through compatible imports must be inlined into the workspace.

Multi-file submissions are allowed through `Submission.lean` and additional local
modules under `Submission/`.

`lake test` runs comparator for this problem. The command expects a comparator
binary in `PATH`, or in the `COMPARATOR_BIN` environment variable.
