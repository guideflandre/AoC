## Day 3
## Part 1

## setwd("/home/kingdef/Documents/personal/projects/AoC/2026/R/day3/")
setwd("/home/guillaumedeflandre/Documents/drive_perso/adventOfCode/AoC/2026/R/day3/")

inputLines <- readLines("./input.txt")
gridSize <- length(inputLines)

## Is the map a square ?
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

## Part 2

inputLines <- readLines("./input.txt")
gridSize <- length(inputLines)
stopifnot(all(nchar(inputLines) == gridSize))

characters <- do.call(rbind, strsplit(inputLines, ""))
treeMap <- characters == "#"

## Row and column coordinates of every tree
treeCoords <- which(treeMap, arr.ind = TRUE)
treeRows <- treeCoords[, 1]
treeCols <- treeCoords[, 2]
treeTotal <- nrow(treeCoords)

## Returns TRUE if (row, col) lies on the map and holds a tree
isTree <- function(row, col) {
  row >= 1 && row <= gridSize && col >= 1 && col <= gridSize && treeMap[row, col]
}

rotationCount <- 0L

for (a in seq_len(treeTotal)) {
  for (b in seq_len(treeTotal)) {
    if (a == b) next

    dRow <- treeRows[b] - treeRows[a]
    dCol <- treeCols[b] - treeCols[a]

    ## Rotate the edge vector by 90 degrees to locate the other two corners
    if (isTree(treeRows[b] - dCol, treeCols[b] + dRow) &&
        isTree(treeRows[a] - dCol, treeCols[a] + dRow)) {
      rotationCount <- rotationCount + 1L
    }
  }
}

## Each square is counted once for each of its four edges
squareCount <- rotationCount %/% 4L
squareCount
