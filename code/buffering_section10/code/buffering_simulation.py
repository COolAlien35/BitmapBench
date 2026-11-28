"""Section 10: bitmap buffering, using Equation (5) of Chan & Ioannidis.

Run from any directory with Python 3, numpy and matplotlib installed.
Bases are stored low-order first: bases[0] is b_1 in the paper.
These are scan-count simulations, not disk latency measurements.
"""

import argparse
import csv
from itertools import product
from math import ceil, log2, prod
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

RESULTS = Path(__file__).resolve().parents[1] / "results"


def scan_cost(bases, buffered):
    """Equation (5); f_i may be fractional for expected random allocation."""
    assert len(bases) == len(buffered)
    assert all(0 <= f <= b - 1 for b, f in zip(bases, buffered))
    return 2 * (len(bases) - sum((1 + f) / b for b, f in zip(bases, buffered))
                + ((1 + buffered[0]) / bases[0] - 1) / 3)


def allocate(bases, m, policy="optimal"):
    """Fill whole bitmap slots. Optimal ordering is Theorem 10.1."""
    # Equation (5) gives saving 4/(3*b_1) for component 1,
    # and 2/b_i for every other component. Sorting these also handles ties.
    gains = [4 / (3 * bases[0])] + [2 / b for b in bases[1:]]
    if policy == "random":
        # Expected allocation when choosing m slots uniformly without replacement.
        return [min(m, sum(b - 1 for b in bases)) * (b - 1)
                / sum(b - 1 for b in bases) for b in bases]
    if policy == "optimal":
        order = sorted(range(len(bases)), key=lambda i: -gains[i])
    elif policy == "largest_first":
        order = sorted(range(len(bases)), key=lambda i: -bases[i])
    else:
        raise ValueError(policy)
    allocation = [0] * len(bases)
    left = min(m, sum(b - 1 for b in bases))
    for i in order:
        allocation[i] = min(left, bases[i] - 1)
        left -= allocation[i]
    return allocation


