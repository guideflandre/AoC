library(stringr)

input <- readLines("./input.txt")
input <- unlist(str_split(input, ""))

input2 <- c(
    rep("r", sum(input == "r")),
    rep("v", sum(input == "v")),
    rep("b", sum(input == "b")),
    rep("g", sum(input == "g")),
    rep("y", sum(input == "y")),
    rep("o", sum(input == "o"))
)

colours <- c("r" = 1, "o" = 2, "y" = 3, "g" = 4, "b" = 5, "v" = 6)
currentCol <- "r"
res <- 0
for (i in input2) {
    dist <- colours[i] - colours[currentCol]
    if (dist == 0) {
        dist <- 6
    } else if (dist < 0) {
        dist <- 6 + dist
    }
    currentCol <- i
    res <- res + dist
}

res
