## Day 3
## Part 1

setwd("/home/kingdef/Documents/personal/projects/AoC/2026/R/day3/")

inputLines <- readLines("./input.txt")
gridSize <- length(inputLines)

## The map must be square for the puzzle to apply
stopifnot(all(nchar(inputLines) == gridSize))

characters <- do.call(rbind, strsplit(inputLines, ""))
treeMap <- (characters == "#") * 1L

squareCount <- 0L

for (row in seq_len(gridSize)) {
  treeCols <- which(treeMap[row, ] == 1L)
  if (length(treeCols) < 2) next

  cornerPairs <- combn(treeCols, 2)

  for (k in seq_len(ncol(cornerPairs))) {
    leftCol <- cornerPairs[1, k]
    rightCol <- cornerPairs[2, k]
    bottomRow <- row + (rightCol - leftCol)

    if (bottomRow > gridSize) next

    if (treeMap[bottomRow, leftCol] == 1L && treeMap[bottomRow, rightCol] == 1L) {
      squareCount <- squareCount + 1L
    }
  }
}

squareCount