def candidate_indexes(cardinality, space_limit):
    """Enumerate a bounded design set, rather than claim a global frontier.

    Sorted base multisets have product in [C, 2C] and space <= limit.
    Each distinct choice of low-order base is included, since b_1 is special.
    Other component permutations have identical cost under Equation (5).
    """
    candidates = set()

    def visit(prefix, capacity, minimum):
        if capacity >= cardinality:
            for low in set(prefix):
                rest = list(prefix)
                rest.remove(low)
                candidates.add((low, *rest))
        if len(prefix) >= ceil(log2(cardinality)):
            return
        used = sum(b - 1 for b in prefix)
        maximum = min(2 * cardinality // capacity, space_limit - used + 1)
        for b in range(minimum, maximum + 1):
            visit((*prefix, b), capacity * b, b)

    visit((), 1, 2)
    return sorted(candidates)


def monte_carlo(bases, buffered, queries, rng):
    """Random reference simulation under the paper's uniform-hit assumption.

    Equal probability for six operators: 2/3 range, 1/3 equality.
    Component digits are sampled uniformly over their full base domains.
    Each referenced bitmap independently hits with probability f_i/(b_i-1).
    This checks the model assumptions, not a real cache implementation.
    """
    is_equality = rng.random(queries) < 1 / 3
    scans = np.zeros(queries, dtype=int)
    for i, (b, f) in enumerate(zip(bases, buffered)):
        digit = rng.integers(0, b, queries)
        equality_refs = 2 - ((digit == 0) | (digit == b - 1)).astype(int)
        if i == 0:
            refs = np.where(is_equality, equality_refs, (digit < b - 1).astype(int))
        else:
            refs = equality_refs
        scans += rng.binomial(refs, 1 - f / (b - 1))
    return float(scans.mean()), float(scans.std(ddof=1) / np.sqrt(queries))


def save_csv(name, rows):
    with (RESULTS / name).open("w", newline="") as file:
        writer = csv.DictWriter(file, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def save_plot(name):
    plt.tight_layout()
    plt.savefig(RESULTS / name, dpi=180)
    plt.close()


def verify_policy():
    """Compare greedy allocation with every allocation for small indexes."""
    checked = 0
    for n in (1, 2, 3):
        for bases in product(range(2, 6), repeat=n):
            best = {}
            for allocation in product(*(range(b) for b in bases)):
                m = sum(allocation)
                best[m] = min(best.get(m, float("inf")), scan_cost(bases, allocation))
            for m, cost in best.items():
                assert abs(scan_cost(bases, allocate(bases, m)) - cost) < 1e-10
                checked += 1
    return checked


def run(queries, seed):
    RESULTS.mkdir(parents=True, exist_ok=True)
    rng = np.random.default_rng(seed)
    plt.rcParams.update({"font.size": 10, "axes.grid": True, "grid.alpha": 0.25})
    checked = verify_policy()

    # A deliberately uneven index makes the policy differences visible.
    # Low-order first: paper notation would display <20, 5, 10>.
    bases = (10, 5, 20)
    slots = sum(b - 1 for b in bases)
    policy_rows = []
    plt.figure(figsize=(7, 4.5))
    for policy, label, marker in [("optimal", "Paper policy", "o"),
                                   ("random", "Random slots (expected)", "s"),
                                   ("largest_first", "Largest base first", "^")]:
        costs = []
        for m in range(slots + 1):
            allocation = allocate(bases, m, policy)
            cost = scan_cost(bases, allocation)
            costs.append(cost)
            policy_rows.append(dict(policy=policy, buffered_bitmaps=m,
                                    bases=str(bases), allocation=str(allocation), scans=cost))
        plt.plot(range(slots + 1), costs, marker=marker, markevery=4, label=label)
    plt.xlabel("Buffered bitmaps, m")
    plt.ylabel("Expected disk scans per query")
    plt.title("Buffer allocation policies (C = 1000)")
    plt.legend()
    save_plot("buffer_policy_comparison.png")
    save_csv("buffer_policy_comparison.csv", policy_rows)

    # Figure 17-style curves: best nondominated points in the stated search set.
    candidates = candidate_indexes(1000, 200)
    frontier_rows = []
    plt.figure(figsize=(7, 4.5))
    for m in range(7):
        by_space = {}
        for design in candidates:
            space = sum(b - 1 for b in design)
            if m >= space:  # Paper considers m < Space(I).
                continue
            cost = scan_cost(design, allocate(design, m))
            if space not in by_space or cost < by_space[space][0]:
                by_space[space] = (cost, design)
        best = float("inf")
        points = []
        for space, (cost, design) in sorted(by_space.items()):
            if cost < best - 1e-10:
                points.append((space, cost))
                frontier_rows.append(dict(buffered_bitmaps=m, space_bitmaps=space,
                                          expected_scans=cost, bases=str(design)))
                best = cost
        x, y = zip(*points)
        plt.plot(x, y, ".-", linewidth=1, label=f"m = {m}")
    plt.xlabel("Index space (number of bitmaps)")
    plt.ylabel("Expected disk scans per query")
    plt.title("Space-time tradeoff with buffering (C = 1000)\nBounded design search, Figure 17-style")
    plt.legend(ncol=2)
    save_plot("space_time_tradeoff.png")
    save_csv("space_time_frontier.csv", frontier_rows)

    validation = []
    for m in range(slots + 1):
        f = allocate(bases, m)
        mean, se = monte_carlo(bases, f, queries, rng)
        model = scan_cost(bases, f)
        validation.append(dict(buffered_bitmaps=m, model_scans=model,
                               simulated_scans=mean, standard_error=se,
                               absolute_error=abs(model - mean)))
    plt.figure(figsize=(7, 4.5))
    plt.plot(range(slots + 1), [r["model_scans"] for r in validation], label="Equation (5)")
    plt.errorbar(range(slots + 1), [r["simulated_scans"] for r in validation],
                 yerr=[1.96 * r["standard_error"] for r in validation],
                 fmt=".", capsize=2, label="Simulation, 95% intervals")
    plt.xlabel("Buffered bitmaps, m")
    plt.ylabel("Disk scans per query")
    plt.title(f"Model vs random reference simulation\n{queries:,} queries per buffer size")
    plt.legend()
    save_plot("model_vs_simulation.png")
    save_csv("model_validation.csv", validation)

    # Show where the paper policy spends its memory budget.
    allocations = np.array([allocate(bases, m) for m in range(slots + 1)])
    plt.figure(figsize=(7, 4.5))
    bottom = np.zeros(slots + 1)
    for i, b in enumerate(bases):
        plt.bar(range(slots + 1), allocations[:, i], bottom=bottom,
                label=f"Component {i + 1}: base {b}")
        bottom += allocations[:, i]
    plt.xlabel("Available buffer slots, m")
    plt.ylabel("Slots assigned to each component")
    plt.title("How the paper policy fills the buffer")
    plt.legend()
    save_plot("buffer_allocation.png")
    save_csv("buffer_allocation.csv", [dict(buffered_bitmaps=m,
             component1=int(a[0]), component2=int(a[1]), component3=int(a[2]))
             for m, a in enumerate(allocations)])

    summary = (f"Seed: {seed}\nQueries per buffer size: {queries}\n"
               f"Small-case exhaustive policy checks passed: {checked}\n"
               f"C=1000 candidate designs: {len(candidates)}\n"
               "Search limits: product in [1000, 2000], space <= 200, components <= 10\n"
               f"Largest model/simulation error: {max(r['absolute_error'] for r in validation):.6f} scans\n")
    (RESULTS / "run_summary.txt").write_text(summary)
    print(summary)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--queries", type=int, default=100000)
    parser.add_argument("--seed", type=int, default=42)
    args = parser.parse_args()
    if args.queries < 2:
        parser.error("--queries must be at least 2")
    run(args.queries, args.seed)
