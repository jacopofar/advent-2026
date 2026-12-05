def can_go_with(n: int, val: str) -> bool:
    """Can we print this value with a cycle of n?"""
    for off in range(n):
        overlaps = set([
            e
            for e in val[off::n]
            if e != '?'
        ])
        print(f'overlaps for {n=} {off=}: {overlaps}')
        if len(overlaps) > 1:
            return False
    return True


if __name__ == '__main__':
    input: list[str] = []
    with open('advent_2026/data/day04.txt') as fr:
        input = [l.strip() for l in fr.readlines()]
    part1_sol = 0

    for line in input:
        print(f'\n\n---- testing {line}\n')
        for cl in range(1, len(line)+1):
            if can_go_with(cl, line):
                print(f'line {line} can be done with {cl}')
                part1_sol += cl
                break

    print('part 1:', part1_sol)
    singleline = ''.join(input)
    for cl in range(1, len(singleline)+1):
        if can_go_with(cl, singleline):
            print('part 2:', cl)
            break
