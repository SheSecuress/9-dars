def combine(n:int, k:int) -> list:
    natija = []

    for i in range(1,n):
        for j in range(i + 1, n + 1):
            natija.append([i, j])
    return natija

print(combine(4,2)) 