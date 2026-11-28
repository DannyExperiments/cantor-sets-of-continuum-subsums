"""Exact finite-prefix replay for the dyadic pair example."""
from fractions import Fraction
from itertools import product


def audit(digits):
    choices = list(product((0, 1), repeat=digits))
    weights = [Fraction(1, 4**k) for k in range(1, 2 * digits + 1)]
    sums = set()
    original_sum = sum(weights)
    for pattern in choices:
        represented_sum = original_sum + sum(
            bit * weights[2 * i + 1] for i, bit in enumerate(pattern)
        )
        representations = set()
        for odd_bits in choices:
            binary = tuple(
                bit
                for odd, reserve in zip(odd_bits, pattern)
                for bit in (odd, 1 - odd, reserve, 1)
            )
            direct = sum(bit * weight for bit, weight in zip(binary, (w for w in weights for _ in range(2))))
            assert direct == represented_sum
            representations.add(binary)
        assert len(representations) == len(choices)
        sums.add(represented_sum)
    assert len(sums) == len(choices)
    assert original_sum in sums
    print(f"{digits} digits: {len(sums)} outputs, {len(choices)} representations per output")


for depth in range(1, 7):
    audit(depth)
