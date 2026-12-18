## Day 5
## Part 1

## setwd("/home/kingdef/Documents/personal/projects/AoC/2026/R/day4/")
setwd("/home/guillaumedeflandre/Documents/drive_perso/adventOfCode/AoC/2026/R/day5/")

input <- readLines("./input.txt")

## RULES
## [A] appends unless it's 0 originally
## [*A] multiplies
## [/A] floor() from division
## [A -> B] replaces all instances of A with B
## [oct] replaces with octal value (as.octmode(123L) == 173L)
## [bksp] removes last digit. If no digit left, becomes 0

## What are all the numbers that can be acquiered based on 3 button pushes and
## based on the available buttons.
## Check the sum of those numbers

input

buttons <- unlist(strsplit(input, " "))

combinations <- matrix()
for (i in 1:3) {
  combi <- combn(buttons, i)

}
combinations <- do.call(rbind, )
combn(buttons, 3)
