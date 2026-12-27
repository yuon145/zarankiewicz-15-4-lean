# Why 145 is attainable and 146 is impossible

[Repository](../README.md) · [Verification](VERIFICATION.md) · [Final theorem](../lean/src/Exact15.lean)

## A test for four rows

For a row $i$, let $S_i$ be the set of columns containing a one in that row. Four different rows make a forbidden submatrix exactly when their four sets share at least four columns. This test permits arbitrary gaps between rows and between columns.

In [pinetail-a’s example](../lean/ten/zarankiewicz-15-4-lower-145.yml), five rows have nine ones and ten rows have ten ones, giving $5\cdot9+10\cdot10=145$. The illustration uses numbering from 1. The four rows shaded blue, 5, 8, 11 and 14, have exactly three common columns, 3, 7 and 13.

![The 15 by 15 witness, with four selected rows and their three common columns highlighted.](witness.svg)

Here are all $\binom{15}{4}=1,365$ choices of four rows, grouped by the size of their intersection.

| Common columns | 0 | 1 | 2 | 3 | 4 or more |
| --- | ---: | ---: | ---: | ---: | ---: |
| Choices of four rows | 50 | 260 | 695 | 360 | 0 |

The [Lean witness](../lean/src/Witness.lean) verifies the lower bound. An independent [Python check](../lean/tools/check_lower.py) compares the witness with the YAML file and tests all $1,365^2=1,863,225$ choices of both rows and columns.

## The deletion bound

Suppose a matrix avoids the forbidden submatrix and has at least 146 ones. Changing ones to zeros cannot create a forbidden submatrix. We can therefore keep exactly 146.

Let $r_i$ and $c_j$ denote the row and column sums. Deleting row $i$ and column $j$ leaves a 14 × 14 matrix with at most 129 ones, by the [order 14 theorem](../lean/src/Public14.lean). For every pair of indices,

$$r_i+c_j-M_{ij} \ge 146-129=17.$$

The subtraction counts the intersection just once. If any row had at most seven ones, every column would need at least ten. The total would then be at least 150. The same argument applies to columns.

A line is a row or a column. Its degree is its sum. All degrees are at least eight. A row of degree eight and a column of degree eight cannot coexist because deleting them removes at most 16 ones. We may transpose the matrix to place a degree-eight line among the rows. If no such line exists, every degree is at least nine and some degree is at least ten, since $15\cdot9<146$.

## The five exclusions

[Split.lean](../lean/src/Split.lean) formalizes the exhaustive split. The maximum in cases 2–5 is taken over both rows and columns. Each reduction starts from a hypothetical counterexample, so the initial matrix need not have any symmetry.

| Case | Main reduction | Lean entry point |
| --- | --- | --- |
| 1. Minimum 8 | Choose a row of degree eight. Encode the zeros below its eight ones and rule out completions by the seven other columns. | [Review75.exclude_small_given](../lean/src/JobsDone.lean) |
| 2. Minimum at least 9, maximum 10 | Cover the admissible 14 × 10 projections by a [list of 50](../lean/src/All50.lean). Exclude each extension to the five remaining columns. | [EightB.exclude_ten](../lean/src/Phase8B.lean) |
| 3. Maximum 11 | The four columns missed by a degree-eleven row have total degree at least 42. Applying this in both orientations forces one row both inside and outside the same set of nine rows. | [Nine.exclude_eleven](../lean/src/Phase9.lean) · [Contradiction](../lean/src/NineCorner.lean) |
| 4. Maximum 12 or 13 | Choose an orientation, a row and eleven of its occupied columns so that the other fourteen rows contain at least 94 ones in those columns. Show that none of the 1,583 terminal blocks can extend. | [PairTen.heavy](../lean/src/HeavyPivot.lean) · [Ten.exclude_middle](../lean/src/Phase10.lean) |
| 5. Maximum 14 or 15 | Remove a maximum row and a [suitable column](../lean/src/HMatrix.lean). The 14 × 14 remainder has at least 118 ones and satisfies intersection constraints that exclude every such remainder. | [High.exclude_fourteen](../lean/src/Phase9High.lean) |

## How to audit the finite search

In case 4 the chosen row can have degree 11 even when the maximum is 12. The [choice of row and columns](../lean/src/HeavyPivot.lean) gives a 14 × 11 block with at most $154-94=60$ zeros. Encode each row by the set of positions of its zeros. The union of the zero sets of three rows must have size at least eight. Otherwise at least four columns would be all ones in those three rows and the chosen row.

The proof must cover every possible counterexample and reject every possible completion. These are distinct obligations. The [coverage proof](../lean/src/WAll.lean) justifies reducing the search by permutations. The [exclusion proof](../lean/src/NoWide.lean) uses the verified terminal cases. The 1,583 terminal blocks count search outputs. They need not be pairwise inequivalent.

The [C++ checker](../lean/tools/coverage.cpp) reconstructs candidates under the projected constraints. For a symmetry cut, it checks explicit row indices and a single column permutation giving a smaller prefix. The [Python checker](../lean/tools/support_check.py) tests possible extra columns. See the Korean notes on [the choice of block](HEAVY_ko.md), [the two remaining configurations](SIGNATURES_ko.md) and [the extension tests](PHASE10_ko.md).

## From the cases to the theorem

[Complete15.lean](../lean/src/Complete15.lean) derives the upper bound given the order 14 input. [Public14.lean](../lean/src/Public14.lean) supplies it from the bundled proof. [Exact15.lean](../lean/src/Exact15.lean) then proves the maximum, the explicit threshold statement and a formulation using injective choices of rows and columns. [Max44.lean](../lean/src/Max44.lean) defines the maximum over attainable weights.

The [bridge](../lean/optional/OfficialDefs.lean) converts between lists and finite sets and identifies the two counting functions. [Official10.lean](../lean/optional/Official10.lean) applies both results to the [pinned Leaps in Bounds definitions](../lean/optional/Statements/Zarankiewicz.lean). The [direct check](../lean/official/DirectType10.lean) uses each theorem at its expected type without further arguments.
