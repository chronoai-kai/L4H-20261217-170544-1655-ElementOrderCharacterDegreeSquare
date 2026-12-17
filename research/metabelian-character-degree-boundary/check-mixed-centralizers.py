from itertools import product
from time import monotonic

p, e = 3, 3
modulus, top = p**e, p**(e-1)
moduli = modulus, modulus, p
zero = (0, 0, 0)
x, hx, short = ((1, 0, 0), (0, 1, 0), (0, 0, 1))
identity = x, hx, short


def apply(matrix, vector):
    return tuple(sum(column[row] * a for column, a in zip(matrix, vector)) % m
                 for row, m in enumerate(moduli))


def compose(left, right):
    return tuple(apply(left, column) for column in right)


def power(a, n):
    result = identity
    for _ in range(n):
        result = compose(result, a)
    return result


def poly(a, b, h):
    return tuple(tuple((a*i + b*j) % m for i, j, m in zip(col1, col2, moduli))
                 for col1, col2 in zip(identity, h))


def add_to_identity(pfactor, a):
    return tuple(tuple((i + pfactor*j) % m for i, j, m in zip(col1, col2, moduli))
                 for col1, col2 in zip(identity, a))


def centralizer(h):
    for a, b, short_component in product(range(modulus), range(modulus), range(p)):
        if (a+b) % p != 1:
            continue
        first = a, b, short_component
        second = apply(h, first)
        for u, v in product(range(p), repeat=2):
            candidate = first, second, (top*u, top*v, 1)
            if compose(h, candidate) == compose(candidate, h):
                yield candidate


def verify(h, split):
    candidates = set(centralizer(h))
    assert len(candidates) == p**(2*e + split)
    powers = {power(add_to_identity(p, poly(a, b, h)), p**(e-2))
              for a, b in product(range(modulus), repeat=2)}
    full_top = {add_to_identity(top, poly(a, b, h))
                for a, b in product(range(p), repeat=2)}
    assert powers == full_top and len(full_top) == p*p and full_top <= candidates
    assert {apply(unit, x) for unit in full_top} == {
        ((1 + top*a) % modulus, top*b, 0) for a, b in product(range(p), repeat=2)
    }
    if split:
        commuting = {unit for unit in candidates if unit[0][2] == 0}
        assert len(commuting) == p**(2*e)
        first = ((1, 0, 1), (0, 1, 1), short)
        second = (x, hx, (2*top, top, 1))
        assert first in candidates and second in candidates
        assert compose(first, second) != compose(second, first)
    print(f"h {h}, centralizing units {len(candidates)}, top translations {len(full_top)}")


started = monotonic()
try:
    for c, u, v, split in ((0, 0, 0, 1), (1, 2, 1, 0), (0, 1, 0, 0)):
        h = hx, (modulus-1, 2, c), (top*u, top*v, 1)
        assert power(h, p**(2*e+2)) == identity
        verify(h, split)
finally:
    print(f"elapsed {monotonic() - started:.3f} s")
