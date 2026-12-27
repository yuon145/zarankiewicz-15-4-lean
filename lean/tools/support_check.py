#!/usr/bin/env python3
"""Independent Phase 10 terminal check using sets of column supports.

Run with Python 3.10+ and the standard library.
    python3 support_check.py Z15_Phase10/ten/all.txt

Only the 14-by-11 candidate rows are input. This checks all completions of
the supplied endpoints under the stated degree and weight restrictions.
It does not prove that the endpoint list covers all hypothetical matrices.
"""

from collections import Counter
from functools import cache
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import argparse


N = 14
ROWS = (1 << N) - 1
UNIVERSE = (1 << (1 << N)) - 1


def require(condition, message):
    if not condition:
        raise ValueError(message)


def supports(bits):
    """Each bit position s of bits represents one N-bit column support s."""
    while bits:
        bit = bits & -bits
        yield bit.bit_length() - 1
        bits -= bit


# For row i the indices whose ith bit is set alternate in blocks of 2**i.
CONTAINS = {}
for i in range(N):
    width = 1 << i
    CONTAINS[width] = (UNIVERSE // ((1 << width) + 1)) << width


@cache
def at_least(q, k):
    """Return the set of supports meeting q in at least k rows."""
    if k == 0:
        return UNIVERSE
    if q.bit_count() < k:
        return 0
    bit = q & -q
    rest = q - bit
    return at_least(rest, k) | (CONTAINS[bit] & at_least(rest, k - 1))


WEIGHTS = [at_least(ROWS, i) ^ at_least(ROWS, i + 1) for i in range(N + 1)]
for weight, family in enumerate(WEIGHTS):
    require(all(s.bit_count() == weight for s in supports(family)), "weight partition")
require(sum(s.bit_count() for s in WEIGHTS) == 1 << N, "coverage of support space")
for bit, family in CONTAINS.items():
    require(family.bit_count() == 1 << (N - 1), "row family size")
    require(all(s & bit for s in supports(family)), "row family contents")


def inspect(line):
    """Input row masks use 1 for a missing entry. Column masks use 1 for presence."""
    rows = list(map(int, line.split()))
    require(len(rows) == N, "wrong row count")
    require(all(0 <= r < (1 << 11) and 1 <= r.bit_count() <= 6 for r in rows),
            "internal row outside band")
    cols = [sum(1 << i for i, r in enumerate(rows) if not (r >> j) & 1)
            for j in range(11)]
    require(all(8 <= s.bit_count() <= 12 for s in cols), "column outside band")
    require(all((r | t).bit_count() >= 5 for r, t in combinations(rows, 2)),
            "two rows share more than six ones inside")
    require(all((r | t | u).bit_count() >= 8 for r, t, u in combinations(rows, 3)),
            "four common columns including pivot")
    total = sum(c.bit_count() for c in cols)
    require(total >= 94, "insufficient internal weight")
    return cols, total


def visit(cols, candidates, count, need, ceiling, levels):
    """Add four columns avoiding the pivot in nonincreasing (weight, mask) order.

    A new column must meet every old triple of columns in at most three rows.
    The inherited filter already covers triples without the last column.
    Equal masks are allowed and combinations selects distinct positions.
    """
    levels[count] += 1
    if count == 4:
        require(need == 0, "weight balance")
        return
    slots = 4 - count
    lo = max(9, (need + slots - 1) // slots)
    hi = min(13, ceiling.bit_count(), need - 9 * (slots - 1))
    for weight in range(hi, lo - 1, -1):
        for s in supports(candidates & WEIGHTS[weight]):
            if weight == ceiling.bit_count() and s > ceiling:
                continue
            remaining = candidates
            for x, y in combinations(cols, 2):
                remaining &= ~at_least(x & y & s, 4)
            visit(cols + [s], remaining, count + 1, need - weight, s, levels)


def verify(path):
    raw = path.read_bytes()
    print("Input SHA256", sha256(raw).hexdigest())
    lines = raw.decode("ascii").splitlines()
    require(lines, "empty table")
    print("Input endpoints", len(lines))
    levels = [0] * 5
    histogram = Counter()
    plus = []
    checked = pairs = before = after = 0
    for index, line in enumerate(lines, 1):
        cols, t = inspect(line)
        histogram[t] += 1
        avoid = at_least(ROWS, 9) ^ at_least(ROWS, 14)
        meet = at_least(ROWS, 8) ^ at_least(ROWS, 13)
        checked += meet.bit_count()
        for x, y, z in combinations(cols, 3):
            avoid &= ~at_least(x & y & z, 4)
            # When the new column meets the pivot, the pivot itself is
            # already one of the four rows shared with any original triple.
            meet &= ~at_least(x & y & z, 3)
        visit(cols, avoid, 0, 146 - 11 - t, ROWS, levels)
        for s in supports(meet):
            plus.append((index, s, t, s.bit_count()))
            # Pivot degree d <= 13. Its d entries have already been counted.
            # The last three columns carry at least 'need' entries among
            # these 14 rows. The two largest carry at least ceil(2 need/3).
            need = 146 - 13 - t - s.bit_count()
            lower = max(0, (2 * need + 2) // 3 - N)
            possible = at_least(ROWS, lower)
            pairs += possible.bit_count()
            # Every hypothetical intersection must meet every pair of old
            # columns in at most three rows, even after column 12 is added.
            for x, y in combinations(cols, 2):
                possible &= ~at_least(x & y, 4)
            before += possible.bit_count()
            for x in cols:
                possible &= ~at_least(x & s, 4)
            after += possible.bit_count()
    print("Internal weight frequencies", dict(sorted(histogram.items())))
    print("Pivot 11 surviving paths by depth", levels)
    print("Pivot 12 or 13 extra supports tested", checked)
    print("Survivors (1-based line, support, T, weight)", plus)
    print("Intersections considered", pairs)
    print("After checking the first eleven columns only", before)
    print("After also checking column twelve", after)
    require(levels[-1] == 0 and after == 0, "unexcluded endpoints")
    print("PASS terminal check. Exhaustiveness of the input list is separate.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("table", type=Path)
    verify(parser.parse_args().table)
