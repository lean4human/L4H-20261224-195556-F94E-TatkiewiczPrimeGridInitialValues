# Tatkiewicz’s prime neighbour grid and De Vlieger’s table of the first 11325 terms

## Original statement

Number rows downwards and columns to the right, both starting at $0$. For the cell $(r,c)$ let $d=r+c$. Write the label
$$L(r,c)=\frac{d(d+1)}{2}+1+\begin{cases}c& d\equiv 0\pmod 2,\\r& d\equiv 1\pmod 2.\end{cases}$$
This puts $1$ at the upper left and reverses direction on successive antidiagonals.

For a prime label $n$, set $a(n)=-1$. For any other label, including $1$, let $a(n)$ count the neighbours whose original labels are prime. Two different cells are neighbours when their row and column numbers each differ by at most one. This includes diagonal neighbours and counts only cells of the grid.

The first six antidiagonals have these labels, shown by rows.

     1  2  6  7 15 16
     3  5  8 14 17
     4  9 13 18
    10 12 19
    11 20
    21

For indices $1$ through $78$ the values in order are

    3, -1, -1, 2, -1, 3, -1, 4, 4, 1, -1, 3, -1,
    3, 2, 1, -1, 3, -1, 3, 2, 1, -1, 2, 3, 2,
    3, 1, -1, 3, -1, 2, 2, 1, 2, 1, -1, 2, 3,
    1, -1, 3, -1, 3, 2, 1, -1, 2, 3, 2, 3, 2,
    -1, 2, 1, 0, 1, 2, -1, 3, -1, 2, 2, 1, 2,
    1, -1, 2, 2, 1, -1, 3, -1, 3, 4, 0, 1, 1

At $1$ the prime neighbours are $2,3,5$, so $a(1)=3$. Since $2$ is prime, $a(2)=-1$. At $8$ the prime neighbours are $2,5,7,13$, so $a(8)=4$.

The top left $12\times12$ square after replacement is shown below. Stars in the source stand for $-1$ and dots for $0$. Neighbours beyond the displayed square still count.

     3 -1  3 -1  2  1  1 -1  2  1  1 -1
    -1 -1  4  3 -1  3  3  3 -1  2  2  2
     2  4 -1  3  2 -1 -1  2  1  2 -1  1
     1  3 -1  3  2  3  3  2  1  1  1  2
    -1  3  2  2 -1  2  2 -1  2  1  0  1
     2 -1  1  1  3 -1  3  2 -1  2  1  1
     1  2  3  2  3 -1  3  2  3 -1  1  0
     1  2 -1 -1  3  2  2 -1  2  1  2  2
    -1  2  2  4 -1  2  1  2  3  2  2 -1
     1  1  0  2 -1  3  1  1 -1 -1  2  3
     0  1  2  3  3 -1  2  2  3  2  1  1
     1  2 -1 -1  2  1  2 -1  1  0  0  1

For every $1\le n\le11325$, the value $a(n)$ equals the second entry in row $n$ of Michael De Vlieger’s table linked at line 12 of A326406. These rows cover exactly the first $150$ antidiagonals. Neighbours on later antidiagonals still count. In particular, $a(79)=-1$ and $a(11325)=1$. The full list is included in the target as successive blocks of $75$ characters read from left to right, then top to bottom. Each star denotes $-1$ and each digit denotes its value.

## Source or original work

Witold Tatkiewicz supplied the seventy-eight printed terms, examples and grid in OEIS A326406. Michael De Vlieger supplied the full table through label 11325, additional illustrations and a Mathematica program.

## Definitions and assumptions

Rows and columns range over all nonnegative integers. Sequence indices are the original positive labels. Neighbours are tested before any labels are replaced.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Prime neighbours on the square grid with alternating antidiagonals

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A326/A326406.seq

Paper 6b2b1b0e48baa47a9b8b2e76 / 7 / root

SHA-256: 0ac08c77110a09c109baef98b1789ed19bc4b4c5e1b8c359b5ec9f614458e84c

OEIS A326406, revision 34, lines 2 to 9, 12, 17 to 42 and 53, printed terms, De Vlieger’s full table of one hundred and fifty antidiagonals, labels and examples

