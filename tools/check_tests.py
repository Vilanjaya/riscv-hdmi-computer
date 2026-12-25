"""Breaks one instruction at a time in the model and makes sure the tests notice."""
from multiprocessing import Pool

import asm
import make_tests
import model


def noticed(job):
    words, name, good, count = job
    try:
        output, _, _ = model.run(words, limit=2 * count, broken=name)
        return output != good
    except (RuntimeError, IndexError, KeyError, OverflowError):
        return True                            # crashed or got stuck


if __name__ == "__main__":
    words = asm.assemble(make_tests.build())
    good, count, used = model.run(words)
    names = sorted(used - {"fence"})
    with Pool(4) as pool:
        results = pool.map(noticed, [(words, name, good, count) for name in names])
    print(f"{sum(results)} of {len(names)} broken instructions noticed")
    missed = [name for name, ok in zip(names, results) if not ok]
    if missed:
        raise SystemExit("missed: " + ", ".join(missed))
