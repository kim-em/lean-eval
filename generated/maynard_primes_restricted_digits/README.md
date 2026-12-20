# `maynard_primes_restricted_digits`

Maynard's theorem on primes with restricted decimal digits

- Problem ID: `maynard_primes_restricted_digits`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Edward Lockhart
- Notes: For every digit d ∈ {0, …, 9}, the set of prime numbers p whose base-10 expansion Nat.digits 10 p omits d is infinite. Because every prime satisfies p ≥ 2 > 0, Nat.digits 10 p is the exact canonical base-10 digit list without leading zeros (in particular covering d = 0 as well as d ∈ {1, …, 9}).

- Source: J. Maynard, Primes with restricted digits, Invent. Math. 217 (2019), no. 1, 127–218, Theorem 1.1 (arXiv:1604.01041).
- Informal solution: Put alpha = log 9 / log 10 > 0. Maynard's Theorem 1.1 gives c_d > 0 such that for all large X the number of primes below X with no base-10 digit equal to d is at least c_d X^alpha / log X. This tends to infinity, so the set is infinite. The proof of Theorem 1.1 combines Fourier analysis of the digit-restricted set (L^1 and large-value bounds for its exponential sum, which factors digit by digit) with Harman's sieve, using Buchstab decompositions and Type I/Type II estimates in a restricted range.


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
