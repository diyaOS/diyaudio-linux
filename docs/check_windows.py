"""Rebuild the published histograms from non-identifying per-second counts.
Run with python3 docs/check_windows.py. Requires Python 3.8+.
"""
import csv
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SERIES = ("audio", "feedback", "xhci", "pipewire", "pulse")


def read(name):
    with (ROOT / name).open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def rank(counts, per_mille):
    target = (sum(counts.values()) * per_mille + 999) // 1000
    seen = 0
    for us, count in sorted(counts.items()):
        seen += count
        if seen >= target:
            return us
    raise ValueError("Empty histogram")


def check():
    bins = {}
    duration = {}
    for row in read("windows-2026-12-23.csv"):
        run = row["run"]
        sec, length, us = (int(row[k]) for k in ("second", "duration_us", "us"))
        key = run, sec
        group = bins.setdefault(key, {})
        if (run not in ("A", "B") or not 1 <= sec <= 10 or us in group
                or not 0 <= us <= 61 or not 0 < length <= 1000000
                or (sec < 10 and length != 1000000)
                or length != duration.setdefault(key, length)):
            raise ValueError(row)
        group[us] = {k: int(row[k]) for k in SERIES}
        if min(group[us].values()) < 0:
            raise ValueError(row)
    total = read("merenja-2026-12-23.csv")
    if [int(r["us"]) for r in total] != list(range(62)):
        raise ValueError("Unexpected bins")
    for run in ("A", "B"):
        for seconds in (10, 9):
            keys = [(run, i) for i in range(1, seconds + 1)]
            length = sum(duration[k] for k in keys) / 1e6
            print(f"{run}  {length:.6f} s    n   P50 P95 P99 P99.9 Max   >30 us")
            for name in SERIES:
                hist = Counter()
                for k in keys:
                    hist.update({u: series[name] for u, series in bins[k].items()})
                if seconds == 10:
                    for row in total:
                        if hist[int(row["us"])] != int(row[run + "_" + name]):
                            raise ValueError((run, name, row))
                n = sum(hist.values())
                q = [rank(hist, p) for p in (500, 950, 990, 999, 1000)]
                tail = sum(v for u, v in hist.items() if u > 30)
                print(f"{name:12} {n:6}", *(f"{v:4}" for v in q), f"{tail:7}")
                if name == "audio":
                    print(f"  {n / length:.3f} audio resubmissions/s")
    print("All 620 histogram counts match.")


if __name__ == "__main__":
    check()
