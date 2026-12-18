input <- as.numeric(readLines("./input.txt"))

res <- as.numeric(names(tail(sort(table(input)), 3)))
res <- as.numeric(names(head(sort(table(input)), 3)))

res[1] * res[2] * res[3]
