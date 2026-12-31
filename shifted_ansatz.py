import math


def test_shifted_families(
    k: int = 24, max_c: int = 10, max_n: int = 2000
) -> None:
  """Tests (-m, -c, m+c) families using exact identity (-m)^3 + (-c)^3 + (m+c)^3 = 3*c*m*(m+c)."""
  print(f"Testing (-m, -c, m+c) families for k = {k}:")
  for c in range(1, max_c + 1):
    hits = []
    for n in range(1, max_n + 1):
      rhs = k * (n * (n + 1) // 2)
      if rhs % (3 * c) == 0:
        target = rhs // (3 * c)
        disc = c**2 + 4 * target
        root = math.isqrt(disc)
        if root * root == disc and (root - c) % 2 == 0:
          m = (root - c) // 2
          if m > 0:
            sol = (-m, -c, m + c)
            assert sol[0] ** 3 + sol[1] ** 3 + sol[2] ** 3 == rhs
            hits.append((n, sol))
            if len(hits) >= 3:
              break
    print(f"  c={c:2d} -> {hits if hits else 'No solutions found'}")


if __name__ == "__main__":
  test_shifted_families(k=24)
