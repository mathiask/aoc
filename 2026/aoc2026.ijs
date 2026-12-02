NB. see https://adventofcode.com/2026/day/1

NB. 1.1
NB. ---
ex1 =: ". &> cutLF 0 : 0
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
)

NB. product over; find the top 3 graded down key counts
f1 =: [:*/(3.{.[:\:#/.~){~.
day1 =: ". &> LF cut fread '~/u/advent_of_code/2026/day01.txt'
NB. 281965740

f1 day1
f1b =: [:*/(_3.{.[:\:#/.~){~.
NB. 143638748

NB. -------------------------------------------------

NB. 2
NB. -

f2 =: (+/ + 6*+/@(0&=)) @ ([: 6&|@-/"1 ] ,. 0, }:) @ (p&i.)

NB. day2 =: fread '//wsl$/Debian/home/mathias/u/aoc/2026/day02.txt'
day2 =: fread '~/u/aoc/2026/day02.txt'


