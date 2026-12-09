NB. see https://adventofcode.com/2026/day/1

NB. Day 1
NB. -----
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
NB. f1 day1
NB. 281965740

f1b =: [:*/(_3.{.[:\:#/.~){~.
NB. f1b day1
NB. 143638748

NB. ----------------------------------------------------------------------

NB. Day 2
NB. ------

f2 =: (+/ + 6*+/@(0&=)) @ ([: 6&|@-/"1 ] ,. 0, }:) @ ('roygbv'&i.)

day2 =: > {. LF cut fread '~/u/advent_of_code/2026/day02.txt'

NB. f2 day2
NB. 3600

f2b =: [: f2 ] /: 'rvbgyo'&i.
NB. f2b day2
NB. 5911

NB. ----------------------------------------------------------------------

NB. Day 8
NB. ------

f8a =: >@{: (] , [: |. ] { ~ [ <:@+ [: i. [) >@{.
f8b =: ([ $: ([: f8a ]) ; >:@>@{:@])^:([ > #@>@{.@])
f8 =: ({.@[ <:@+ i.@>@{:@[) {  [: >@{. +/@[ f2 ] ; <@1:

NB. 60 8 f8 s
NB. dceacbed

NB. 1391 16 f8 'gncqthjs'
NB. gsqcjhtqgsjhtnct
