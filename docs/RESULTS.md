# What has been checked

[Repository](../README.md) · [Reproduction guide](VERIFICATION.md) · [Toolchain and digests](../lean/INPUTS.txt)

The following results come from the 26–27 December 2026 runs. Version 5 reorganizes the distribution. Its packaging tests repeat the file checks and the finite cross-checks. The kernel results below refer to the earlier runs on the same proof bytes.

| Export | Contents | Leanchecker | Nanoda |
| --- | --- | --- | --- |
| Exact15 | Equality, all five cases, the order 14 theorem and the witness | Passed in 10,755.57 s on a fresh replay | Three interrupted attempts |
| Board15 | Exact15, both Leaps in Bounds statements, conversion results and four upper-bound corollaries | Passed in 14,440.14 s | No final verdict |
| BoardRules | General conversion and propagation lemmas only | Passed | 4,609 declarations accepted |

Leanchecker uses Lean’s own kernel. Nanoda uses a separate implementation. **Neither full proof has a completed Nanoda verdict.** The successful BoardRules check covers general rules that can be applied once a bound is available.

## Complete proof

The source build started in an empty directory. A worker terminated with signal 9. The build resumed using completed modules and finished all 3,538 inputs. Re-exporting Exact15 produced the original bytes. The Mathlib bridge used cached dependencies. The complete equality and both target statements depend on `propext`, `Classical.choice` and `Quot.sound`.

The first Exact15 Leanchecker run stopped with signal 9. A new run from the start produced the following final lines.

```text
Lean default kernel accepts the solution

exit 0 elapsed seconds 10755.57 maxrss 6527684
PASS Exact15 leanchecker
```

The combined Board15 export contains 37,185 theorem records. In the local check both intended upper and lower bound types matched syntactically and by kernel definitional equality. All six negative controls were rejected. The full Board15 replay ended as follows.

```text
Lean default kernel accepts the solution

exit 0 elapsed seconds 14440.14
PASS Board15 leanchecker
```

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| Exact15.ndjson | 365,484,775 | `8f2b866a4d1f35558a639375b58354c8fc5bd774324d1efd44649b4fe5545e27` |
| Board15.ndjson | 373,377,788 | `e2c9722af6d6d9c0a327edb82514589786ca130c41693d15649be9e6e597a462` |
| BoardRules.ndjson | 16,603,559 | `fb3be0261f6e95dbc8c84a0a89d198b24d98184bad379a574b1470be09db315f` |

The main repository stores Board15 compressed. Exact15 is its exact prefix. BoardRules is available separately in the audit archive or can be regenerated from the sources.

## Finite cross-checks

The witness contains 145 ones. Of 1,863,225 choices of four rows and four columns, none has 16 ones. This establishes attainability.

For the maximum-degree 12 or 13 case, the C++ checker retained 57,651 prefixes and validated 27,908 symmetry cuts. It found 1,580 terminal blocks of weight 94 and three of weight 95. For a pivot of degree 11, the surviving counts after zero through four additional columns were 1,583, 5,667, 513, 1 and 0. For pivots of degree 12 or 13, only three of 10,227,763 additional supports survived. The remaining intersection tests examined 29,724 possibilities and left none.

The checks depend on the mathematical reduction to the projected constraints. The Lean proof establishes this reduction and verifies the finite cover. The [proof outline](PROOF.md) explains the distinction.

## Interrupted independent checks

The first two Exact15 Nanoda attempts ended with signal 9, with no established cause. The third reported an allocation failure. On 27 December the Board15 run used a different Nanoda binary, six workers and a memory adapter. Its last sample is at 03:51:46 KST. There is no exit status or verdict, and the cause is unknown. An earlier `propext` error in that run log comes from a deliberate rejection control on BoardRules.

## Audit archive

The audit archive is optional. If using `zarankiewicz-15-4-audit-v5-with-notices-r3.zip`, open it first to find the [third-party notices](../THIRD_PARTY_NOTICES.md), a checksum file and the original `zarankiewicz-15-4-audit-v5.zip`. This inner ZIP preserves the complete v4 tree. The paths below refer to the inner ZIP.

| Record | Path inside the audit folder |
| --- | --- |
| Build, source axioms and type checks | `v4/audit/log/complete.log`, `sourcecheck.log` and `types.log` in the same directory |
| Full replay records | `v4/audit/log/leanchecker_fresh.log` and `v4/audit/log/board15.log` |
| Finite checks | `v4/audit/log/regenerate.log` and `v4/audit/log/support_check.log` |
| General rules and earlier interruptions | `v4/audit/log/rules.log` and `v4/audit/log/nanoda*.log` |
| Later Board15 monitoring | `v4/nanoda-2026-12-27/` |
| Packaging checks for this version | `v5-checks/` |

The proof has been prepared for independent review. These checks do not establish research priority or acceptance by a third party.
