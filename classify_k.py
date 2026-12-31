import math


def classify_k(max_k: int = 50, search_n: int = 5000) -> None:
  """Classifies x^3 + y^3 + z^3 = k * T_n under the (-m, -1, m+1) ansatz."""
  obstructed_mod9 = []
  pell_families = []

  for k in range(1, max_k + 1):
    # Check if k * T_n ever avoids the mod-9 obstruction (4 or 5 mod 9)
    remainders = {(k * (n * (n + 1) // 2)) % 9 for n in range(9)}
    if remainders.issubset({4, 5}):
      obstructed_mod9.append(k)

    # Search for minimal positive solution to 3*m*(m+1) = k * n*(n+1)//2
    first_hit = None
    for n in range(1, search_n + 1):
      rhs = k * n * (n + 1)
      if rhs % 6 == 0:
        target = rhs // 6
        m = math.isqrt(target)
        if m * (m + 1) == target:
          first_hit = (n, (-m, -1, m + 1))
          break
    if first_hit:
      pell_families.append((k, first_hit))

  print("Completely obstructed mod 9:", obstructed_mod9)
  for k, (n, sol) in pell_families:
    assert sol[0] ** 3 + sol[1] ** 3 + sol[2] ** 3 == k * (n * (n + 1) // 2)
    print(f"k={k:2d} -> n={n:4d}, tuple={sol}")


if __name__ == "__main__":
  classify_k()
