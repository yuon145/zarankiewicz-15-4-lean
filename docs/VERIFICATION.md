# Reproducing the result

[Repository](../README.md) · [Proof outline](PROOF.md) · [Recorded checks](RESULTS.md) · [한국어 공식 정의 대조](BRIDGE.ko.md)

The main repository is sufficient for the checks below. The optional audit ZIP preserves the previous distribution and run history. It supplies no extra hypothesis or required input.

## Choose a check

Start in the repository root on Linux. Use Python 3.11 or newer with the standard LZMA module and assertions enabled. The quick witness check runs without extracting the proof. The other commands use about 400 MB of additional disk space to restore `lean/proof/Board15.ndjson`. Run them separately.

| Command | What it checks | Additional requirements |
| --- | --- | --- |
| `python3 -B lean/tools/check_lower.py` | The 145-one matrix and all choices of rows and columns | None |
| `python3 -B verify.py inspect` | File integrity, source inventory, exported names, type indices and axiom records | None |
| `python3 -B verify.py fast` | Witness, C++ coverage check, control tests and Python completion check for maximum degree 12 or 13 | A C++20 compiler named `c++` and an executable temporary directory |
| `python3 -B verify.py replay` | Inspection followed by full Lean kernel replay of Board15 | Lean 4.36.0 with `leanchecker` on PATH |

For a cross-check of the witness and finite searches, use `python3 -B verify.py fast`. The standalone witness script relies on Python assertions. If running it separately, leave `PYTHONOPTIMIZE` unset and omit `-O` and `-OO`. The top-level script rejects optimized Python runs.

Only the last command performs kernel replay. Before running it, confirm that the `leanchecker` on PATH comes from Lean 4.36.0. The script checks for the executable and does not verify its version. It can be quiet for several hours. A successful run ends with `PASS Board15 replay with Leanchecker.` Check the exit status. A terminated process gives no positive verdict.

[verify.py](../verify.py) checks the pinned [manifest](../lean/SHA256SUMS) and verifies the export before installing it in the local checkout. Repeating the command reuses a matching export. If another file occupies that path, the script stops. Preserve that file and try a clean checkout. The manifest covers the `lean/` payload, including both compressed and restored forms. It excludes the entry script, the manifest itself and presentation files. File hashes identify a copy. Kernel replay checks the mathematical proof it contains.

## Build the equality from source

All remaining shell commands run **inside `lean/`**. Start with the following commands from the repository root. Use a fresh checkout and keep the toolchain versions listed in [INPUTS.txt](../lean/INPUTS.txt). For source compilation allow several GB of free space. The core uses the bundled sources and Lean 4.36.0. The extended build also uses Mathlib.

```sh
python3 -B verify.py inspect
cd lean
lean --version
python3 -B check.py build --work work -j 1 --emit
python3 -B check.py leanchecker --work work
```

The first build needs a new `work` path. The script compiles the 3,538 files in [the input list](../lean/inputs.tsv), checks the final types and axioms, runs negative controls and calls `leanexport` from lean4export 3.1.0. For the compilation and source audit alone, omit `--emit`. To export afterward, run `python3 -B check.py audit --work work --emit` once. The build uses the generated Lean sources directly.

To compare a fresh export with the recorded Exact15, recover the 365,484,775-byte prefix of Board15 in a new folder. Allow another 366 MB.

```sh
python3 -B verify_export.py prefix
cmp prefix/Exact15.ndjson work/Exact15.ndjson && echo "Exact15 files are identical"
```

## Check the Leaps in Bounds formulation

Use the `work/olean` directory produced by the preceding build. The first command requires Lake and a new `board-check` path. It obtains the pinned Mathlib dependencies over the network unless you use a matching local cache. With a cache, append `--mathlib-cache /path/to/cache` to each of the first three commands. Use a trusted cache matching the [pinned Mathlib revision](../THIRD_PARTY_NOTICES.md). The scripts do not authenticate a supplied cache’s revision. The cache directory must contain `.lake/build/lib/lean` and `.lake/packages/*/.lake/build/lib/lean`.

```sh
python3 -B official/check_bridge.py . work/olean board-check --propagate
python3 -B official/audit_types.py work/olean board-check
python3 -B official/export_board.py work/olean board-check --replay
python3 -B official/inspect_board.py board-check/Board15.ndjson
cmp proof/Board15.ndjson board-check/Board15.ndjson && echo "Board15 files are identical"
```

The bridge checks both bounds and derives upper bounds 154, 164, 174 and 184 for sizes 15 × 16, 16 × 16, 16 × 17 and 17 × 17 respectively. The direct type tests exercise the pinned upstream checking functions locally. They do not run the submission service.

The third command replays the freshly generated export. The fourth checks 16 target records, two type-index comparisons and the allowed axioms. It can print `PASS` even if the bytes differ. For byte identity, require the prefix check to report `True` and the `cmp` command to exit successfully. Investigate any mismatch separately.

## Optional checks

To inspect proof-body references in a fresh Exact15 export, run `python3 -B tools/paths.py Exact15 work`. This traces dependencies without typechecking.

For a second kernel implementation, install `nanoda_bin` on PATH. Run each command independently on a machine with ample memory. The first uses the restored Board15. The second uses the fresh Exact15. The third regenerates BoardRules from the bridge build and invokes both checkers. If using a local Mathlib cache, append the same cache argument to that third command.

```sh
python3 -B verify_export.py nanoda
python3 -B check.py nanoda --work work -j 1
python3 -B official/replay_rules.py work/olean board-check
```

The historical full Nanoda attempts did not finish. The checks on BoardRules cover general lemmas only. [Recorded checks](RESULTS.md) give the precise scope and the export digests.

## Provenance

The following links identify the earlier results and exact upstream snapshot used by this project.

- [Leaps in Bounds entry](https://leapsinbounds.org/constants/zarankiewicz-15-4/) and [previous upper-bound certificate, PR #696](https://github.com/daniel-munro/leaps-in-bounds/pull/696)
- [pinetail-a’s lower-bound matrix](https://github.com/daniel-munro/leaps-in-bounds/blob/fc842d169def986ba9802315521ddcd3bfbd10c3/certificates/zarankiewicz/zarankiewicz-15-4-lower-145.yml)
- [Moshe Barak, Two exact Zarankiewicz numbers](https://doi.org/10.5281/zenodo.25423323) and the [14 × 14 proof](https://github.com/daniel-munro/leaps-in-bounds/tree/fc842d169def986ba9802315521ddcd3bfbd10c3/formal/LeapsInBounds/Proofs/Z14129)
- [Statement module](https://github.com/daniel-munro/leaps-in-bounds/blob/fc842d169def986ba9802315521ddcd3bfbd10c3/formal/LeapsInBounds/Statements/Zarankiewicz.lean) and [upstream checking functions](https://github.com/daniel-munro/leaps-in-bounds/blob/fc842d169def986ba9802315521ddcd3bfbd10c3/scripts/check_lean.lean)

The upstream revision is `fc842d169def986ba9802315521ddcd3bfbd10c3`. Its attribution and MIT notices are retained in [ORIGIN.txt](../lean/ext14/ORIGIN.txt), [ext14/LICENSE](../lean/ext14/LICENSE) and [official/LICENSE](../lean/official/LICENSE). [Std14.lean](../lean/src/Std14.lean) derives from that work. See [research credits and third-party notices](../THIRD_PARTY_NOTICES.md) for the upstream licenses and module attributions. This distribution does not specify a separate license for the project's new material.
