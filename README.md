# The Zarankiewicz number z(15, 15; 4, 4) = 145

[한국어](README.ko.md) · [Proof outline](docs/PROOF.md) · [Reproduce the proof](docs/VERIFICATION.md) · [Recorded checks](docs/RESULTS.md)

**Every 15 × 15 binary matrix with at least 146 ones has four distinct rows and four distinct columns whose 16 intersections are all ones.** The rows and columns can be anywhere in the matrix. The [matrix submitted by pinetail-a](lean/ten/zarankiewicz-15-4-lower-145.yml) attains 145 without such a submatrix. The certificate credits the Antigravity AI agent with finding it.

This repository presents a Lean 4 proof of the upper bound for independent review. The [Leaps in Bounds entry](https://leapsinbounds.org/constants/zarankiewicz-15-4/) listed 145–147 on 27 December 2026. The proposed improvement is **147 to 145**.

## Read the proof

[Exact15.lean](lean/src/Exact15.lean) combines the bounds in one theorem.

```lean
theorem z15_4_4 : z44 15 = 145 := value_of_bounds lower upper
```

| Question | Start here |
| --- | --- |
| What is being maximized? | [Matrix and forbidden submatrix](lean/src/Common.lean) · [Maximum](lean/src/Max44.lean) |
| Why do the five cases suffice? | [Deletion argument and case split](docs/PROOF.md) · [Lean statement](lean/src/Split.lean) |
| How are the bounds combined? | [Upper and lower bounds](lean/src/Complete15.lean) · [Order 14 input](lean/src/Public14.lean) |
| Does the proof match Leaps in Bounds? | [Equivalence](lean/optional/OfficialDefs.lean) · [Bounds](lean/optional/Official10.lean) · [Direct type check](lean/official/DirectType10.lean) |

<details>
<summary>See the 145-one matrix</summary>

![Rows 5, 8, 11 and 14 share ones in exactly columns 3, 7 and 13.](docs/witness.svg)

The four highlighted rows have ones in common in columns 3, 7 and 13. A fourth common column would give a forbidden submatrix. The [witness checker](lean/tools/check_lower.py) checks every choice of four rows and four columns.

</details>

## Verify

On Linux, run from the repository root with Python 3.11+ and LZMA support. Allow 400 MB for the restored proof. The main repository includes the proof data. The separate audit archive is optional.

```sh
python3 -B verify.py inspect
```

This checks the files, the 16 exported targets and the axiom list. **To replay the full proof** with Lean 4.36.0, put `leanchecker` on your PATH and run the following command. Allow several hours.

```sh
python3 -B verify.py replay
```

[Source build and C++ cross-checks](docs/VERIFICATION.md) · [Toolchain and file hashes](lean/INPUTS.txt)

## Verification status and credit

Lean’s default kernel accepted the complete equality and the extended proof with both Leaps in Bounds statements. Nanoda checked the general conversion and propagation rules. Neither full export has a completed Nanoda verdict. [Recorded checks and limitations](docs/RESULTS.md) distinguish the three exports.

The project organizer selected the question and directed verification. Generative AI developed the arguments, wrote the Lean proofs and checking programs, ran computations and prepared these documents. The proof uses the [14 × 14 result of Moshe Barak and collaborators](https://doi.org/10.5281/zenodo.25423323) and the lower-bound matrix submitted by pinetail-a. The project makes no claim of priority, peer review or acceptance by Leaps in Bounds.

[Sources and pinned revisions](docs/VERIFICATION.md#provenance) · [Research credits and third-party notices](THIRD_PARTY_NOTICES.md)
