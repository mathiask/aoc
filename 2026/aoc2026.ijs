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
NB. -----

f2 =: (+/ + 6*+/@(0&=)) @ ([: 6&|@-/"1 ] ,. 0, }:) @ ('roygbv'&i.)

day2 =: > {. LF cut fread '~/u/advent_of_code/2026/day02.txt'

NB. f2 day2
NB. 3600

f2b =: [: f2 ] /: 'rvbgyo'&i.
NB. f2b day2
NB. 5911

NB. ----------------------------------------------------------------------

NB. Day 8
NB. -----

f8a =: >@{: (] , [: |. ] { ~ [ <:@+ [: i. [) >@{.
f8b =: ([ $: ([: f8a ]) ; >:@>@{:@])^:([ > #@>@{.@])
f8 =: ({.@[ <:@+ i.@>@{:@[) {  [: >@{. +/@[ f8b ] ; <@1:

NB. 60 8 f8 s
NB. dceacbed

NB. 1391 16 f8 'gncqthjs'
NB. gsqcjhtqgsjhtnct

Note 'Ideas for 8.2'
    abcdef cb   afed     debcaf       efacdebc
          a  edc    bcafe      acdebca
              ^                  ^
              |                  \-- 30 (29)
              |
              \----------------- --- 11 (10)


    base: l >= p                 |
    -----------------------------+
    l + n(n+1)/2 >= p            |
    n(n+1) >= 2(p-l)             |
    n^2 + n >= 2(p-l)            |
    (n + 1/2)^2 - 1/4 >= 2(p-l)  |
    (n + 1/2)^2 >= 2(p-l) + 1/4  |
    (n + 1/2)^2 > 2(p-l)         |
    n + 1/2 > sqrt(2(p-l))       |
    n > sqrt(2(p-l)) - 1/2       |
    n = ceil(sqrt(2(p-l)) - 1/2) |
                                 |
    p' = l + D(n) - p + n        |
    -----------------------------+
    30                           |
    24                           |
    48                           |
    6.93                         |
    6.4                          |
    n=7                          |
    6 + 28 - 30 + 7              |
    11                           |
    ==

     abcdeacbedccaedebcaecdebcaaccdebcdeaccdebbedeaccdeacbedeaccdceacbedeacc
     46213456712   8765432                                      ^^^^^^^^
       587                                                      12345678

    60 -> 10 -> 4
    61 -> 21 -> 11 -> 3
    62 -> 20 -> 5
    63 -> 19 -> 6 -> 1
    64 -> 18 -> 7 -> 3
    65 -> 17 -> 8 -> 2
    66 -> 16 -> 9 -> 5
    67 -> 15 -> 4
)

f8_2a =: (] -~ [ + [: (# + +/) [: >:@i. _.5 >.@+ [: %:@+: -~)^:<^:_
f8_2 =: (' ',]) {~ ([:#]) f8_2a"0 {.@[(100000000000000+[+[:i.]){:@[

Note 'results'
    60 8 f8_2 'abcde'
        edebcaac
    1391 16 f8_2 'gncqthjs'
        jcqtnsjhtncgsjhq
)
