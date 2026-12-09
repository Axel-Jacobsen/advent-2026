#! /usr/bin/env python3

from collections import defaultdict
from pathlib import Path


def get_input():
    with open(Path(__file__).resolve().parent.parent / "inputs" / "day1.txt") as f:
        return [int(x) for x in f.readlines()]


def get_test_input():
    return [
        57,
        57,
        55,
        57,
        76,
        78,
        57,
        45,
        43,
        78,
        43,
        76,
        43,
        78,
        57,
        45,
        57,
        76,
        43,
        43,
        76,
    ]


def part1(inp: list[int]) -> int:
    counts = defaultdict(int)

    # count all the items
    for i in inp:
        counts[i] += 1

    # find top three
    top_three = [
        id for (id, count) in sorted(list(counts.items()), key=lambda pair: pair[1])
    ][-3:]

    return top_three[0] * top_three[1] * top_three[2]


# gross just copying, but w/e
def part2(inp: list[int]) -> int:
    counts = defaultdict(int)

    # count all the items
    for i in inp:
        counts[i] += 1

    # find min three
    min_three = [
        id for (id, count) in sorted(list(counts.items()), key=lambda pair: pair[1])
    ][:3]

    return min_three[0] * min_three[1] * min_three[2]


if __name__ == "__main__":
    import sys

    if "test" in sys.argv:
        inp = get_test_input()
    else:
        inp = get_input()

    print(part1(inp))
    print(part2(inp))