%S A326406 3,-1,-1,2,-1,3,-1,4,4,1,-1,3,-1,3,2,1,-1,3,-1,3,2,1,-1,2,3,2,3,1,-1,
%T A326406 3,-1,2,2,1,2,1,-1,2,3,1,-1,3,-1,3,2,1,-1,2,3,2,3,2,-1,2,1,0,1,2,-1,3,
%U A326406 -1,2,2,1,2,1,-1,2,2,1,-1,3,-1,3,4,0,1,1
%N A326406 Minesweeper sequence of positive integers arranged on a 2D grid along a triangular maze.
%C A326406 Write positive integers on a 2D grid starting with 1 in the top left corner and continue along the triangular maze as in A056023.
%C A326406 Replace each prime with -1 and each nonprime with the number of primes in adjacent grid cells around it.
%C A326406 n is replaced by a(n).
%C A326406 This sequence treats prime numbers as "mines" and fills gaps according to the rules of the classic Minesweeper game.
%C A326406 a(n) < 5 (conjectured).
%C A326406 Set of n such that a(n) = 4 is unbounded (conjectured).
%H A326406 Michael De Vlieger, <a href="/A326406/b326406.txt">Table of n, a(n) for n = 1..11325</a> (150 antidiagonals).
%H A326406 Michael De Vlieger, <a href="/A326406/a326406.png">Minesweeper-style graph</a> read along original mapping, replacing -1 with a "mine", and 0 with blank space.
%H A326406 Michael De Vlieger, <a href="/A326406/a326406_1.png">Square plot of a million terms</a> read along original mapping, with black indicating a prime and levels of gray commensurate to a(n).
%H A326406 Witold Tatkiewicz, <a href="https://pastebin.com/1auXQnuZ">Java program</a>
%H A326406 Wikipedia, <a href="https://en.wikipedia.org/wiki/Minesweeper_(video_game)">Minesweeper game</a>
%e A326406 Consider positive integers placed on the plane along a triangular maze:
%e A326406    1  2  6  7 15 16 ...
%e A326406    3  5  8 14 17 ...
%e A326406    4  9 13 18 ...
%e A326406   10 12 19 ...
%e A326406   11 20 ...
%e A326406   21 ...
%e A326406   ...
%e A326406 1 is not prime and in adjacent grid cells there are 3 primes: 2, 3 and 5. Therefore a(1) = 3.
%e A326406 2 is prime, therefore a(2) = -1.
%e A326406 8 is not prime and in adjacent grid cells there are 4 primes: 2, 5, 7 and 13. Therefore a(8) = 4.
%e A326406 Replacing n by a(n) in the plane described above, and using "." for a(n) = 0 and "*" for negative a(n), we produce a graph resembling Minesweeper, where the mines are situated at prime n:
%e A326406   3  *  3  *  2  1  1  *  2  1  1  * ...
%e A326406   *  *  4  3  *  3  3  3  *  2  2  2
%e A326406   2  4  *  3  2  *  *  2  1  2  *  1
%e A326406   1  3  *  3  2  3  3  2  1  1  1  2
%e A326406   *  3  2  2  *  2  2  *  2  1  .  1
%e A326406   2  *  1  1  3  *  3  2  *  2  1  1
%e A326406   1  2  3  2  3  *  3  2  3  *  1  .
%e A326406   1  2  *  *  3  2  2  *  2  1  2  2
%e A326406   *  2  2  4  *  2  1  2  3  2  2  *
%e A326406   1  1  .  2  *  3  1  1  *  *  2  3
%e A326406   .  1  2  3  3  *  2  2  3  2  1  1
%e A326406   1  2  *  *  2  1  2  *  1  .  .  1
%e A326406 ...
%e A326406 In order to produce sequence graph is read along original mapping.
%t A326406 Block[{n = 12, s}, s = ArrayPad[Array[If[OddQ[#1 + #2], 1 + PolygonalNumber[#1 + #2 - 1] - #2, PolygonalNumber[#1 + #2 - 2] + #2] &, {# + 1, # + 1}], 1] &@ n; Table[If[PrimeQ@ m, -1, Count[#, _?PrimeQ] &@ Union@ Map[s[[#1, #2]] & @@ # &, Join @@ Array[FirstPosition[s, m] + {##} - 2 &, {3, 3}]]], {m, PolygonalNumber@ n}]] (* _Michael De Vlieger_, Oct 02 2019 *)
%o A326406 (Java) // See Links section.
%Y A326406 Cf. A056023 - plane mapping
%Y A326406 Different arrangements of integers:
%Y A326406 Cf. A326405 - antidiagonals,
%Y A326406 Cf. A326407 - square mapping,
%Y A326406 Cf. A326408 - square maze,
%Y A326406 Cf. A326409 - Hamiltonian path,
%Y A326406 Cf. A326410 - Ulam's spiral.
%K A326406 sign,tabl
%O A326406 1,1
