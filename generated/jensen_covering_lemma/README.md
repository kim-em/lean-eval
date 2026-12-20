# `jensen_covering_lemma`

Jensen's covering lemma for Godel's constructible universe L

- Problem ID: `jensen_covering_lemma`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: Stated purely in Mathlib (universe-polymorphic in u) using ZFSet, Ordinal, Cardinal, and FirstOrder.Language: L is defined via transfinite recursion of first-order definable powersets, 0^# is defined via Kunen's equivalent existence of a nontrivial elementary embedding j : L -> L, and assuming not 0^#, every set X of ordinals with aleph_1 <= |X| is contained in a set Y in L of ordinals with |Y| = |X|.

- Source: K. J. Devlin and R. B. Jensen, Marginalia to a theorem of Silver, in ISILC Logic Conference (Proc. Internat. Summer Inst. and Logic Colloq., Kiel, 1974), Lecture Notes in Math. 499, Springer (1975), 115–142; T. Jech, Set Theory, 3rd Millennium ed., Springer (2003), Theorems 18.20 and 18.30.
- Informal solution: Follow the proof of Jech, Set Theory (3rd ed.), Theorem 18.30. Assume 0^# does not exist and fix a counterexample X subseteq tau, with tau and then |X| minimal; minimality makes tau a cardinal of L. Take a suitably closed elementary submodel N of L_tau containing X with |N| = |X|, let pi : L_eta -> L_tau be the inverse of its transitive collapse, and use the minimality assumptions to show that pi is not the identity and that eta is a cardinal of L. Extend pi, via the L-ultrafilter it induces at its critical point, to an elementary embedding L_delta -> L_epsilon between larger levels of L with critical point below |delta|. Such an embedding yields 0^#, a contradiction. By Kunen's theorem (Jech, Theorem 18.20) the existence of 0^# is equivalent to the existence of a nontrivial elementary embedding j : L -> L, which is the form of the hypothesis used in the formal statement.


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
