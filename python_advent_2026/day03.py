if __name__ == '__main__':
    sharps: set[tuple[int, int]] = set()
    with open('advent_2026/data/day03.txt') as fr:
        for lidx, line in enumerate(fr):
            for cidx, c in enumerate(line):
                if c == '#':
                    sharps.add((lidx, cidx))

    # now for each sharp we find let's assume it's the top left one of a square
    # let's number them 0, 1, 2, 3 clockwise
    num_squares = 0
    for l0, c0 in sharps:
        for l1, c1 in sharps:
            # same line
            if l1 != l0:
                continue
            # on the right
            if c1 <= c0:
                continue
            # ok so we got a good candidate for vertex 1
            # now we can calculate the positions of the other two
            # same column as c1
            c2 = c1
            l2 = l1 + (c1 - c0)
            if (l2, c2) not in sharps:
                continue
            c3 = c0
            l3 = l1 + (c1 - c0)
            if (l3, c3) in sharps:
                num_squares += 1
    print('part 1:', num_squares)


