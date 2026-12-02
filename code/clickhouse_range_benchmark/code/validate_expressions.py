"""Exhaustively validate the SQL expression recurrence with exact Python sets."""
from benchmark import DESIGNS, le_expr

checks = 0
for cardinality, designs in DESIGNS.items():
    for bases in designs:
        env = {'universe': set(range(cardinality)),
               'bitmapAnd': lambda x, y: x & y, 'bitmapOr': lambda x, y: x | y}
        for value in range(cardinality):
            rest = value
            for i, base in enumerate(bases):
                digit = rest % base
                rest //= base
                for j in range(base - 1):
                    env.setdefault(f'b{i}_{j}', set())
                    if digit <= j:
                        env[f'b{i}_{j}'].add(value)
        for threshold in range(cardinality):
            actual = eval(le_expr(threshold, bases), {'__builtins__': {}}, env)
            assert actual == set(range(threshold + 1)), (cardinality, bases, threshold)
            checks += 1
print(f'PASS: {checks} exhaustive threshold expression checks')
