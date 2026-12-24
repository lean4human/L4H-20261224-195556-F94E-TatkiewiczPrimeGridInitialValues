# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Tatkiewicz’s prime neighbour grid and De Vlieger’s table of the first 11325 terms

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
