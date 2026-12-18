from collections import Counter
from itertools import product


def check(prime, exponent, degree_log):
    modulus = prime**exponent
    top = prime**(exponent - 1)
    congruence = prime ** (2 * exponent - degree_log)
    # T is the companion matrix with columns (0, 1), (-1, 2).
    # (T - I)^2 = 0, so its centralizer has the multiplication of dual numbers.
    def multiply(left, right):
        a, b = left
        c, d = right
        return ((a * c - b * d) % modulus, (a * d + b * c + 2 * b * d) % modulus)

    def power(value, n):
        result = (1, 0)
        for _ in range(n):
            result = multiply(result, value)
        return result

    units = {(a, b) for a, b in product(range(modulus), repeat=2) if (a + b - 1) % prime == 0}
    acting = {(a, b) for a, b in units if (a + b - 1) % congruence == 0}
    translations = {(1 + top * a, top * b) for a, b in product(range(prime), repeat=2)}
    powered = {power((1 + prime * a, prime * b), prime ** (exponent - 2))
               for a, b in product(range(prime), repeat=2)}
    assert len(units) == prime ** (2 * exponent - 1)
    assert len(acting) == prime**degree_log
    assert translations <= acting
    assert powered == translations

    remaining = set(acting)
    cosets = 0
    while remaining:
        representative = min(remaining)
        coset = {multiply(representative, translation) for translation in translations}
        assert len(coset) == prime**2 and coset <= remaining
        counts = Counter(a for a, _ in coset)
        classes = {a % top for a in counts}
        assert len(classes) == 1 and len(counts) == prime and set(counts.values()) == {prime}
        remaining -= coset
        cosets += 1
    print(f"p={prime}, e={exponent}, a={degree_log}: "
          f"|S|={len(units)}, |H|={len(acting)}, |U|={len(translations)}, cancelling cosets={cosets}")


check(3, 2, 3)
check(3, 3, 4)
check(5, 2, 3)
