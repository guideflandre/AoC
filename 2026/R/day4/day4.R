## Day 4
## Part 1

## setwd("/home/kingdef/Documents/personal/projects/AoC/2026/R/day4/")
setwd("/home/guillaumedeflandre/Documents/drive_perso/adventOfCode/AoC/2026/R/day4/")

library(gtools)

input <- readLines("./input.txt")

## Returns the fewest instructions needed to reprint a barcode
minInstructions <- function(i) {
  n <- nchar(i)
  splitInput <- unlist(strsplit(i, ""))
  letterIndices <- which(splitInput != "?")
  uniqueLetters <- unique(splitInput[letterIndices])

  if (length(uniqueLetters) == 0) return(1L)

  for (k in seq_len(n)) {
    letterGrid <- expand.grid(rep(list(uniqueLetters), k), stringsAsFactors = FALSE)
    letterCombs <- do.call(paste0, letterGrid)

    for (comb in letterCombs) {
      trial <- unlist(strsplit(substr(strrep(comb, ceiling(n / k)), 1, n), ""))

      if (all(splitInput[letterIndices] == trial[letterIndices])) {
        return(k)
      }
    }
  }
}

res <- vapply(input, minInstructions, integer(1))
totalInstructions <- sum(res)
totalInstructions

## Part 2
## ALTERNATIVE APPROACH
barcode <- paste0(input, collapse = "")
splitBarcode <- unlist(strsplit(barcode, ""))
n <- length(splitBarcode)

## Positions and colours of the known symbols only
knownPositions <- which(splitBarcode != "?")
knownColours <- splitBarcode[knownPositions]
colourCodes <- match(knownColours, unique(knownColours))
nColours <- length(unique(knownColours))

## Smallest k for which every residue class modulo k uses a single colour
for (k in seq_len(n)) {
  residues <- (knownPositions - 1L) %% k
  nResidues <- length(unique(residues))

  ## Each residue has one colour exactly when residue-colour pairs match the number of residues
  residueColourKeys <- residues * nColours + colourCodes
  nPairs <- length(unique(residueColourKeys))

  if (nPairs == nResidues) {
    minimumInstructions <- k
    break
  }
}

minimumInstructions
